import 'curated_de.dart';
import 'curated_es.dart';
import 'curated_fr.dart';
import 'curated_pt.dart';

/// English labels of the hand-made cards (`mockCastPool`, `motifPools`),
/// by id. Pack cards bring their own titles in the content language; these
/// are the fallback the pickers show before the packs load or where a
/// country has nothing in them.
const curatedLabelsEn = <String, String>{
  // cast
  'fox': 'Clever fox', 'smith-son': "The smith's son", 'mill': 'Talking mill', 'goose-girl': 'Goose girl',
  'brothers': 'Three brothers', 'clockwork-princess': 'Clockmaker princess', 'owl': 'Wise owl', 'blacksmith': 'Old blacksmith woman',
  'dragon': 'Little dragon', 'water-sprite': 'Water sprite', 'four-princesses': 'Four princesses', 'traveling-tailor': 'Wandering tailor',
  'talking-cat': 'Talking cat', 'forest-hermit': 'Forest hermit',
  'c0-andersen-the-shadow': 'The man who used to be a shadow', 'c1-grimm-the-goose-girl': 'The treacherous maid',
  'c2-grimm-the-story-of-the-youth-who-wen': 'King with a haunted castle', 'c3-andersen-the-shadow': 'Clever shadow',
  'c4-perrault-riquet-with-the-tuft': 'Beautiful but not clever princess', 'c5-andersen-the-red-shoes': 'Angel who forgives in the end',
  'c6-grimm-rumpelstiltskin': "The miller's clever daughter", 'c7-perrault-little-red-riding-hood': 'Grandma who opens the door',
  'c8-perrault-little-thumb': 'Mum between hunger and love', 'c9-perrault-introduction': 'Patient wife',
  'c10-andersen-the-real-princess': 'King who stands by his son', 'c11-grimm-lily-and-the-lion': 'Daughter who keeps her word',
  'c12-andersen-the-real-princess': 'Prince looking for the real one', 'c13-andersen-the-little-match-girl': 'The little match girl',
  'c14-andersen-the-emperor-s-new-clothes': 'Courtier who keeps quiet', 'c15-perrault-riquet-with-the-tuft': 'Faithful servant prepares a feast',
  'c16-perrault-the-fairy': 'Haughty daughter', 'c17-grimm-first-story': 'Widow who wants nine tails',
  // tasks
  'task-wine': 'Who can drink a cellar of wine', 'task-diamonds': 'Flight for diamonds', 'task-ring-duck': 'Ring inside a duck',
  'task-giants': 'Outwit the giants', 'task-tom-thumb': "Tom Thumb's escape", 'task-swineherd': "Win the princess's heart",
  'task-bell': 'Mysterious bell in the forest', 'task-golden-object': 'A gift not to be misused', 'task-pebbles': 'Trail of pebbles',
  // problems
  'problem-fox-pride': "The fox's pride", 'problem-lazy-sister': 'Lazy sister', 'problem-witch-boots': 'Witch in seven-league boots',
  'problem-tailor-doubt': 'Nobody believes him', 'problem-lions': 'Hungry lions at the gate', 'problem-eagle': 'The eagle and the dwarf',
  'problem-truth': 'A magic animal tells the truth', 'problem-old-house': 'Nobody wants the old house', 'problem-breadcrumbs': 'Birds ate the breadcrumbs',
  // endings
  'ending-trick-wins': 'Cleverness wins', 'ending-truth-child': 'A child tells the truth', 'ending-new-home': 'New home, old friends',
  'ending-happy-together': 'Happy together forever', 'ending-kiss-wakes': 'A kiss wakes the kingdom', 'ending-leapfrog': 'Cleverness jumps highest',
  'ending-curse-broken': 'The curse is broken', 'ending-welcomed-home': 'Welcomed home', 'ending-slipper': 'The lost slipper',
};

/// The hand-made cards' labels in [lang] (not Czech, which they're written
/// in); English for a language without its own table.
Map<String, String> curatedLabelsIn(String lang) => switch (lang) {
      'de' => curatedLabelsDe,
      'pt' => curatedLabelsPt,
      'es' => curatedLabelsEs,
      'fr' => curatedLabelsFr,
      _ => curatedLabelsEn,
    };
