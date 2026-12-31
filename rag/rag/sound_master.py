"""Level the Suflér soundboard and gate it: no sound may hurt the ears.

render-audio keeps each model output as a lossless WAV master
(rag/data/sounds-raw). The models' levels are all over the place: SFX come out
as loud as they go, with hard onsets (a hammer jumps from silence to full
scale) and shrill highs (squeaks, crickets, coins), and the music overshoots
full scale, which used to be clipped into the AAC.

`python -m rag.sound_master` turns every master into the .m4a rag.build_pack
packs, then measures the result:

- SFX: high-pass, a short fade-in, a fast compressor for the onsets, a treble
  cut for bright sounds; music: high-pass and a gentle compressor;
- gain to a loudness target (EBU R128) that is lower for bright sounds, since
  2–8 kHz is where the ear (and a phone speaker) is most sensitive;
- a true-peak limiter, then AAC.

Each result must pass the gate (`check`); the passing ones are recorded with
their sha256 in <sounds>/levels.json, and rag.build_pack packs only sounds
listed there, so an unlevelled or failing sound cannot reach the app.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
import tempfile
from dataclasses import asdict, dataclass, field
from pathlib import Path

import numpy as np

from .io import DATA_DIR

SR = 44100
LEVELS = "levels.json"

# Loudness targets in LUFS. The app plays the music bed at 0.35 (≈ -9 dB), so
# music at -20 sits around -29 under the effects.
SFX_LUFS = -21.0
MUSIC_LUFS = -20.0
BRIGHT_CUT_DB = 5.0  # extra quieter for a fully bright (2 kHz+) sound
TRUE_PEAK = -4.0  # limiter ceiling, dBTP (AAC overshoots it by 1–2 dB)

# Gate limits on the encoded result.
LUFS_TOLERANCE = 1.5  # over the target; the gate is about too loud
MIN_BELOW = 10.0  # a sound more than this under its target is too quiet to hear
MAX_TRUE_PEAK = -1.5
MAX_BURST = 7.0  # loudest 400 ms window above the target, LU
MAX_CLIPPED = 0  # samples at or above 0.98 full scale


@dataclass
class Level:
    id: str
    lufs: float
    target: float
    burst: float
    true_peak: float
    bright: float
    clipped: int
    sha256: str = ""
    problems: list[str] = field(default_factory=list)


def is_music(sid: str) -> bool:
    return sid.startswith("music-")


def target_lufs(sid: str, bright: float) -> float:
    """Bright sounds sit lower: from half the energy above 2 kHz up to all of it, BRIGHT_CUT_DB quieter."""
    if is_music(sid):
        return MUSIC_LUFS
    return SFX_LUFS - BRIGHT_CUT_DB * min(1.0, max(0.0, (bright - 0.5) / 0.5))


def _ffmpeg(*args: str, capture: bool = False) -> subprocess.CompletedProcess:
    return subprocess.run(["ffmpeg", "-hide_banner", "-nostats", *args], capture_output=True, check=True, text=not capture)


def samples(path: Path) -> np.ndarray:
    raw = subprocess.run(
        ["ffmpeg", "-hide_banner", "-loglevel", "error", "-i", str(path), "-ac", "1", "-ar", str(SR), "-f", "f32le", "-"],
        capture_output=True, check=True,
    ).stdout
    return np.frombuffer(raw, dtype=np.float32)


def brightness(x: np.ndarray) -> float:
    """Share of the energy at 2 kHz and above."""
    n = 4096
    if x.size < n:
        return 0.0
    frames = x[: x.size // n * n].reshape(-1, n) * np.hanning(n)
    p = (np.abs(np.fft.rfft(frames, axis=1)) ** 2).sum(axis=0)
    f = np.fft.rfftfreq(n, 1 / SR)
    total = p[f >= 40].sum()
    return float(p[f >= 2000].sum() / total) if total > 0 else 0.0


def loudness(path: Path) -> tuple[float, float, float]:
    """(integrated LUFS, loudest momentary LUFS, true peak dBTP)."""
    # pad to 1 s: R128 needs one 400 ms block, a 0.25 s knock has none (the silence is gated out)
    err = _ffmpeg("-i", str(path), "-af", "apad=whole_dur=1,ebur128=peak=true:framelog=info", "-f", "null", "-").stderr
    cut = err.rfind("Summary:")
    summary = err[cut:]
    num = lambda pat: float(re.search(pat, summary).group(1).replace("inf", "1e9"))  # noqa: E731
    lufs = num(r"I:\s+(-?[\d.]+|-?inf) LUFS")
    peak = num(r"Peak:\s+(-?[\d.]+|-?inf) dBFS")
    moms = [float(m) for m in re.findall(r"\bM:\s*(-?[\d.]+)", err[:cut])]
    return lufs, max(moms, default=lufs), peak


def check(path: Path) -> Level:
    sid = path.stem
    x = samples(path)
    bright = brightness(x)
    lufs, mom, peak = loudness(path)
    target = target_lufs(sid, bright)
    lv = Level(sid, lufs, target, mom - target, peak, bright, int((np.abs(x) >= 0.98).sum()),
               hashlib.sha256(path.read_bytes()).hexdigest())
    if lufs > target + LUFS_TOLERANCE:
        lv.problems.append(f"too loud: {lufs:.1f} LUFS, target {target:.1f}")
    if lufs < target - MIN_BELOW:
        lv.problems.append(f"too quiet: {lufs:.1f} LUFS, target {target:.1f}")
    if lv.burst > MAX_BURST:
        lv.problems.append(f"burst {lv.burst:.1f} LU over target")
    if peak > MAX_TRUE_PEAK:
        lv.problems.append(f"true peak {peak:.1f} dBTP")
    if lv.clipped > MAX_CLIPPED:
        lv.problems.append(f"{lv.clipped} clipped samples")
    return lv


def _shape(sid: str, bright: float) -> str:
    if is_music(sid):
        return "highpass=f=30,acompressor=threshold=-18dB:ratio=2:attack=20:release=250:knee=6"
    f = ["highpass=f=50", "afade=t=in:d=0.008", "acompressor=threshold=-26dB:ratio=4:attack=1:release=120:knee=6"]
    if bright > 0.5:
        f += ["treble=g=-5:f=6000", "equalizer=f=3500:t=q:w=1:g=-3"]
    return ",".join(f)


def master(src: Path, dst: Path) -> None:
    """Shape and level one WAV master into [dst] (.m4a)."""
    sid = src.stem
    music = is_music(sid)
    with tempfile.TemporaryDirectory() as tmp:
        shaped = Path(tmp) / f"{sid}.wav"
        # float WAV keeps the models' overshoot above full scale until the gain brings it down
        _ffmpeg("-loglevel", "error", "-y", "-i", str(src), "-af", _shape(sid, brightness(samples(src))),
                "-ar", str(SR), "-ac", "2" if music else "1", "-c:a", "pcm_f32le", str(shaped))
        bright = brightness(samples(shaped))
        lufs, _, _ = loudness(shaped)
        gain = target_lufs(sid, bright) - lufs
        out = dst.with_suffix(".tmp.m4a")
        ceiling = TRUE_PEAK
        for _ in range(3):  # AAC can overshoot the limiter on sharp clicks: lower the ceiling and re-encode
            _ffmpeg("-loglevel", "error", "-y", "-i", str(shaped),
                    "-af", f"volume={gain:.2f}dB,alimiter=limit={10 ** (ceiling / 20):.4f}:attack=1:release=50:level=false:asc=1",
                    "-c:a", "aac", "-b:a", "128k" if music else "96k", "-movflags", "+faststart", str(out))
            peak = loudness(out)[2]
            if peak <= MAX_TRUE_PEAK:
                break
            ceiling -= peak - MAX_TRUE_PEAK + 0.5
        out.replace(dst)


def levels_path(sounds_dir: Path) -> Path:
    return sounds_dir / LEVELS


def passed(sounds_dir: Path) -> dict[str, str]:
    """id → sha256 of every sound that passed the gate (empty when never levelled)."""
    p = levels_path(sounds_dir)
    if not p.exists():
        return {}
    return {r["id"]: r["sha256"] for r in json.loads(p.read_text(encoding="utf-8")) if not r["problems"]}


def main() -> None:
    ap = argparse.ArgumentParser(description="Level the soundboard from WAV masters and gate the result.")
    ap.add_argument("--raw", type=Path, default=DATA_DIR / "sounds-raw", help="<id>.wav masters from render-audio")
    ap.add_argument("--out", type=Path, default=DATA_DIR / "sounds", help="levelled <id>.m4a for rag.build_pack")
    ap.add_argument("--check-only", action="store_true", help="only measure what is in --out")
    args = ap.parse_args()

    args.out.mkdir(parents=True, exist_ok=True)
    if not args.check_only:
        for src in sorted(args.raw.glob("*.wav")):
            master(src, args.out / f"{src.stem}.m4a")
    levels = [check(f) for f in sorted(args.out.glob("*.m4a"))]
    levels_path(args.out).write_text(json.dumps([asdict(lv) for lv in levels], indent=1), encoding="utf-8")
    bad = [lv for lv in levels if lv.problems]
    for lv in bad:
        print(f"{lv.id:32} {'; '.join(lv.problems)}")
    print(f"sound_master: {len(levels) - len(bad)} of {len(levels)} sounds pass → {levels_path(args.out)}")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
