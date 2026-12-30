// Store screenshots on a simulator, over the real bundled packs. Each screen
// is pumped with real data, then the test prints `SHOT <name>` and holds so a
// host loop can `xcrun simctl io <device> screenshot` it (the integration
// binding can't write screenshots itself without a driver):
//
//   tool/store_screenshots.sh [simulator] [out dir] [test] [lang]
//
// The language comes from --dart-define=STORYTELLER_LANG (default: the device's).
import 'package:cute_kid_fonts/cute_kid_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:storyteller/cast/cast_composer_screen.dart';
import 'package:storyteller/cast/cast_controller.dart';
import 'package:storyteller/cast/cast_member.dart';
import 'package:storyteller/globe/globe_screen.dart';
import 'package:storyteller/l10n/l10n.dart';
import 'package:storyteller/l10n/lang.dart';
import 'package:storyteller/motifs/motif.dart';
import 'package:storyteller/motifs/motif_picker_screen.dart';
import 'package:storyteller/narrate/narration_screen.dart';
import 'package:storyteller/rag/rag_providers.dart';
import 'package:storyteller/rag/rag_store.dart';
import 'package:storyteller/story/osnova_screen.dart';
import 'package:storyteller/story/story_draft.dart';
import 'package:storyteller/theme/kid_text.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('store screenshots', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final lang = container.read(appLangProvider);
    final l10n = l10nFor(lang);
    final store = (await tester.runAsync(() => container.read(ragStoreProvider.future)))!;

    Future<void> settle([int ms = 1500]) async {
      for (var i = 0; i < ms ~/ 100; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
        await tester.pump();
      }
    }

    Future<void> holdShot(String name) async {
      // ignore: avoid_print
      print('SHOT $name');
      await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 6)));
    }

    Future<void> shot(String name, Widget screen, {Future<void> Function()? before, bool hold = true}) async {
      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        // The app's own look (lib/main.dart), or the shots would not match what ships.
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: Locale(lang),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: storyThemeData(),
          builder: (context, child) => KidTheme(data: storyKidTheme, child: child!),
          home: screen,
        ),
      ));
      await settle();
      if (before != null) await before();
      if (hold) await holdShot(name);
    }

    // One tale, pinned by motif id (Erben's „Pták Ohnivák a liška Ryška“; the
    // ids are the same in every language's pack), so the cast, the outline and
    // the scenes belong together; left to chance the shots mix motifs from
    // different tales. Other languages than Czech need region.CZSK.<lang>.free.db
    // in assets/rag/packs/ (from the zip named in manifest.v4.<lang>.json).
    PackMotif pick(String type, String id) =>
        store.motifs(type, country: 'CZ').firstWhere((m) => m.id == id);

    const prince = '3dfd83217a0f748c', fox = '77269239a1158f4b', firebird = '5f28650a078076c0', horse = 'eb0d7fd249c784c5';
    final cast = [
      // The German pack still calls the fox by its Czech name.
      for (final id in [prince, lang == 'de' ? horse : fox, firebird]) CastMember.fromPack(pick('character', id)),
    ];
    final tasks = [
      for (final id in ['fa3febbd99b00248', '7932bc7e6210f7ef', '2c0c027e9b438fb2']) Motif.fromPack(pick('task', id)),
    ];

    final draft = container.read(storyDraftProvider.notifier);

    await shot('01_globe', const GlobeScreen(), hold: false);
    await holdShot('01_globe');
    await tester.tap(find.textContaining(l10n.globeZoomInto('|').split('|').first.trim()).last);
    await settle(3000);
    await holdShot('02_globe_zeme');

    draft.setCountry('CZ', const {'cs': 'Česko', 'de': 'Tschechien', 'pt': 'Tchéquia', 'es': 'Chequia', 'fr': 'Tchéquie'}[lang] ?? 'Czechia');
    await shot('03_cast', const CastComposerScreen(), hold: false);
    final castState = container.read(castComposerProvider.notifier);
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    castState.state = [for (final (i, m) in cast.indexed) CastSlot(slotKey: 'shot$i', member: m)];
    await settle(500);
    await holdShot('03_cast');

    await shot('04_task', MotifPickerScreen(category: MotifCategory.task, countryIso: 'CZ', packPool: tasks, onSelected: (_) {}));

    draft
      ..setCharacters(cast)
      ..setMotif(MotifCategory.task, tasks.first)
      ..setMotif(MotifCategory.problem, Motif.fromPack(pick('problem', '3e0eb3916603cf25')))
      ..setMotif(MotifCategory.ending, Motif.fromPack(pick('ending', '11b77ddd366efc8f')));
    await shot('05_osnova', const OsnovaScreen());

    await shot('06_sufler', const NarrationScreen(), before: () async {
      await tester.tap(find.byKey(narrationNextKey)); // to the task beat: bridge phrase + scene
      await settle(2500);
      await tester.tap(find.byKey(narrationHintKey));
      await tester.pump();
      for (var i = 0; i < 150 && find.text(l10n.narrSearching).evaluate().isNotEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
        await tester.pump();
      }
      await settle();
    });

    // The soundboard sits under the hints: scroll to it for its own shot.
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await settle();
    await holdShot('07_zvuky');
  });
}
