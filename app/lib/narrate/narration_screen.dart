import 'dart:typed_data';

import 'package:cute_kid_fonts/cute_kid_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';
import 'package:rag_embed/rag_embed.dart';

import '../cast/cast_member.dart';
import '../l10n/l10n.dart';
import '../l10n/lang.dart';
import '../motifs/motif.dart';
import '../rag/outline.dart';
import '../rag/rag_providers.dart';
import '../rag/rag_store.dart';
import '../rag/soundboard.dart';
import '../story/story_draft.dart';
import '../telemetry/liveops.dart';
import '../theme/kid_text.dart';
import 'beat.dart';

const narrationHintKey = Key('narration-hint');
const narrationNextKey = Key('narration-next');
const narrationSituationKey = Key('narration-situation');

/// The beat's picture: a pre-rendered scene, or — when there's none — the
/// card of the beat's motif ([NarrationArt]).
const narrationArtKey = Key('narration-art');

/// Which `hint_bank.phase` values serve each beat (RAG_PLAN §2.2 phases).
/// The problem beat covers the climax too — that's where the parent is
/// most likely to get stuck.
const _phasesFor = <StoryBeat, List<String>>{
  StoryBeat.cast: ['intro'],
  StoryBeat.task: ['task'],
  StoryBeat.problem: ['problem', 'climax'],
  StoryBeat.ending: ['ending'],
};

/// STORYTELLER_PLAN.md §1.2, the part of it that can exist without a
/// microphone: the parent tells the story, the app follows along and
/// hands over an open prompt when asked.
///
/// What §1.2 also asks for and this deliberately does *not* do: listen
/// via STT, work out where in the outline the parent is, and offer the
/// hint unprompted after 2.5 s of silence. All three are expensive and
/// none of them answers the question this screen exists to answer —
/// **are the prompts any use at all when you're telling a child a
/// story?** If they aren't, speech recognition would not save them, it
/// would only make them cost more. So: the parent taps.
class NarrationScreen extends ConsumerStatefulWidget {
  const NarrationScreen({super.key});

  @override
  ConsumerState<NarrationScreen> createState() => _NarrationScreenState();
}

class _NarrationScreenState extends ConsumerState<NarrationScreen> {
  int _index = 0;
  List<String> _hints = const [];
  int _shown = 0; // how many of _hints have been revealed

  // RAG mode (lib/rag/): when the osnova came from a pack, "Napověz"
  // retrieves the pack's hints instead of the templates in beat.dart.
  final _situation = TextEditingController();
  List<ScoredHint>? _ragHints; // null = not retrieved for this beat/situation yet
  bool _ragBusy = false;
  bool _ragFallback = false; // retrieval came back empty → templates for this beat
  String? _ragError;

  // Pre-rendered scene for this beat (lib/rag/, scene_images): exact
  // motif+phase if the pack has one, else the nearest by vector.
  ScenePick? _scene;
  int _sceneFor = -1; // beat index the scene was looked up for
  bool _sceneDone = false; // lookup for this beat finished (found or not)

  // Soundboard (lib/rag/soundboard.dart) — only with a pack osnova, so
  // widget tests without packs never touch the audio plugin.
  SoundPlayer? _player;

  // The `narrate` flow (docs/telemetry.md): counts only, nothing of the tale.
  TelemetryFlow? _flow;
  bool _told = false; // "Konec" reached: one success per tale, not per tap
  int _beatReached = 1;
  int _hintTaps = 0;
  int _soundTaps = 0;
  bool _situationTyped = false;

  Map<String, Object> _flowProps() => {'beat': _beatReached, 'hints': _hintTaps.clamp(0, 1000), 'sounds': _soundTaps.clamp(0, 10000)};

  void _hintShown(String source) {
    _hintTaps++;
    Telemetry.feature('hint');
    Telemetry.track('hint_show', {'beat': _beat.name, 'source': source});
  }

  static const _beats = StoryBeat.values;

  StoryBeat get _beat => _beats[_index];

  @override
  void initState() {
    super.initState();
    _loadHints();
    final draft = ref.read(storyDraftProvider);
    if (draft.isComplete) {
      // Same test as packOsnova in build: did the osnova come from a pack?
      final pack = ref.read(ragStoreProvider).value != null && _packIds(draft).isNotEmpty;
      _flow = Telemetry.flow('narrate', {'source': pack ? 'pack' : 'curated'}, _flowProps);
    }
  }

  /// The beat's own motif — what its illustration and default query are about.
  Motif? _beatMotif(StoryDraft d) => switch (_beat) { StoryBeat.cast || StoryBeat.task => d.task, StoryBeat.problem => d.problem, StoryBeat.ending => d.ending };

