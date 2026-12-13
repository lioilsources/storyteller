"""Translate the soundboard's action labels ("Honza bouchl do stolu").

`rag.sounds` writes the labels in Czech only. This stage translates them for
the other languages, for the tales in --tales, so that a pack's button says
what the character did in the pack's own language.

Output: rag/data/action_labels.<lang>.jsonl, one row per Czech label.
rag.build_pack reads it; a label with no translation stays empty there and the
app shows the sound's own name from the catalog, never the Czech text.

    python -m rag.action_labels --lang en --tales rag/data/tales.packs.fr.jsonl
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from pydantic import BaseModel, Field

from .io import DATA_DIR, append_jsonl, log, read_jsonl
from .llm import LLM
from .schemas import TaleRecord
from .verbalize import LANG_NAMES, with_style

BATCH = 20
MAX_CHARS = 45  # the button is two short lines; Czech labels reach 36
ROUNDS = 3  # labels the model skipped or that fail the filter are asked again

SYSTEM = """You translate button labels of a bedtime-story soundboard from Czech to {lang_name}.

Each label names something a fairy-tale character has just done, and the button plays its sound. For every item return its `n` and `label`:
- in {lang_name}, natural and simple, as a parent would say it to a child;
- one short past-tense sentence of 2-6 words, at most {max_chars} characters, starting with a capital letter, no final full stop;
- names the same character; `actor`, `action` and `sound` only help you get the meaning right;
- no Czech words: use the usual {lang_name} form of a name, or keep the name if it has none.
Output only JSON matching the schema."""


class ActionLabel(BaseModel):
    """One translated label; the Czech text is the key."""

    label_cs: str
    lang: str
    label: str


class _Item(BaseModel):
    n: int
    label: str = Field(description="The translated label.")


class _Out(BaseModel):
    items: list[_Item]


def labels_path(data_dir: Path, lang: str) -> Path:
    return data_dir / f"action_labels.{lang}.jsonl"


def load(data_dir: Path, lang: str) -> dict[str, str]:
    """Czech label → label in [lang] (empty when the stage never ran)."""
    return {r.label_cs: r.label for r in read_jsonl(labels_path(data_dir, lang), ActionLabel)}


def clean(label: str, label_cs: str) -> str | None:
    """The label as it goes on the button, or None when it is unusable."""
    s = " ".join(label.split()).rstrip(".").strip()
    if not s or len(s) > MAX_CHARS or s.casefold() == label_cs.casefold():
        return None
    return s[0].upper() + s[1:]


def wanted(data_dir: Path, motif_ids: set[str] | None) -> list[dict]:
    """Actions that become buttons, one per Czech label."""
    from .build_pack import SOUND_ACTIONS

    out: dict[str, dict] = {}
    with (data_dir / SOUND_ACTIONS).open(encoding="utf-8") as f:
        for line in f:
            r = json.loads(line)
            if motif_ids is not None and r["motif_id"] not in motif_ids:
                continue
            for a in r.get("actions") or []:
                if a.get("sound") and a.get("audible", 2) >= 1:
                    out.setdefault(a["label_cs"], a)
    return list(out.values())


def run(data_dir: Path, lang: str, llm: LLM, motif_ids: set[str] | None = None) -> tuple[int, int]:
    """Returns (translated now, still missing)."""
    system = with_style(SYSTEM.format(lang_name=LANG_NAMES.get(lang, lang), max_chars=MAX_CHARS), lang)
    actions = wanted(data_dir, motif_ids)
    ok = 0
    for _ in range(ROUNDS):
        done = load(data_dir, lang)
        todo = [a for a in actions if a["label_cs"] not in done]
        log(f"action_labels[{lang}]: {len(actions)} labels, {len(todo)} to do")
        if not todo:
            return ok, 0
        parts = [todo[i : i + BATCH] for i in range(0, len(todo), BATCH)]
        prompts = [
            (system, "\n".join(f"{n}. {a['label_cs']} (actor: {a.get('actor', '')}; action: {a.get('action_en', '')}; sound: {a.get('sound_en', '')})" for n, a in enumerate(p, 1)))
            for p in parts
        ]
        for part, res in zip(parts, llm.batch(prompts, _Out)):
            if isinstance(res, Exception):
                log(f"  FAIL {res}")
                continue
            rows = {}
            for it in res.items:
                if 1 <= it.n <= len(part) and (label := clean(it.label, part[it.n - 1]["label_cs"])):
                    cs = part[it.n - 1]["label_cs"]
                    rows.setdefault(cs, ActionLabel(label_cs=cs, lang=lang, label=label))
            ok += append_jsonl(labels_path(data_dir, lang), rows.values())
    done = load(data_dir, lang)
    return ok, sum(a["label_cs"] not in done for a in actions)


def main() -> None:
    ap = argparse.ArgumentParser(description="Translate the soundboard's action labels.")
    ap.add_argument("--lang", required=True)
    ap.add_argument("--tales", type=Path, default=DATA_DIR / "tales.jsonl")
    ap.add_argument("--data", type=Path, default=DATA_DIR)
    args = ap.parse_args()
    if args.lang == "cs":
        ap.error("the labels are written in Czech already")
    ids = {m.id for rec in read_jsonl(args.tales, TaleRecord) for m in rec.motifs}
    ok, missing = run(args.data, args.lang, LLM(), ids)
    log(f"action_labels[{args.lang}]: {ok} translated, {missing} missing → {labels_path(args.data, args.lang)}")


if __name__ == "__main__":
    main()
