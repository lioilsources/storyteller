import json
from pathlib import Path

from rag import action_labels as al


class FakeLLM:
    """Answers each batch from a table of Czech label → reply; None leaves the item out."""

    def __init__(self, *rounds: dict):
        self.rounds = list(rounds)

    def batch(self, prompts, schema):
        replies = self.rounds.pop(0)
        out = []
        for _, user in prompts:
            items = []
            for line in user.splitlines():
                n, rest = line.split(". ", 1)
                if reply := replies.get(rest.split(" (actor:")[0]):
                    items.append({"n": int(n), "label": reply})
            out.append(schema.model_validate({"items": items}))
        return out


def _actions(tmp_path: Path) -> None:
    rows = [
        {"motif_id": "a", "actions": [{"label_cs": "Honza bouchl", "sound": "action-thud"}, {"label_cs": "Ticho", "sound": "x", "audible": 0}]},
        {"motif_id": "b", "actions": [{"label_cs": "Kůň zaržál", "sound": "creature-horse"}]},
        {"motif_id": "c", "actions": [{"label_cs": "Vlk zavyl", "sound": "creature-wolf"}]},
    ]
    (tmp_path / "sound_actions.matched.jsonl").write_text("".join(json.dumps(r) + "\n" for r in rows), encoding="utf-8")


def test_translates_buttons_of_the_wanted_motifs_and_retries_bad_ones(tmp_path: Path):
    _actions(tmp_path)
    llm = FakeLLM({"Honza bouchl": "jack  banged.", "Kůň zaržál": "Kůň zaržál"}, {"Kůň zaržál": "The horse neighed"})
    assert al.run(tmp_path, "en", llm, {"a", "b"}) == (2, 0)
    assert al.load(tmp_path, "en") == {"Honza bouchl": "Jack banged", "Kůň zaržál": "The horse neighed"}


def test_untranslated_labels_are_reported_missing(tmp_path: Path):
    _actions(tmp_path)
    assert al.run(tmp_path, "en", FakeLLM({}, {}, {}), {"a"}) == (0, 1)
    assert al.clean("x" * (al.MAX_CHARS + 1), "y") is None