  Future<void> _loadScene(RagStore store, StoryDraft d) async {
    final beat = _index;
    _sceneFor = beat;
    final id = _beatMotif(d)?.packMotifId;
    final phases = _phasesFor[_beat]!;
    ScenePick? pick;
    try {
      // Exact motif+phase across the packs in RagStore order: the bundled
      // ones, then downloaded — the all-scenes pack (scenes.CZ.cs.free) last.
      pick = store.scene(motifIds: [?id], phases: phases);
      if (pick == null) {
        final embedder = await ref.read(embedderProvider.future);
        if (embedder != null) {
          final q = quantizeInt8(await embedder.embed(_query(d), E5Prefix.query));
          pick = store.scene(motifIds: const [], phases: phases, query: q);
        }
      }
    } catch (e) {
      debugPrint('scene lookup: $e'); // the card stands in, see NarrationArt
    }
    if (mounted && _index == beat) {
      setState(() {
        _scene = pick;
        _sceneDone = true;
      });
    }
  }

  void _loadHints() {
    _scene = null;
    _sceneDone = false;
    _hints = hintsFor(_beat, ref.read(storyDraftProvider).characters, lang: ref.read(appLangProvider));
    _shown = 0;
    _ragHints = null;
    _ragError = null;
    _ragFallback = false;
  }

  @override
  void dispose() {
    // Left the prompter without "Konec" (the flow ends ok in _finish).
    if (_flow?.ended == false) _flow!.end('cancel', _flowProps());
    _situation.dispose();
    _player?.dispose();
    super.dispose();
  }

  /// Pack motif ids in the osnova — what retrieval is allowed to hint
  /// about. Empty means the story was composed from curated cards.
  List<String> _packIds(StoryDraft d) => [
        for (final m in [d.task, d.problem, d.ending]) ?m?.packMotifId,
        // pack characters too: the "Kdo" beat gets hints about the cast itself
        for (final c in d.characters) ?c.packMotifId,
      ];

  /// What the parent says is happening, or — if they left it empty — the
  /// pack's own Czech sentence for this beat's motif.
  String _query(StoryDraft d) {
    final typed = _situation.text.trim();
    if (typed.isNotEmpty) return typed;
    Motif? m = switch (_beat) { StoryBeat.cast || StoryBeat.task => d.task, StoryBeat.problem => d.problem, StoryBeat.ending => d.ending };
    final who = d.characters.map((c) => c.label).join(', ');
    final what = m?.sentence ?? m?.label ?? '';
    return _beat == StoryBeat.cast ? '$who. $what' : what;
  }

  Future<void> _nudgeRag(RagStore store, StoryDraft d) async {
    if (_ragHints != null) {
      _hintShown('pack');
      setState(() => _shown++);
      return;
    }
    _ragFallback = false;
    setState(() {
      _ragBusy = true;
      _ragError = null;
    });
    try {
      final embedder = await ref.read(embedderProvider.future);
      if (embedder == null) throw StateError(l10nFor(ref.read(appLangProvider)).narrNoEmbedder);
      final q = quantizeInt8(await embedder.embed(_query(d), E5Prefix.query));
      final hits = store.hints(phases: _phasesFor[_beat]!, motifIds: _packIds(d), query: q, k: 8);
      if (!mounted) return;
      _hintShown(hits.isEmpty ? 'fallback' : 'pack');
      setState(() {
        _ragHints = hits;
        _shown = hits.isEmpty ? 0 : 1;
        if (hits.isEmpty) {
          // Nothing retrieved (the pipeline hasn't reached these motifs
          // yet): the templates are still better than an empty screen.
          _ragFallback = true;
          _ragError = l10nFor(ref.read(appLangProvider)).narrGenericFallback;
          _shown = 1;
        }
      });
    } catch (e) {
      Telemetry.errorShown('hint');
      if (mounted) setState(() => _ragError = '$e');
    } finally {
      if (mounted) setState(() => _ragBusy = false);
    }
  }

  void _nudge() {
    if (_shown < _hints.length) _hintShown(_ragFallback ? 'fallback' : 'template');
    setState(() {
      if (_shown < _hints.length) _shown++;
    });
  }

