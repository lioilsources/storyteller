import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:storyteller/cast/cast_member.dart';
import 'package:storyteller/globe/country_names_de.dart';
import 'package:storyteller/globe/country_names_es.dart';
import 'package:storyteller/globe/country_names_fr.dart';
import 'package:storyteller/globe/country_names_pt.dart';
import 'package:storyteller/l10n/curated_en.dart';
import 'package:storyteller/l10n/l10n.dart';
import 'package:storyteller/l10n/lang.dart';
import 'package:storyteller/motifs/motif.dart';
import 'package:storyteller/narrate/beat.dart';
import 'package:storyteller/rag/rag_store.dart';

void main() {
  test('every ARB has the same keys and placeholders as the Czech template', () {
    Map<String, dynamic> arb(String l) => jsonDecode(File('lib/l10n/app_$l.arb').readAsStringSync()) as Map<String, dynamic>;
    Set<String> keys(Map<String, dynamic> m) => {for (final k in m.keys) if (!k.startsWith('@')) k};
    final cs = arb('cs');
    expect(supportedLangs.toSet().length, supportedLangs.length);
    for (final l in supportedLangs) {
      final t = arb(l);
      expect(keys(t), keys(cs), reason: l);
      expect(t['@@locale'] ?? l, l, reason: l);
      for (final k in keys(cs)) {
        final declared = ((cs['@$k'] as Map?)?['placeholders'] as Map?)?.keys ?? const [];
        for (final p in declared) {
          expect(t[k] as String, contains('{$p'), reason: '$l $k misses {$p}');
        }
      }
    }
  });

  test('the device language picks its own UI language, everything unknown English', () {
    expect(resolveLang(const [Locale('cs', 'CZ')]), 'cs');
    expect(resolveLang(const [Locale('sk')]), 'sk');
    expect(resolveLang(const [Locale('de', 'AT'), Locale('en', 'GB')]), 'de');
    expect(resolveLang(const [Locale('it'), Locale('de', 'CH')]), 'it');
    expect(resolveLang(const [Locale('pt', 'BR')]), 'pt');
    expect(resolveLang(const [Locale('pt', 'PT')]), 'pt');
    expect(resolveLang(const [Locale('es', 'MX')]), 'es');
    expect(resolveLang(const [Locale('fr', 'CA')]), 'fr');
    expect(resolveLang(const [Locale('ja')]), 'ja');
    expect(resolveLang(const [Locale('no', 'NO')]), 'nb');
    expect(resolveLang(const [Locale('iw')]), 'he');
    expect(resolveLang(const [Locale('zh', 'CN')]), 'zh');
    expect(resolveLang(const [Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans', countryCode: 'TW')]), 'zh');
    expect(resolveLang(const [Locale('zh', 'TW')]), 'zh_Hant');
    expect(resolveLang(const [Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')]), 'zh_Hant');
    expect(resolveLang(const [Locale('sw')]), 'en');
    expect(resolveLang(const [Locale('sw'), Locale('ru')]), 'ru');
  });

  test('every language has a lookup and its plural categories work', () {
    for (final l in supportedLangs) {
      final t = l10nFor(l);
      expect(t.back, isNotEmpty, reason: l);
      expect(t.decimalSeparator, anyOf(',', '.'), reason: l);
      expect(t.talesTotal(1), isNotEmpty, reason: l);
      expect(t.talesTotal(5), contains('5'), reason: l);
    }
    expect(l10nFor('ru').talesTotal(2), '2 сказки');
    expect(l10nFor('ru').talesTotal(5), '5 сказок');
    expect(l10nFor('pl').talesTotal(5), '5 bajek');
    expect(l10nFor('zh_Hant').localeName, 'zh_Hant');
    expect(l10nFor('zh').localeName, 'zh');
  });

  test('English plurals', () {
    final en = lookupAppLocalizations(const Locale('en')), cs = lookupAppLocalizations(const Locale('cs'));
    expect(en.motifsFromTales(1, 2), '1 motif from 2 tales');
    expect(cs.motifsFromTales(3, 1), '3 motivy z 1 pohádky');
    expect(cs.motifsFromTales(5, 7), '5 motivů z 7 pohádek');
    expect(cs.restoreDone(3), 'Obnoveno 3 díly. Stáhneš je z planety.');
    final de = lookupAppLocalizations(const Locale('de'));
    expect(de.motifsFromTales(1, 2), '1 Motiv aus 2 Märchen');
    expect(de.restoreDone(2), '2 Teile wiederhergestellt. Lade sie auf dem Planeten.');
  });

  test('titles fit one line (the longest Czech one has 21 characters)', () {
    for (final f in ['app_en.arb', 'app_de.arb', 'app_pt.arb', 'app_es.arb', 'app_fr.arb']) {
      final t = jsonDecode(File('lib/l10n/$f').readAsStringSync()) as Map<String, dynamic>;
      for (final k in ['globeTitle', 'castTitle', 'motifTaskTitle', 'motifProblemTitle', 'motifEndingTitle', 'outlineTitle', 'narrTitle', 'storageTitle']) {
        expect((t[k] as String).length, lessThanOrEqualTo(22), reason: '$f $k: ${t[k]}');
      }
    }
  });

  test('English prompts stay open questions and fill the character in', () {
    for (final beat in StoryBeat.values) {
      for (final h in rawHints(beat, lang: 'en')) {
        expect(h.endsWith('?') || h.endsWith('…'), isTrue, reason: h);
        expect(h, isNot(matches(RegExp(r'\b(he|she|him|her|his)\b'))), reason: 'no gendered pronoun: $h');
      }
      for (final h in hintsFor(beat, const [], lang: 'en')) {
        expect(h, isNot(contains('{postava}')));
      }
    }
  });

  test('German prompts stay open questions, no er/sie for the character', () {
    for (final beat in StoryBeat.values) {
      for (final h in rawHints(beat, lang: 'de')) {
        expect(h.endsWith('?'), isTrue, reason: h);
        expect(h, isNot(matches(RegExp(r'\b(er|ihn|ihm|sein|seine|ihr|ihre)\b'))), reason: 'no pronoun for the character: $h');
      }
      for (final h in hintsFor(beat, const [], lang: 'de')) {
        expect(h, isNot(contains('{postava}')));
      }
    }
  });

  // the character is the subject; nothing refers back to it by a pronoun
  // or a gendered ending (that would assume the character's gender)
  const pronouns = {'pt': 'ele|ela|dele|dela', 'es': 'él|ella', 'fr': 'il|elle|lui'};
  for (final l in ['pt', 'es', 'fr']) {
    test('$l prompts stay open questions, no pronoun for the character', () {
      for (final beat in StoryBeat.values) {
        expect(rawHints(beat, lang: l).length, rawHints(beat, lang: 'en').length, reason: '$l $beat');
        for (final h in rawHints(beat, lang: l)) {
          expect(h.endsWith('?'), isTrue, reason: h);
          expect(h.toLowerCase(), isNot(matches(RegExp('(?<!\\p{L})(${pronouns[l]})(?!\\p{L})', unicode: true))), reason: 'no pronoun for the character: $h');
        }
        for (final h in hintsFor(beat, const [], lang: l)) {
          expect(h, isNot(contains('{postava}')));
        }
      }
    });
  }

  test('every curated card has a label in every language', () {
    for (final l in ['de', 'pt', 'es', 'fr']) {
      expect(curatedLabelsIn(l).keys.toSet(), curatedLabelsEn.keys.toSet(), reason: l);
      for (final m in castPoolIn(l)) {
        expect(m.label, curatedLabelsIn(l)[m.id], reason: '$l ${m.id}');
      }
      for (final c in MotifCategory.values) {
        for (final m in motifPoolIn(c, l)) {
          expect(m.label, curatedLabelsIn(l)[m.id], reason: '$l ${m.id}');
        }
      }
    }
  });

  test('every country has a name and a "from" in every language', () {
    final j = jsonDecode(File('assets/geo/countries.json').readAsStringSync());
    final isos = {for (final c in (j is List ? j : j['countries'] as List)) c['i'] as String};
    for (final t in [countryNamesDe, countryNamesPt, countryNamesEs, countryNamesFr]) {
      expect(isos.difference(t.keys.toSet()), isEmpty);
    }
    expect(countryNamesPt['BR']!.$2, 'do Brasil');
    expect(countryNamesPt['US']!.$2, 'dos Estados Unidos');
    expect(countryNamesEs['US']!.$2, 'de los Estados Unidos');
    expect(countryNamesFr['JP']!.$2, 'du Japon');
    expect(countryNamesFr['IT']!.$2, 'd’Italie');
    expect(countryNamesDe['CH'], ('Schweiz', 'aus der Schweiz'));
    expect(countryNamesDe['US']!.$2, 'aus den USA');
  });

  test('every curated card has an English label', () {
    for (final m in castPoolIn('en')) {
      expect(m.label, isNot(equals(mockCastPool.firstWhere((c) => c.id == m.id).label)), reason: m.id);
    }
    for (final c in MotifCategory.values) {
      for (final m in motifPoolIn(c, 'en')) {
        expect(m.label, isNot(equals(motifPools[c]!.firstWhere((x) => x.id == m.id).label)), reason: m.id);
      }
    }
  });

  test('packs are picked by the language in their file name', () {
    expect(RagStore.isPackInLang('assets/rag/packs/core.cs.db', 'cs'), isTrue);
    expect(RagStore.isPackInLang('assets/rag/packs/core.cs.db', 'en'), isFalse);
    expect(RagStore.isPackInLang('region.CZSK.en.free.db', 'en'), isTrue);
    expect(RagStore.isPackInLang('/x/packs/region.CZSK.cs.p1/kz.db', 'en'), isTrue); // no language in the name
    expect(RagStore.contentLangOf(['assets/rag/packs/core.cs.db'], 'en'), 'cs');
    expect(RagStore.contentLangOf(['assets/rag/packs/core.cs.db', 'assets/rag/packs/core.en.db'], 'en'), 'en');
    // a language without its own tales yet reads English ones, not Czech
    expect(RagStore.contentLangOf(['assets/rag/packs/core.cs.db', 'assets/rag/packs/core.en.db'], 'pt'), 'en');
    expect(RagStore.contentLangOf(['assets/rag/packs/core.cs.db'], 'pt'), 'cs');
    // Slovak readers follow Czech better than English
    expect(RagStore.contentLangOf(['assets/rag/packs/core.cs.db', 'assets/rag/packs/core.en.db'], 'sk'), 'cs');
  });

  test('sound labels: content language, else English, else Czech — per row', () {
    final dir = Directory.systemTemp.createTempSync('snd');
    addTearDown(() => dir.deleteSync(recursive: true));
    final path = '${dir.path}/core.de.db';
    sqlite3.open(path)
      ..execute("CREATE TABLE meta (pack_id TEXT, embed_model TEXT, embed_dim INT); INSERT INTO meta VALUES ('core', '', 0);")
      ..execute('CREATE TABLE sounds (id TEXT, kind TEXT, key TEXT, mood TEXT, label_cs TEXT, label_en TEXT, label_de TEXT, match TEXT)')
      ..execute("INSERT INTO sounds VALUES ('a', 'action', 'bell', NULL, 'Zvon', 'Bell', 'Glocke', '[]'), ('b', 'action', 'door', NULL, 'Dveře', 'Door', NULL, '[]'), ('c', 'action', 'x', NULL, 'Iks', NULL, NULL, '[]')")
      ..close();
    expect(RagStore.openFiles([path], lang: 'de').sounds().map((s) => s.label), ['Glocke', 'Door', 'Iks']);
    expect(RagStore.openFiles([path], lang: 'fr').sounds().map((s) => s.label), ['Bell', 'Door', 'Iks']);
    expect(RagStore.openFiles([path], lang: 'cs').sounds().map((s) => s.label), ['Zvon', 'Dveře', 'Iks']);
  });
}
