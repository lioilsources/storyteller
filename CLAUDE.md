# storyteller („Pohádkomat“)

## Účel
Appka, která pomáhá rodiči vyprávět dítěti pohádku: sama nevypráví, nabízí stavební kameny
(postavy, úkol, problém, konec) přes otočný glóbus, poslouchá a napovídá. Flutter klient (`app/`),
Go (gateway, corpus, mediální orchestrátor), Python jen v `rag/` (offline LLM + RAG pipeline, za běhu appky se nespouští).
Výchozí větev `master`.

## Build a test
Gate = to, co pouští `.github/workflows/ci.yml`:
```bash
cd app && flutter pub get && flutter analyze --no-fatal-infos && flutter test --exclude-tags screenshots
cd app/packages/content_key && flutter pub get && flutter test   # totéž v packages/rag_embed
go build ./... && go test ./...                                   # kořen repa
cd rag && .venv/bin/python -m pytest                              # jen lokálně, CI to nepouští
```
Golden screenshoty (`--update-goldens`) jen na Macu; v CI se vynechávají. Vydání: tag `v*` (verze z tagu),
postup v `RELEASING.md`, skill `release-flutter`.

## Mapa
- `app/` — Flutter klient (`lib/globe`, `lib/packs`), `app/packages/{content_key,rag_embed}`.
- `gateway/` — Go HTTP API (`cmd/server`); `corpus/` — fetchery pohádek (Gutenberg, Wikisource), `cmd/build-geo`.
- `internal/` — `models`, `db`, `contentkey`, `comfy`, `nimqueue`, `audiogen`.
- `rag/` — Python: extract, verbalize, hints, embed, `pack_builder`, `publish_packs.sh`.
- `infra/` — compose, SQL migrace, seed; `comfy/` — workflow a styly; `eval/` — guard testy (nezačato).
- `store/` — metadata, screenshoty, ASO, IAP (`iap.md`); `tools/`.
- Plány: `STORYTELLER_PLAN.md` (produkt), `_OFFLINE_`, `_MODELS_`, `_RAG_`, `_GLOBE_`, `_PACKS_V2_`, `_MONETIZATION_`, `_CHARACTER_MODELS_LAB_`.

## Invarianty
- Appka nikdy nevypráví místo rodiče; za běhu žádné LLM, jen předpočítané motivy a nápovědy (RAG pack, embedding na zařízení).
- `internal/contentkey` (Go) a `app/packages/content_key` (Dart) musí dávat shodné klíče; sdílené vektory v `internal/contentkey/testdata/golden.json`.
- Volný text (přepis rodiče) nikdy nejde do content key, jen přes embedding → nejbližší soused.
- Packy se stahují z GitHub Pages repa `storyteller-content`, IAP je jen odemknutí; hash packů v `app/rag_packs.sha256`.
- iOS jede přes CocoaPods, ne SwiftPM (`flutter_onnxruntime`).
- Ol1n Pass vlastní všechny placené části (`ol1n_pass`), plus `ol1n_telemetry` a `ol1n_liveops`.

## Odchylky
- CI má Flutter `3.50.x` (pubspec vyžaduje Dart ^3.12); `rag/` v CI není záměrně.

## Kam dál
- `README.md` — stav a rozložení, `RELEASING.md` — vydání, `app/README.md`, `rag/README.md`, `gateway/README.md`.