  void _go(int delta) {
    setState(() {
      _index = (_index + delta).clamp(0, _beats.length - 1);
      _loadHints();
    });
    if (_index + 1 > _beatReached) _beatReached = _index + 1;
    // A playing background loop follows the story into the next beat's
    // setting and mood (the problem beat turns tense).
    final player = _player, store = ref.read(ragStoreProvider).value;
    if (player?.playingBed != null && store != null) {
      final next = pickSounds(store, ref.read(storyDraftProvider), _beat).music;
      if (next == null) {
        player!.stopBed().then((_) => mounted ? setState(() {}) : null);
      } else if (next.id != player!.playingBed) {
        player.toggleBed(next).then((_) => mounted ? setState(() {}) : null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(storyDraftProvider);

    // Reachable only from a complete osnova, but a back-and-forward
    // through history can land here with a reset draft. Say so instead
    // of rendering four empty beats.
    if (!draft.isComplete) {
      return Scaffold(
        backgroundColor: const Color(0xFFFFFBF2),
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, foregroundColor: const Color(0xFF3E2723)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.narrNotComposed, textAlign: TextAlign.center, style: context.kid(KidRole.body)),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => context.go('/globe'),
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF3E2723)),
                  child: Text(context.l10n.narrComposeNew),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final last = _index == _beats.length - 1;
    final store = ref.watch(ragStoreProvider).value;
    final packOsnova = store != null && _packIds(draft).isNotEmpty;
    if (packOsnova && _sceneFor != _index) {
      // after this frame: _loadScene may setState
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadScene(store, draft);
      });
      _sceneFor = _index;
    }
    final outline = packOsnova && _index > 0 ? composeOutline(store, draft, hero: context.l10n.outlineHero) : null;
    final sounds = packOsnova ? pickSounds(store, draft, _beat) : const SoundboardPick();
    if (packOsnova && _player == null && (sounds.music != null || sounds.effects.isNotEmpty)) _player = SoundPlayer(store);
    final bridge = outline == null ? null : outline[_index].bridge;
    final rag = packOsnova && !_ragFallback;
    final shownCount = rag ? (_ragHints?.length ?? 0) : _hints.length;
    final canNudge = !_ragBusy && (rag ? (_ragHints == null || _shown < _ragHints!.length) : _shown < _hints.length);
    // Every beat gets a picture: the scene, else (once the lookup has
    // finished, so a scene doesn't replace a card a moment later) the
    // card of the beat's motif. A curated osnova has no scenes at all.
    final art = _scene != null ? NarrationArt.scene(_scene!) : (!packOsnova || _sceneDone ? NarrationArt.card(_beat, draft) : null);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF3E2723),
        title: StoryTitle(context.l10n.narrTitle(_index + 1, _beats.length)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _Progress(index: _index, total: _beats.length),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                children: [
                  if (bridge != null) ...[
                    Text(context.l10n.narrBridge(bridge), style: context.kid(KidRole.body, size: 16, color: StoryInk.soft, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 10),
                  ],
                  StoryTitle(_beat.title(context.l10n), maxLines: 2),
                  const SizedBox(height: 6),
                  Text(_beat.caption(context.l10n), style: context.kid(KidRole.body, size: 16, color: StoryInk.soft)),
                  const SizedBox(height: 16),
                  _BeatAnchor(beat: _beat, draft: draft),
                  const SizedBox(height: 20),
                  if (packOsnova) ...[
                    TextField(
                      key: narrationSituationKey,
                      controller: _situation,
                      minLines: 1,
                      maxLines: 3,
                      onChanged: (_) => setState(() {
                        // Only that the field was used, never what is in it.
                        if (!_situationTyped) {
                          _situationTyped = true;
                          Telemetry.feature('situation');
                        }
                        _ragHints = null; // new situation → retrieve again on the next tap
                        _ragFallback = false;
                        _ragError = null;
                        _shown = 0;
                      }),
                      decoration: InputDecoration(
                        labelText: context.l10n.narrWhatsHappening,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (_ragError != null) Text(_ragError!, style: context.kid(KidRole.body, size: 15, color: _ragFallback ? StoryInk.soft : const Color(0xFFB71C1C))),
                  if (_shown > 0 && shownCount > 0) ...[
                    Text(
                      context.l10n.narrHintNote,
                      style: context.kid(KidRole.body, size: 14, color: StoryInk.soft, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 8),
                    if (rag)
                      for (final h in _ragHints!.take(_shown))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _HintCard(text: h.text, score: ragDebug ? h.score.toStringAsFixed(2) : null, meta: ragDebug ? '${h.motifId == null ? context.l10n.narrHintGeneric : context.l10n.narrHintMotif} · ${h.phase}' : null),
                        )
                    else
                      for (final hint in _hints.take(_shown))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _HintCard(text: hint),
                        ),
                  ],
                  if (_player != null && (sounds.music != null || sounds.effects.isNotEmpty)) ...[
                    const SizedBox(height: 8),
                    Text(context.l10n.narrSoundsNote, style: context.kid(KidRole.body, size: 14, color: StoryInk.soft, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (sounds.music != null)
                          FilterChip(
                            avatar: const Icon(Icons.music_note, size: 16),
                            label: Text('${sounds.music!.label} · ${sounds.music!.mood == 'tense' ? context.l10n.narrMoodTense : context.l10n.narrMoodCalm}'),
                            selected: _player!.playingBed == sounds.music!.id,
                            onSelected: (_) async {
                              _soundTaps++;
                              Telemetry.feature('music');
                              await _player!.toggleBed(sounds.music!);
                              if (mounted) setState(() {});
                            },
                          ),
                        for (final s in sounds.effects)
                          ActionChip(
                            avatar: Icon(s.kind == 'creature' ? Icons.pets : Icons.auto_awesome, size: 16),
                            label: Text(s.label),
                            onPressed: () {
                              _soundTaps++;
                              Telemetry.feature('sound_effect');
                              _player!.playEffect(s);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                  // Below the hints, so a tap on "Napověz" never pushes its answer off screen.
                  if (art != null) ...[
                    const SizedBox(height: 8),
                    ClipRRect(
                      key: narrationArtKey,
                      borderRadius: BorderRadius.circular(16),
                      child: AspectRatio(aspectRatio: 16 / 10, child: art.image()),
                    ),
                    const SizedBox(height: 4),
                    Text(art.caption(context.l10n), style: context.kid(KidRole.body, size: 13, color: StoryInk.soft)),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 10, offset: Offset(0, -2))]),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      key: narrationHintKey,
                      onPressed: canNudge ? (rag ? () => _nudgeRag(store, draft) : _nudge) : null,
                      icon: _ragBusy ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.lightbulb_outline, size: 18),
                      label: Text(_ragBusy ? context.l10n.narrSearching : (_shown == 0 ? context.l10n.narrHint : context.l10n.narrAnother)),
                      style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF3E2723), side: const BorderSide(color: Color(0x333E2723))),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      TextButton(
                        onPressed: _index == 0 ? null : () => _go(-1),
                        child: Text(context.l10n.back),
                      ),
                      const Spacer(),
                      FilledButton(
                        key: narrationNextKey,
                        onPressed: last ? () => _finish(context) : () => _go(1),
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF3E2723)),
                        child: Text(last ? context.l10n.narrEnd : context.l10n.narrNext),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _finish(BuildContext context) {
    // The tale was told to the end: the app's first real use (activation).
    if (_flow?.ended == false) {
      _flow!.end('ok', _flowProps());
      Telemetry.activation();
    }
    if (!_told) {
      _told = true;
      storyFinished();
    }
    // The review prompt (ol1n_liveops) only once "Dobrou noc" was seen and
    // closed; the package decides whether the native dialog shows at all.
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFFBF2),
        title: BubbleText(context.l10n.narrGoodNight, role: KidRole.titleItalic, size: 32, palette: KidPalette.lavender, align: TextAlign.start),
        // Honest about the two things §1.2 promises and this doesn't do:
        // the closing illustration and saving into Knihovna.
        content: Text(
          context.l10n.narrGoodNightBody,
          style: context.kid(KidRole.body),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ref.read(storyDraftProvider.notifier).reset();
              context.go('/globe');
            },
            child: Text(context.l10n.close),
          ),
        ],
      ),
    ).then((_) => storyFinishedMoment());
  }
}

