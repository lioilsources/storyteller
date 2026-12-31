// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'ಗ್ರಹವನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ.';

  @override
  String get globeLoading => 'ಗ್ರಹವನ್ನು ಸಿದ್ಧಪಡಿಸುತ್ತಿದ್ದೇನೆ…';

  @override
  String get globeTitle => 'ಕಥೆ ಎಲ್ಲಿಂದ ಬರಬೇಕು?';

  @override
  String get globeDownloadedTooltip => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಕಥೆಗಳು';

  @override
  String get globeHintFar =>
      'ಗ್ರಹವನ್ನು ತಿರುಗಿಸಿ ಅಥವಾ ದೇಶವನ್ನು ಒತ್ತಿ. ಹಸಿರು ದೇಶಗಳಿಗೆ ನಮ್ಮ ಸಂಗ್ರಹದ ಕಥೆಗಳಿವೆ, ಬೂದು ದೇಶಗಳಿಗೆ ಇನ್ನೂ ಇಲ್ಲ.';

  @override
  String get globeHintNear =>
      'ದೇಶ ಅಥವಾ ಕಟ್ಟಡವನ್ನು ಒತ್ತಿ. ಹಸಿರು ದೇಶಗಳಿಗೆ ನಮ್ಮ ಸಂಗ್ರಹದ ಕಥೆಗಳಿವೆ, ಬೂದು ದೇಶಗಳಿಗೆ ಇನ್ನೂ ಇಲ್ಲ.';

  @override
  String get globeWhole => 'ಇಡೀ ಗ್ರಹ';

  @override
  String get globeZoomIn => 'ಹತ್ತಿರ ತನ್ನಿ';

  @override
  String get globeZoomOut => 'ದೂರ ಮಾಡಿ';

  @override
  String globeZoomInto(String region) {
    return '$region ಹತ್ತಿರ ತನ್ನಿ →';
  }

  @override
  String get globeTellHere => 'ಇಲ್ಲಿನ ಕಥೆ ಹೇಳಿ';

  @override
  String globeTellFrom(String from) {
    return '$from ಕಥೆ ಹೇಳಿ →';
  }

  @override
  String get globeOpenSea => 'ತೆರೆದ ಸಮುದ್ರ';

  @override
  String globeRegionCount(int n) {
    return '$n ದೇಶಗಳು ಒಟ್ಟಿಗೆ. ಹತ್ತಿರ ತಂದು ಒಂದನ್ನು ಆರಿಸಿ.';
  }

  @override
  String get globeTurnToCountry => 'ಗ್ರಹವನ್ನು ಯಾವುದಾದರೂ ದೇಶದ ಕಡೆಗೆ ತಿರುಗಿಸಿ.';

  @override
  String get globeNothingHere => 'ಇಲ್ಲಿನ ಯಾವ ಕಥೆಯೂ ಇನ್ನೂ ನಮ್ಮಲ್ಲಿ ಇಲ್ಲ.';

  @override
  String get globeSpin => 'ತಿರುಗಿಸಿ';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಪ್ಯಾಕ್‌ನಿಂದ $n ಅಂಶಗಳು',
      one: 'ಪ್ಯಾಕ್‌ನಿಂದ $n ಅಂಶ',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + ಪ್ಯಾಕ್‌ನಿಂದ $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs ಅಂಶಗಳು',
      one: '$motifs ಅಂಶ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales ಕಥೆಗಳಿಂದ',
      one: '$tales ಕಥೆಯಿಂದ',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'ಸ್ಟೋರ್‌ಗಾಗಿ ಕಾಯುತ್ತಿದೆ…';

  @override
  String offerDownloading(int percent) {
    return 'ಕಥೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡುತ್ತಿದೆ… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಕಥೆಗಳು',
      one: '$n ಕಥೆ',
    );
    return '$name ಖರೀದಿಸಿ: $_temp0, $priceಕ್ಕೆ';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಕಥೆಗಳು',
      one: '$n ಕಥೆ',
    );
    return '$name ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ: $_temp0 ಉಚಿತ ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಕಥೆಗಳು',
      one: '$n ಕಥೆ',
    );
    return '$name ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಕಥೆಗಳು',
      one: '$n ಕಥೆ',
    );
    return 'ಇಲ್ಲಿನ $_temp0 $region ಪ್ಯಾಕ್‌ಗಾಗಿ ಸಿದ್ಧಪಡಿಸುತ್ತಿದ್ದೇವೆ.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n ಉಚಿತ';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range ಭಾಗಗಳಲ್ಲಿ $n',
      one: '$region $range ಭಾಗದಲ್ಲಿ $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಕಥೆಗಳು',
      one: '$n ಕಥೆ',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಕಥೆಗಳು',
      one: '$n ಕಥೆ',
    );
    return '$_temp0 ಉಚಿತ';
  }

  @override
  String talesYouHave(int n) {
    return 'ನಿಮ್ಮಲ್ಲಿ $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ಇನ್ನೂ $n ಬರುತ್ತಿವೆ',
      one: 'ಇನ್ನೂ $n ಬರುತ್ತಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'ಕಥೆಯಲ್ಲಿ ಯಾರು ಯಾರು ಇರುತ್ತಾರೆ?';

  @override
  String get castCaption =>
      'ಬೇರೆ ಪಾತ್ರ ಪಡೆಯಲು ಕಾರ್ಡ್ ಅನ್ನು ಒತ್ತಿ. ಕಾರ್ಡ್ ತೆಗೆಯಲು ಅಡ್ಡ ಗುರುತನ್ನು ಒತ್ತಿ. ಸಂಗೀತ ಮತ್ತು ಶಬ್ದಗಳು ಯಾವಾಗಲೂ ದೇಶದ ಪ್ಯಾಕ್‌ನಿಂದ ಸಿದ್ಧವಾಗಿರುತ್ತವೆ, ಪಾತ್ರದ ಚಿತ್ರ ಮಾತ್ರ ಕೆಲವೊಮ್ಮೆ ಸ್ವಲ್ಪ ತಡವಾಗಿ ಬರೆಯಲ್ಪಡುತ್ತದೆ.';

  @override
  String get castAdd => 'ಪಾತ್ರ ಸೇರಿಸಿ';

  @override
  String get castCount => 'ಪಾತ್ರವರ್ಗ: ';

  @override
  String get castShuffleAll => 'ಎಲ್ಲವನ್ನೂ ಕಲಸಿ';

  @override
  String get next => 'ಮುಂದುವರಿಸಿ →';

  @override
  String get shuffle => 'ಕಲಸಿ';

  @override
  String get motifTaskTitle => 'ಯಾವ ಕೆಲಸ?';

  @override
  String get motifProblemTitle => 'ಯಾವ ಸಮಸ್ಯೆ?';

  @override
  String get motifEndingTitle => 'ಯಾವ ಅಂತ್ಯ?';

  @override
  String get motifTaskCaption => 'ನಾಯಕನ ಕೆಲಸ ಆಯ್ಕೆ ಮಾಡಲು ಕಾರ್ಡ್ ಒತ್ತಿ.';

  @override
  String get motifProblemCaption =>
      'ಅಡೆತಡೆ ಅಥವಾ ಖಳನಾಯಕನನ್ನು ಆಯ್ಕೆ ಮಾಡಲು ಕಾರ್ಡ್ ಒತ್ತಿ.';

  @override
  String get motifEndingCaption => 'ಸುಖಾಂತ್ಯ ಆಯ್ಕೆ ಮಾಡಲು ಕಾರ್ಡ್ ಒತ್ತಿ.';

  @override
  String get outlineTitle => 'ರೂಪರೇಖೆ';

  @override
  String get outlineSummary => 'ಕಥೆ ಸಂಕ್ಷಿಪ್ತವಾಗಿ';

  @override
  String get outlineCharacters => 'ಪಾತ್ರಗಳು';

  @override
  String get outlineTask => 'ಕೆಲಸ';

  @override
  String get outlineProblem => 'ಸಮಸ್ಯೆ';

  @override
  String get outlineEnding => 'ಮುಗಿಯಿತು';

  @override
  String get outlineAgain => 'ಮತ್ತೆ';

  @override
  String get outlineTell => 'ನಾನು ಹೇಳುತ್ತೇನೆ →';

  @override
  String get outlineHero => 'ನಾಯಕ';

  @override
  String get beatCastTitle => 'ಕಥೆಯಲ್ಲಿ ಯಾರಿದ್ದಾರೆ';

  @override
  String get beatTaskTitle => 'ನಾಯಕ ಏನು ನಿರ್ಧರಿಸಿದ';

  @override
  String get beatProblemTitle => 'ದಾರಿಗೆ ಅಡ್ಡ ಬಂದದ್ದು ಏನು';

  @override
  String get beatEndingTitle => 'ಕೊನೆಗೆ ಏನಾಯಿತು';

  @override
  String get beatCastCaption =>
      'ಪಾತ್ರಗಳನ್ನು ಪರಿಚಯಿಸಿ: ಅವರು ಎಲ್ಲಿದ್ದಾರೆ, ಹೇಗೆ ಕಾಣುತ್ತಾರೆ, ಅವರಲ್ಲಿ ವಿಶೇಷ ಏನು.';

  @override
  String get beatTaskCaption =>
      'ನಾಯಕನಿಗೆ ಏನು ಬೇಕು ಮತ್ತು ಅವನು ಏಕೆ ಹೊರಟನು ಎಂದು ಹೇಳಿ.';

  @override
  String get beatProblemCaption =>
      'ಅವನ ದಾರಿಯಲ್ಲಿ ಏನಾದರೂ ಇಡಿ. ಸ್ವಲ್ಪ ಹೊತ್ತು ಇದು ಆಗುವುದಿಲ್ಲ ಎಂದು ಕಾಣಲಿ.';

  @override
  String get beatEndingCaption =>
      'ಕಥೆಯನ್ನು ಅಂತ್ಯಕ್ಕೆ ಕೊಂಡೊಯ್ಯಿರಿ. ಆತುರ ಬೇಡ, ಮಗು ಅಂತ್ಯವನ್ನೇ ಹೆಚ್ಚು ನೆನಪಿಡುತ್ತದೆ.';

  @override
  String get narrNoEmbedder => 'ಸುಳಿವಿನ ಮಾದರಿ ಈ ಆವೃತ್ತಿಯಲ್ಲಿ ಇಲ್ಲ';

  @override
  String get narrGenericFallback =>
      'ಇದಕ್ಕೆ ಪ್ಯಾಕ್‌ನಲ್ಲಿ ಇನ್ನೂ ಏನೂ ಇಲ್ಲ, ಒಂದು ಸಾಮಾನ್ಯ ಸುಳಿವು:';

  @override
  String get narrNotComposed => 'ಈ ಕಥೆ ಈಗ ಜೋಡಿಸಲ್ಪಟ್ಟಿಲ್ಲ.';

  @override
  String get narrComposeNew => 'ಹೊಸದನ್ನು ಜೋಡಿಸಿ';

  @override
  String narrTitle(int i, int n) {
    return 'ನೀವು ಹೇಳುತ್ತಿದ್ದೀರಿ — $nರಲ್ಲಿ $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'ಹೇಗೆ ಮುಂದುವರಿಸುವುದು: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'ಈಗ ಏನು ನಡೆಯುತ್ತಿದೆ? (ಐಚ್ಛಿಕ, ಹೇಳಿ ಬರೆಸಬಹುದು)';

  @override
  String get narrHintNote =>
      'ಸುಳಿವು, ಇದನ್ನು ಗಟ್ಟಿಯಾಗಿ ಹೇಳಬೇಡಿ, ಇದರಿಂದ ಆರಂಭಿಸಿ ಅಷ್ಟೇ.';

  @override
  String get narrHintGeneric => 'ಸಾಮಾನ್ಯ';

  @override
  String get narrHintMotif => 'ಅಂಶಕ್ಕಾಗಿ';

  @override
  String get narrSoundsNote => 'ಶಬ್ದಗಳು, ಕಥೆಗೆ ಹೊಂದುವಾಗ ಹಾಕಿ.';

  @override
  String get narrMoodTense => 'ಉದ್ವೇಗ';

  @override
  String get narrMoodCalm => 'ಶಾಂತಿ';

  @override
  String get narrSearching => 'ಹುಡುಕುತ್ತಿದೆ…';

  @override
  String get narrHint => 'ಸುಳಿವು ಕೊಡಿ';

  @override
  String get narrAnother => 'ಇನ್ನೊಂದು';

  @override
  String get back => 'ಹಿಂದೆ';

  @override
  String get narrEnd => 'ಮುಗಿಯಿತು';

  @override
  String get narrNext => 'ಮುಂದೆ →';

  @override
  String get narrGoodNight => 'ಶುಭ ರಾತ್ರಿ.';

  @override
  String get narrGoodNightBody =>
      'ಅಂತಿಮ ಚಿತ್ರ ಮತ್ತು ಲೈಬ್ರರಿಗೆ ಉಳಿಸುವುದು ನಮಗೆ ಇನ್ನೂ ಸಾಧ್ಯವಿಲ್ಲ. ಈ ಕಥೆ ಎಲ್ಲಿಗೂ ಹೋಗುವುದಿಲ್ಲ, ನಿಮ್ಮಿಬ್ಬರ ನಡುವೆಯೇ ಉಳಿಯುತ್ತದೆ.';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get settingsRate => 'ಆ್ಯಪ್‌ಗೆ ರೇಟ್ ಮಾಡಿ';

  @override
  String get artExact => 'ಚಿತ್ರ · ಈ ಅಂಶಕ್ಕಾಗಿ';

  @override
  String get artSimilar => 'ಚಿತ್ರ · ಹೋಲುವ ದೃಶ್ಯ';

  @override
  String get artCard => 'ಅಂಶದ ಕಾರ್ಡ್ · ಈ ಹಂತಕ್ಕೆ ಇನ್ನೂ ದೃಶ್ಯವಿಲ್ಲ';

  @override
  String get packDownloadFailed => 'ಕಥೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ.';

  @override
  String get packPartUnavailable => 'ಈ ಭಾಗವನ್ನು ಈಗ ಖರೀದಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get packPurchasePending =>
      'ಖರೀದಿ ಅನುಮೋದನೆಗಾಗಿ ಕಾಯುತ್ತಿದೆ. ಅನುಮೋದನೆ ಸಿಕ್ಕ ತಕ್ಷಣ ಭಾಗ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತದೆ.';

  @override
  String get packPurchaseFailed => 'ಖರೀದಿ ಯಶಸ್ವಿಯಾಗಲಿಲ್ಲ.';

  @override
  String get packScenesFailed => 'ಚಿತ್ರಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗಲಿಲ್ಲ.';

  @override
  String get packNoDownloads => 'ಇಲ್ಲಿ ಡೌನ್‌ಲೋಡ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get packOffline => 'ಇಂಟರ್ನೆಟ್ ಇಲ್ಲ, ಸಿಗ್ನಲ್ ಬಂದಾಗ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get restoreNone => 'ಈ ಖಾತೆಯಲ್ಲಿ ಯಾವ ಖರೀದಿಯೂ ಇಲ್ಲ.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಭಾಗಗಳು ಮರಳಿ ಸಿಕ್ಕಿವೆ. ಗ್ರಹದಿಂದ ಡೌನ್‌ಲೋಡ್ ಮಾಡಬಹುದು.',
      one: '$n ಭಾಗ ಮರಳಿ ಸಿಕ್ಕಿದೆ. ಗ್ರಹದಿಂದ ಡೌನ್‌ಲೋಡ್ ಮಾಡಬಹುದು.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'ಖರೀದಿಗಳನ್ನು ಮರುಪಡೆಯಲಾಗಲಿಲ್ಲ, ಸಿಗ್ನಲ್ ಬಂದಾಗ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get storageTitle => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಕಥೆಗಳು';

  @override
  String get storageEmpty =>
      'ಇನ್ನೂ ಏನೂ ಇಲ್ಲ, ಹೆಚ್ಚಿನ ಕಥೆಗಳು ಗ್ರಹದಿಂದ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತವೆ.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ಪ್ಯಾಕ್‌ಗಳು',
      one: '$n ಪ್ಯಾಕ್',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso ದೃಶ್ಯಗಳು';
  }

  @override
  String get storageFree => 'ಉಚಿತ';

  @override
  String get storageBought => 'ಖರೀದಿಸಿದ್ದು';

  @override
  String get storageDelete => 'ಅಳಿಸಿ';

  @override
  String storageScenesSubtitle(String size) {
    return 'ಹೇಳುವ ಪ್ರತಿ ಹಂತಕ್ಕೂ ಒಂದು ಚಿತ್ರ · $size · ಉಚಿತ';
  }

  @override
  String get storageDownload => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get storageNothingFreed => 'ಕಳೆದ 30 ದಿನಗಳಲ್ಲಿ ಎಲ್ಲವೂ ಬಳಕೆಯಾಗಿದೆ.';

  @override
  String storageFreed(String size) {
    return '$size ಖಾಲಿಯಾಯಿತು.';
  }

  @override
  String get storageFreeUp => 'ಜಾಗ ಖಾಲಿ ಮಾಡಿ (30 ದಿನ ಬಳಸದ್ದು)';

  @override
  String get storageRestoring => 'ಖರೀದಿಗಳನ್ನು ಮರುಪಡೆಯುತ್ತಿದೆ…';

  @override
  String get storageRestore => 'ಖರೀದಿಗಳನ್ನು ಮರುಪಡೆಯಿರಿ';

  @override
  String get decimalSeparator => '.';
}
