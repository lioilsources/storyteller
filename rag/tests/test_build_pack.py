import json

import pytest
"""Builds a tiny country pack + core pack from fixtures with a fake
384-d embedder and runs the RAG_PLAN §3 hint query through sqlite-vec."""

import hashlib
import math
import sqlite3
from pathlib import Path

from rag.build_pack import build, nearest_hints, open_pack
from rag.embed import DIM, cosine, dequantize_int8, quantize_int8
from rag.io import append_jsonl
from rag.schemas import Hint, Motif, MotifExtraction, ScenePrompt, TaleRecord, Transition, Verbalization


def fake_embed(texts: list[str]) -> list[list[float]]:
    """Deterministic pseudo-embeddings: same text → same vector; texts
    sharing a keyword land near each other (so retrieval is testable)."""
    out = []
    for t in texts:
        v = [0.0] * DIM
        for word in t.lower().split():
            h = hashlib.sha256(word.encode()).digest()
            for i in range(0, DIM, 8):
                v[i + (h[i // 8 % 32] % 8)] += (h[(i // 8 + 1) % 32] - 128) / 128.0
        n = math.sqrt(sum(x * x for x in v)) or 1.0
        out.append([x / n for x in v])
    return out


def test_int8_roundtrip_preserves_cosine():
    a, b = fake_embed(["fox forest night", "fox forest day"])
    q = dequantize_int8(quantize_int8(a))
    assert abs(cosine(a, q) - 1.0) < 1e-2
    assert abs(cosine(a, b) - cosine(q, dequantize_int8(quantize_int8(b)))) < 2e-2
    assert len(quantize_int8(a)) == DIM


def _fixtures(d: Path):
    ex = MotifExtraction(country_code="DE", endings=["the fox wins"], tags=["forest", "fox"], environments=["forest"])
    motifs = [
        Motif(id="m-char", type="character", text_en="a clever fox", tags=["forest", "fox"], country_code="DE", source_ref="t1", environments=["forest"]),
        Motif(id="m-task", type="task", text_en="find the golden bird", tags=["forest", "bird"], country_code="DE", source_ref="t1", environments=["forest"]),
        Motif(id="m-end", type="ending", text_en="the fox wins", tags=["fox"], country_code="DE", source_ref="t1"),
        Motif(id="m-fr", type="character", text_en="a french cat", tags=["cat"], country_code="FR", source_ref="t2"),
    ]
    append_jsonl(d / "tales.jsonl", [TaleRecord(source_ref="t1", title="T1", extraction=ex, motifs=motifs)])
    append_jsonl(d / "verb.jsonl", [
        Verbalization(motif_id="m-char", lang="cs", age_band="3-6", tone="neutral", length="title", text="Chytrá liška"),
        Verbalization(motif_id="m-fr", lang="cs", age_band="3-6", tone="neutral", length="title", text="Kočka"),
    ])
    append_jsonl(d / "hints.jsonl", [
        Hint(id="h1", motif_id="m-char", phase="problem", environment_id=None, lang="cs", text="…a z houští se ozvalo…", situation_en="the fox hears a noise in the forest bushes"),
        Hint(id="h2", motif_id="m-char", phase="intro", environment_id=None, lang="cs", text="…jak asi liška vypadala?", situation_en="the fox is being introduced at the edge of the forest"),
        Hint(id="h3", motif_id=None, phase="problem", environment_id="forest", lang="cs", text="…co to bylo za zvuk?", situation_en="generic forest problem moment, a sudden sound"),
        Hint(id="h4", motif_id="m-fr", phase="problem", environment_id=None, lang="cs", text="…kočka se zastavila…", situation_en="the cat stops on the road"),
    ])
    append_jsonl(d / "trans.jsonl", [Transition(from_type="character", to_type="task", tags=["forest"], lang="cs", text="Ale dřív, než se vydala na cestu,…")])
    append_jsonl(d / "scenes.jsonl", [ScenePrompt(id="s1", motif_id="m-char", environment_id="forest", phase="intro", text_en="wide shot, {character_refs} at the edge of a forest at dawn")])


def test_country_and_core_packs(tmp_path: Path):
    _fixtures(tmp_path)
    common = dict(tales_path=tmp_path / "tales.jsonl", verbalizations_path=tmp_path / "verb.jsonl", hints_path=tmp_path / "hints.jsonl",
                  transitions_path=tmp_path / "trans.jsonl", scene_prompts_path=tmp_path / "scenes.jsonl", embed=fake_embed, embed_model="fake", embed_ver="1")

    de = build(tmp_path / "country.DE.cs.db", "cs", country="DE", **common)
    assert de["motifs"] == 3 and de["verbalizations"] == 1 and de["scene_prompts"] == 1 and de["scene_emb"] == 1
    assert de["hint_bank"] == 2 and de["hint_vec"] == 2 and de["hint_emb"] == 2  # h1, h2 — not the FR one, not the generic one
    assert de["compat"] >= 1  # char↔task share 'forest'

    core = build(tmp_path / "core.cs.db", "cs", country=None, **common)
    assert "motifs" not in core and core["hint_bank"] == 1 and core["transitions"] == 1 and core["outline_templates"] == 2

    conn = open_pack(tmp_path / "country.DE.cs.db")
    meta = conn.execute("SELECT pack_id, embed_model, embed_dim FROM meta").fetchone()
    assert meta == ("country.DE.cs", "fake", DIM)

    # RAG_PLAN §3: transcript window → nearest hint at this phase for the outline's motifs
    (q,) = fake_embed(["the fox hears a noise in the forest bushes"])
    res = nearest_hints(conn, q, phase="problem", motif_ids=["m-char"], k=4)
    assert res and res[0][0] == "h1" and res[0][2] > 0.9
    # phase filter: the intro hint never comes back for a problem query
    assert all(r[0] != "h2" for r in res)
    conn.close()


def test_pack_without_embedder_is_marked(tmp_path: Path):
    _fixtures(tmp_path)
    build(tmp_path / "p.db", "cs", country="DE", tales_path=tmp_path / "tales.jsonl", verbalizations_path=None, hints_path=tmp_path / "hints.jsonl",
          transitions_path=None, scene_prompts_path=None, embed=None)
    conn = sqlite3.connect(tmp_path / "p.db")
    assert conn.execute("SELECT embed_model, embed_dim FROM meta").fetchone() == ("", 0)
    assert conn.execute("SELECT count(*) FROM hint_bank").fetchone()[0] == 2


def test_card_images_are_embedded_downscaled(tmp_path: Path):
    Image = pytest.importorskip("PIL.Image")
    _fixtures(tmp_path)
    imgs = tmp_path / "imgs"
    imgs.mkdir()
    Image.new("RGB", (1024, 1024), (200, 120, 40)).save(imgs / "m-char.jpg")
    counts = build(tmp_path / "country.DE.cs.db", "cs", country="DE", tales_path=tmp_path / "tales.jsonl", verbalizations_path=None, hints_path=None,
                   transitions_path=None, scene_prompts_path=None, embed=None, images_dir=imgs)
    assert counts["motif_images"] == 1
    conn = open_pack(tmp_path / "country.DE.cs.db", with_vec=False)
    (blob,) = conn.execute("SELECT jpeg FROM motif_images WHERE motif_id = 'm-char'").fetchone()
    import io
    assert Image.open(io.BytesIO(blob)).size == (512, 512)


def _pass_gate(snd: Path, *ids: str) -> None:
    """levels.json as rag.sound_master writes it, with these sounds passing."""
    rows = [{"id": i, "sha256": hashlib.sha256((snd / f"{i}.m4a").read_bytes()).hexdigest(), "problems": []} for i in ids]
    (snd / "levels.json").write_text(json.dumps(rows), encoding="utf-8")


def test_sound_rows_refuse_sounds_that_did_not_pass_the_gate(tmp_path: Path):
    from rag.build_pack import sound_rows
    cat = tmp_path / "catalog.json"
    cat.write_text(json.dumps({"music": {"moods": {}, "environments": {}},
                               "sfx": {"creatures": {"fox": {"cs": "Liška", "prompt": "p"}}, "actions": {}}}), encoding="utf-8")
    snd = tmp_path / "sounds"
    snd.mkdir()
    (snd / "creature-fox.m4a").write_bytes(b"loud")
    with pytest.raises(SystemExit, match="sound_master"):
        sound_rows(cat, snd)  # no levels.json at all
    _pass_gate(snd, "creature-fox")
    assert len(sound_rows(cat, snd)) == 1
    (snd / "creature-fox.m4a").write_bytes(b"re-rendered, not levelled")
    with pytest.raises(SystemExit, match="creature-fox"):
        sound_rows(cat, snd)


def test_sounds_go_into_the_core_pack(tmp_path: Path):
    _fixtures(tmp_path)
    cat = tmp_path / "catalog.json"
    cat.write_text(json.dumps({
        "music": {"moods": {"calm": "", "tense": ""}, "environments": {"forest": {"cs": "Les", "prompt": "p"}}},
        "sfx": {"creatures": {"fox": {"cs": "Liška", "en": "Fox", "pt": "Raposa", "prompt": "p", "match": ["fox"]}}, "actions": {"magic": {"cs": "Kouzlo", "prompt": "p", "match": ["magic"]}}},
    }), encoding="utf-8")
    snd = tmp_path / "sounds"
    snd.mkdir()
    for sid in ("music-forest-calm", "creature-fox"):  # tense and magic not rendered yet
        (snd / f"{sid}.m4a").write_bytes(b"m4a")
    _pass_gate(snd, "music-forest-calm", "creature-fox")
    core = build(tmp_path / "core.cs.db", "cs", country=None, tales_path=tmp_path / "tales.jsonl", verbalizations_path=None, hints_path=None,
                 transitions_path=None, scene_prompts_path=None, embed=None, sounds_dir=snd, audio_catalog=cat)
    assert core["sounds"] == 2
    conn = open_pack(tmp_path / "core.cs.db", with_vec=False)
    assert conn.execute("SELECT kind, key, mood, label_cs, label_en, label_pt, label_fr, match FROM sounds ORDER BY id").fetchall() == [
        ("creature", "fox", None, "Liška", "Fox", "Raposa", None, '["fox"]'), ("music", "forest", "calm", "Les", None, None, None, '["forest"]')]



def test_cards_override_verbalize_and_world_pack(tmp_path: Path):
    _fixtures(tmp_path)
    append_jsonl(tmp_path / "cards.jsonl", [
        Verbalization(motif_id="m-char", lang="cs", age_band="3-6", tone="neutral", length="title", text="Liška Bystrouška"),
        Verbalization(motif_id="m-char", lang="cs", age_band="3-6", tone="neutral", length="sentence", text="Liška byla chytřejší než celý les."),
    ])
    out = tmp_path / "country.WORLD.cs.db"
    counts = build(
        out, "cs", country="WORLD", tales_path=tmp_path / "tales.jsonl",
        verbalizations_path=tmp_path / "verb.jsonl", hints_path=None, transitions_path=None, scene_prompts_path=None,
        embed=None, cards_path=tmp_path / "cards.jsonl", exclude_countries=frozenset({"FR"}),
    )
    assert counts["motifs"] == 3  # DE only: FR has its own pack
    assert counts["compat"] == 0
    conn = sqlite3.connect(out)
    titles = conn.execute("SELECT text FROM verbalizations WHERE motif_id = 'm-char' AND length = 'title'").fetchall()
    assert titles == [("Liška Bystrouška",)]


def test_motif_sounds_are_actions_with_labels_or_generic_fallback(tmp_path: Path):
    from rag.build_pack import GENERIC_PER_MOTIF, GENERIC_SOUNDS, generic_sounds, motif_sound_rows

    act = lambda label, sound, audible=2: {"label_cs": label, "sound": sound, "audible": audible}  # noqa: E731
    rows = [
        {"motif_id": "a", "actions": [act("Honza bouchl do stolu", "action-thud"), act("Honza praštil pěstí", "action-thud"), act("Kůň zaržál", "creature-horse", 1)]},
        {"motif_id": "b", "actions": [act("Šepot", "", 2), act("Ticho", "action-breath", 0)]},  # nic slyšitelného → obecné
        {"motif_id": "a", "actions": []},  # druhý řádek téhož motivu se nepočítá
    ]
    (tmp_path / "sound_actions.matched.jsonl").write_text("".join(json.dumps(r, ensure_ascii=False) + "\n" for r in rows), encoding="utf-8")
    out = motif_sound_rows(tmp_path)
    assert [r for r in out if r[0] == "a"] == [("a", "action-thud", "action", "Honza bouchl do stolu"), ("a", "creature-horse", "action", "Kůň zaržál")]
    b = [r for r in out if r[0] == "b"]
    assert len(b) == GENERIC_PER_MOTIF and all(r[2] == "cue" and r[3] is None and r[1] in GENERIC_SOUNDS for r in b)
    assert sorted(r[1] for r in b) == sorted(generic_sounds("b")) == sorted(generic_sounds("b"))
    assert motif_sound_rows(tmp_path / "nowhere") == []


def test_action_labels_are_never_czech_in_another_language(tmp_path: Path):
    from rag.build_pack import motif_sound_rows

    row = {"motif_id": "a", "actions": [{"label_cs": "Honza bouchl do stolu", "sound": "action-thud"}, {"label_cs": "Kůň zaržál", "sound": "creature-horse"}]}
    (tmp_path / "sound_actions.matched.jsonl").write_text(json.dumps(row) + "\n", encoding="utf-8")
    (tmp_path / "action_labels.en.jsonl").write_text(json.dumps({"label_cs": "Kůň zaržál", "lang": "en", "label": "The horse neighed"}) + "\n", encoding="utf-8")
    assert [r[3] for r in motif_sound_rows(tmp_path, "cs")] == ["Honza bouchl do stolu", "Kůň zaržál"]
    assert [r[3] for r in motif_sound_rows(tmp_path, "en")] == [None, "The horse neighed"]
    assert [r[3] for r in motif_sound_rows(tmp_path, "de")] == [None, None]