/// Vývojové buildy (`--dart-define=STORYTELLER_RAG_DEBUG=true`): u nápovědy
/// a ilustrace je vidět podobnost a odkud se vzaly. V obchodě to nemá co
/// dělat.
const ragDebug = bool.fromEnvironment('STORYTELLER_RAG_DEBUG');

/// The picture under a beat: a scene from the packs, or the card of the
/// beat's motif when no scene was found (rozhodnutí 2026-10-05: every
/// beat has text and a picture).
///
/// The card is the beat's own motif — task, problem, ending; for the
/// "Kdo v tom bude" beat the first character with art, else the task
/// (the motif that beat's scenes are looked up for). Pack art
/// (`motif_images`) wins over a curated asset, like on the tiles.
///
/// [card] is null only when that motif has no art at all: a pack motif
/// render-motifs hasn't drawn yet (and, for the first beat, no character
/// drawn either). The beat then shows its text alone, as before.
@immutable
class NarrationArt {
  const NarrationArt._({this.bytes, this.asset, required this.caption, required this.isScene});

  /// The line under the picture, in the app's language.
  final String Function(AppLocalizations l) caption;

  factory NarrationArt.scene(ScenePick s) => NarrationArt._(
        bytes: s.jpeg,
        isScene: true,
        caption: (l) => s.exact ? l.artExact : '${l.artSimilar}${ragDebug ? ' ${s.score.toStringAsFixed(2)}' : ''}',
      );

