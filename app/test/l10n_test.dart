import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:storyteller/cast/cast_member.dart';
import 'package:storyteller/globe/country_names_de.dart';
import 'package:storyteller/l10n/l10n.dart';
import 'package:storyteller/l10n/lang.dart';
import 'package:storyteller/motifs/motif.dart';
import 'package:storyteller/narrate/beat.dart';
import 'package:storyteller/rag/rag_store.dart';

void main() {
  test('every ARB has the same keys as the Czech template', () {
    Set<String> keys(String f) => {for (final k in (jsonDecode(File('lib/l10n/$f').readAsStringSync()) as Map).keys) if (!(k as String).startsWith('@')) k};
    expect(keys('app_en.arb'), keys('app_cs.arb'));
    expect(keys('app_de.arb'), keys('app_cs.arb'));
  });

  test('Czech and Slovak devices get Czech, German German, everything else English', () {
    expect(resolveLang(const [Locale('cs', 'CZ')]), 'cs');
    expect(resolveLang(const [Locale('sk')]), 'cs');
    expect(resolveLang(const [Locale('de', 'AT'), Locale('en', 'GB')]), 'de');
    expect(resolveLang(const [Locale('fr'), Locale('de', 'CH')]), 'de');
    expect(resolveLang(const [Locale('ja')]), 'en');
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
    for (final f in ['app_en.arb', 'app_de.arb']) {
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

  test('every curated card has a German label', () {
    for (final m in castPoolIn('de')) {
      expect(m.label, isNot(equals(castPoolIn('en').firstWhere((c) => c.id == m.id).label)), reason: m.id);
    }
    for (final c in MotifCategory.values) {
      for (final m in motifPoolIn(c, 'de')) {
        expect(m.label, isNot(equals(motifPoolIn(c, 'en').firstWhere((x) => x.id == m.id).label)), reason: m.id);
      }
    }
  });

  test('every country has a German name and a "from"', () {
    final j = jsonDecode(File('assets/geo/countries.json').readAsStringSync());
    final isos = {for (final c in (j is List ? j : j['countries'] as List)) c['i'] as String};
    expect(isos.difference(countryNamesDe.keys.toSet()), isEmpty);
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
  });
}
