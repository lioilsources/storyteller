import shutil
import subprocess
from pathlib import Path

import pytest

from rag import sound_master as sm

pytestmark = pytest.mark.skipif(shutil.which("ffmpeg") is None, reason="needs ffmpeg")


def _wav(path: Path, src: str, seconds: float = 2.0) -> Path:
    subprocess.run(["ffmpeg", "-loglevel", "error", "-y", "-f", "lavfi", "-i", src, "-t", str(seconds), "-c:a", "pcm_f32le", str(path)], check=True)
    return path


def test_a_shrill_full_scale_squeal_comes_out_quiet_and_passes(tmp_path: Path):
    raw = _wav(tmp_path / "creature-mouse.wav", "sine=f=4000:sample_rate=44100,volume=8")  # over full scale
    out = tmp_path / "creature-mouse.m4a"
    sm.master(raw, out)
    lv = sm.check(out)
    assert lv.problems == []
    assert lv.bright > 0.9
    assert lv.target == pytest.approx(sm.SFX_LUFS - sm.BRIGHT_CUT_DB, abs=0.01)
    assert lv.true_peak <= sm.MAX_TRUE_PEAK and lv.clipped == 0


def test_a_short_knock_is_measured(tmp_path: Path):
    raw = _wav(tmp_path / "action-thud.wav", "sine=f=120:sample_rate=44100", seconds=0.25)
    out = tmp_path / "action-thud.m4a"
    sm.master(raw, out)
    assert sm.check(out).lufs > -40  # R128 alone gives -70 for anything under 400 ms


def test_the_gate_flags_a_raw_loud_sound(tmp_path: Path):
    raw = _wav(tmp_path / "action-bang.wav", "anoisesrc=color=white:sample_rate=44100:amplitude=0.99")
    loud = tmp_path / "action-bang.m4a"
    subprocess.run(["ffmpeg", "-loglevel", "error", "-y", "-i", str(raw), "-c:a", "aac", str(loud)], check=True)
    assert any("too loud" in p for p in sm.check(loud).problems)