  static NarrationArt? card(StoryBeat beat, StoryDraft d) {
    final motif = switch (beat) { StoryBeat.cast || StoryBeat.task => d.task, StoryBeat.problem => d.problem, StoryBeat.ending => d.ending };
    final candidates = <(Uint8List?, String?)>[
      if (beat == StoryBeat.cast) for (final c in d.characters) (c.imageBytes, c.imagePath),
      if (motif != null) (motif.imageBytes, motif.imagePath),
    ];
    for (final (bytes, asset) in candidates) {
      if (bytes != null || asset != null) return NarrationArt._(bytes: bytes, asset: bytes == null ? asset : null, isScene: false, caption: (l) => l.artCard);
    }
    return null;
  }

  final Uint8List? bytes;
  final String? asset;
  final bool isScene;

  Widget image() => bytes != null
      ? Image.memory(bytes!, fit: BoxFit.cover, gaplessPlayback: true)
      : Image.asset(asset!, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => const SizedBox.shrink());
}

class _Progress extends StatelessWidget {
  const _Progress({required this.index, required this.total});
  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        children: [
          for (var i = 0; i < total; i++)
            Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: i == total - 1 ? 0 : 6),
                decoration: BoxDecoration(
                  color: i <= index ? const Color(0xFF8D6E63) : const Color(0x228D6E63),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// What the parent chose for this beat, so they can see where they are
/// without leaving the screen.
class _BeatAnchor extends StatelessWidget {
  const _BeatAnchor({required this.beat, required this.draft});
  final StoryBeat beat;
  final StoryDraft draft;

  @override
  Widget build(BuildContext context) {
    if (beat == StoryBeat.cast) {
      return SizedBox(
        height: 132,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: draft.characters.length,
          separatorBuilder: (context, i) => const SizedBox(width: 10),
          itemBuilder: (context, i) => _Tile.cast(draft.characters[i]),
        ),
      );
    }
    final motif = switch (beat) {
      StoryBeat.task => draft.task,
      StoryBeat.problem => draft.problem,
      StoryBeat.ending => draft.ending,
      StoryBeat.cast => null,
    };
    if (motif == null) return const SizedBox.shrink();
    return _Tile.motif(motif);
  }
}

class _Tile extends StatelessWidget {
  const _Tile._({required this.label, required this.emoji, required this.gradient, required this.imagePath, required this.wide, this.imageBytes});

  factory _Tile.cast(CastMember c) =>
      _Tile._(label: c.label, emoji: c.emoji, gradient: c.gradient, imagePath: c.imagePath, wide: false, imageBytes: c.imageBytes);

  factory _Tile.motif(Motif m) =>
      _Tile._(label: m.label, emoji: m.emoji, gradient: m.gradient, imagePath: m.imagePath, wide: true, imageBytes: m.imageBytes);

  final String label;
  final String emoji;
  final List<Color> gradient;
  final String? imagePath;
  final Uint8List? imageBytes;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: wide ? double.infinity : 100,
        height: 132,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: gradient))),
            if (imageBytes != null)
              Image.memory(imageBytes!, fit: BoxFit.cover, gaplessPlayback: true)
            else if (imagePath == null)
              Center(child: Text(emoji, style: const TextStyle(fontSize: 34)))
            else
              Image.asset(imagePath!, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Center(child: Text(emoji, style: const TextStyle(fontSize: 34)))),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
                decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black54])),
                child: StoryCardLabel(label, maxLines: 2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HintCard extends StatelessWidget {
  const _HintCard({required this.text, this.score, this.meta});
  final String text;

  /// Podobnost dotazu a nápovědy (jen RAG), sázená rolí `number`.
  final String? score;

  /// Retrieval details for RAG hints (similarity, motif/generic, phase) —
  /// shown while we're judging whether the pack's hints are any good.
  final String? meta;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x22000000)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: context.kid(KidRole.body)),
          if (meta != null) ...[
            const SizedBox(height: 4),
            Text.rich(
              TextSpan(children: [
                if (score != null) TextSpan(text: '$score · ', style: context.kid(KidRole.number, size: 13, color: StoryInk.soft)),
                TextSpan(text: meta, style: context.kid(KidRole.body, size: 13, color: StoryInk.soft)),
              ]),
            ),
          ],
        ],
      ),
    );
  }
}
