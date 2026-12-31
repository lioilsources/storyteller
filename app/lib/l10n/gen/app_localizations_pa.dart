// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'ਗ੍ਰਹਿ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ।';

  @override
  String get globeLoading => 'ਗ੍ਰਹਿ ਤਿਆਰ ਕਰ ਰਿਹਾ ਹਾਂ…';

  @override
  String get globeTitle => 'ਕਹਾਣੀ ਕਿੱਥੋਂ ਦੀ ਹੋਵੇਗੀ?';

  @override
  String get globeDownloadedTooltip => 'ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਕਹਾਣੀਆਂ';

  @override
  String get globeHintFar =>
      'ਗ੍ਰਹਿ ਨੂੰ ਘੁਮਾਓ ਜਾਂ ਕਿਸੇ ਦੇਸ਼ ਨੂੰ ਛੂਹੋ। ਹਰੇ ਦੇਸ਼ਾਂ ਦੀਆਂ ਕਹਾਣੀਆਂ ਸਾਡੇ ਸੰਗ੍ਰਹਿ ਵਿੱਚ ਹਨ, ਸਲੇਟੀ ਦੇਸ਼ਾਂ ਦੀਆਂ ਹਾਲੇ ਨਹੀਂ।';

  @override
  String get globeHintNear =>
      'ਕਿਸੇ ਦੇਸ਼ ਜਾਂ ਇਮਾਰਤ ਨੂੰ ਛੂਹੋ। ਹਰੇ ਦੇਸ਼ਾਂ ਦੀਆਂ ਕਹਾਣੀਆਂ ਸਾਡੇ ਸੰਗ੍ਰਹਿ ਵਿੱਚ ਹਨ, ਸਲੇਟੀ ਦੇਸ਼ਾਂ ਦੀਆਂ ਹਾਲੇ ਨਹੀਂ।';

  @override
  String get globeWhole => 'ਪੂਰਾ ਗ੍ਰਹਿ';

  @override
  String get globeZoomIn => 'ਨੇੜੇ ਲਿਆਓ';

  @override
  String get globeZoomOut => 'ਦੂਰ ਕਰੋ';

  @override
  String globeZoomInto(String region) {
    return '$region ਨੂੰ ਨੇੜੇ ਲਿਆਓ →';
  }

  @override
  String get globeTellHere => 'ਇੱਥੋਂ ਦੀ ਕਹਾਣੀ ਸੁਣਾਓ';

  @override
  String globeTellFrom(String from) {
    return '$from ਦੀ ਕਹਾਣੀ ਸੁਣਾਓ →';
  }

  @override
  String get globeOpenSea => 'ਖੁੱਲ੍ਹਾ ਸਮੁੰਦਰ';

  @override
  String globeRegionCount(int n) {
    return '$n ਦੇਸ਼ ਇਕੱਠੇ। ਨੇੜੇ ਲਿਆ ਕੇ ਇੱਕ ਚੁਣੋ।';
  }

  @override
  String get globeTurnToCountry => 'ਗ੍ਰਹਿ ਨੂੰ ਕਿਸੇ ਦੇਸ਼ ਵੱਲ ਘੁਮਾਓ।';

  @override
  String get globeNothingHere => 'ਇੱਥੋਂ ਦੀ ਕੋਈ ਕਹਾਣੀ ਹਾਲੇ ਸਾਡੇ ਕੋਲ ਨਹੀਂ ਹੈ।';

  @override
  String get globeSpin => 'ਘੁਮਾਓ';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਪੈਕ ਵਿੱਚੋਂ $n ਤੱਤ',
      one: 'ਪੈਕ ਵਿੱਚੋਂ $n ਤੱਤ',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + ਪੈਕ ਵਿੱਚੋਂ $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs ਤੱਤ',
      one: '$motifs ਤੱਤ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales ਕਹਾਣੀਆਂ ਵਿੱਚੋਂ',
      one: '$tales ਕਹਾਣੀ ਵਿੱਚੋਂ',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'ਸਟੋਰ ਦੀ ਉਡੀਕ…';

  @override
  String offerDownloading(int percent) {
    return 'ਕਹਾਣੀਆਂ ਡਾਊਨਲੋਡ ਹੋ ਰਹੀਆਂ ਹਨ… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਕਹਾਣੀਆਂ',
      one: '$n ਕਹਾਣੀ',
    );
    return '$name ਖਰੀਦੋ: $_temp0, $price ਵਿੱਚ';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਕਹਾਣੀਆਂ',
      one: '$n ਕਹਾਣੀ',
    );
    return '$name ਡਾਊਨਲੋਡ ਕਰੋ: $_temp0 ਮੁਫ਼ਤ ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਕਹਾਣੀਆਂ',
      one: '$n ਕਹਾਣੀ',
    );
    return '$name ਡਾਊਨਲੋਡ ਕਰੋ: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name ਡਾਊਨਲੋਡ ਕਰੋ';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਕਹਾਣੀਆਂ',
      one: '$n ਕਹਾਣੀ',
    );
    return 'ਇੱਥੋਂ ਦੀਆਂ $_temp0 $region ਪੈਕ ਲਈ ਤਿਆਰ ਕਰ ਰਹੇ ਹਾਂ।';
  }

  @override
  String talesFreeCount(int n) {
    return '$n ਮੁਫ਼ਤ';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range ਭਾਗਾਂ ਵਿੱਚ $n',
      one: '$region $range ਭਾਗ ਵਿੱਚ $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਕਹਾਣੀਆਂ',
      one: '$n ਕਹਾਣੀ',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਕਹਾਣੀਆਂ',
      one: '$n ਕਹਾਣੀ',
    );
    return '$_temp0 ਮੁਫ਼ਤ';
  }

  @override
  String talesYouHave(int n) {
    return 'ਤੁਹਾਡੇ ਕੋਲ $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ਹੋਰ $n ਆ ਰਹੀਆਂ ਹਨ',
      one: 'ਹੋਰ $n ਆ ਰਹੀ ਹੈ',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'ਕਹਾਣੀ ਵਿੱਚ ਕੌਣ-ਕੌਣ ਹੋਵੇਗਾ?';

  @override
  String get castCaption =>
      'ਹੋਰ ਪਾਤਰ ਲਈ ਕਾਰਡ ਨੂੰ ਛੂਹੋ। ਕਾਰਡ ਹਟਾਉਣ ਲਈ ਕਰਾਸ ਦਬਾਓ। ਸੰਗੀਤ ਅਤੇ ਆਵਾਜ਼ਾਂ ਹਮੇਸ਼ਾ ਦੇਸ਼ ਦੇ ਪੈਕ ਤੋਂ ਤਿਆਰ ਮਿਲਦੀਆਂ ਹਨ, ਸਿਰਫ਼ ਪਾਤਰ ਦੀ ਤਸਵੀਰ ਕਈ ਵਾਰ ਥੋੜ੍ਹੀ ਦੇਰ ਨਾਲ ਬਣਦੀ ਹੈ।';

  @override
  String get castAdd => 'ਪਾਤਰ ਜੋੜੋ';

  @override
  String get castCount => 'ਪਾਤਰ: ';

  @override
  String get castShuffleAll => 'ਸਭ ਨੂੰ ਫੈਂਟੋ';

  @override
  String get next => 'ਅੱਗੇ ਵਧੋ →';

  @override
  String get shuffle => 'ਫੈਂਟੋ';

  @override
  String get motifTaskTitle => 'ਕਿਹੜਾ ਕੰਮ?';

  @override
  String get motifProblemTitle => 'ਕਿਹੜੀ ਸਮੱਸਿਆ?';

  @override
  String get motifEndingTitle => 'ਕਿਹੋ ਜਿਹਾ ਅੰਤ?';

  @override
  String get motifTaskCaption => 'ਨਾਇਕ ਦਾ ਕੰਮ ਚੁਣਨ ਲਈ ਕਾਰਡ ਨੂੰ ਛੂਹੋ।';

  @override
  String get motifProblemCaption => 'ਰੁਕਾਵਟ ਜਾਂ ਖਲਨਾਇਕ ਚੁਣਨ ਲਈ ਕਾਰਡ ਨੂੰ ਛੂਹੋ।';

  @override
  String get motifEndingCaption => 'ਖੁਸ਼ੀ ਭਰਿਆ ਅੰਤ ਚੁਣਨ ਲਈ ਕਾਰਡ ਨੂੰ ਛੂਹੋ।';

  @override
  String get outlineTitle => 'ਰੂਪ-ਰੇਖਾ';

  @override
  String get outlineSummary => 'ਸੰਖੇਪ ਵਿੱਚ ਕਹਾਣੀ';

  @override
  String get outlineCharacters => 'ਪਾਤਰ';

  @override
  String get outlineTask => 'ਕੰਮ';

  @override
  String get outlineProblem => 'ਸਮੱਸਿਆ';

  @override
  String get outlineEnding => 'ਸਮਾਪਤ';

  @override
  String get outlineAgain => 'ਦੁਬਾਰਾ';

  @override
  String get outlineTell => 'ਮੈਂ ਸੁਣਾਉਂਦਾ ਹਾਂ →';

  @override
  String get outlineHero => 'ਨਾਇਕ';

  @override
  String get beatCastTitle => 'ਕਹਾਣੀ ਵਿੱਚ ਕੌਣ ਹੈ';

  @override
  String get beatTaskTitle => 'ਨਾਇਕ ਨੇ ਕੀ ਠਾਣਿਆ';

  @override
  String get beatProblemTitle => 'ਰਾਹ ਵਿੱਚ ਕੀ ਆ ਗਿਆ';

  @override
  String get beatEndingTitle => 'ਅੰਤ ਵਿੱਚ ਕੀ ਹੋਇਆ';

  @override
  String get beatCastCaption =>
      'ਪਾਤਰਾਂ ਦੀ ਜਾਣ-ਪਛਾਣ ਕਰਾਓ: ਉਹ ਕਿੱਥੇ ਹਨ, ਕਿਹੋ ਜਿਹੇ ਲੱਗਦੇ ਹਨ, ਉਨ੍ਹਾਂ ਵਿੱਚ ਖ਼ਾਸ ਕੀ ਹੈ।';

  @override
  String get beatTaskCaption => 'ਦੱਸੋ ਕਿ ਨਾਇਕ ਕੀ ਚਾਹੁੰਦਾ ਹੈ ਅਤੇ ਕਿਉਂ ਤੁਰ ਪਿਆ।';

  @override
  String get beatProblemCaption =>
      'ਉਸ ਦੇ ਰਾਹ ਵਿੱਚ ਕੁਝ ਖੜ੍ਹਾ ਕਰ ਦਿਓ। ਥੋੜ੍ਹੀ ਦੇਰ ਲਈ ਲੱਗੇ ਕਿ ਇਹ ਨਹੀਂ ਹੋਵੇਗਾ।';

  @override
  String get beatEndingCaption =>
      'ਕਹਾਣੀ ਨੂੰ ਅੰਤ ਤੱਕ ਪਹੁੰਚਾਓ। ਕਾਹਲੀ ਨਾ ਕਰੋ, ਬੱਚਾ ਅੰਤ ਨੂੰ ਸਭ ਤੋਂ ਵੱਧ ਯਾਦ ਰੱਖਦਾ ਹੈ।';

  @override
  String get narrNoEmbedder => 'ਸੰਕੇਤ ਮਾਡਲ ਇਸ ਵਰਜਨ ਵਿੱਚ ਨਹੀਂ ਹੈ।';

  @override
  String get narrGenericFallback =>
      'ਇਸ ਲਈ ਪੈਕ ਵਿੱਚ ਹਾਲੇ ਕੁਝ ਨਹੀਂ ਹੈ, ਇੱਕ ਆਮ ਸੰਕੇਤ:';

  @override
  String get narrNotComposed => 'ਇਹ ਕਹਾਣੀ ਹੁਣ ਜੋੜੀ ਹੋਈ ਨਹੀਂ ਹੈ।';

  @override
  String get narrComposeNew => 'ਨਵੀਂ ਜੋੜੋ';

  @override
  String narrTitle(int i, int n) {
    return 'ਤੁਸੀਂ ਸੁਣਾ ਰਹੇ ਹੋ — $n ਵਿੱਚੋਂ $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'ਕਿਵੇਂ ਜੋੜਨਾ ਹੈ: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'ਹੁਣ ਕੀ ਹੋ ਰਿਹਾ ਹੈ? (ਵਿਕਲਪਿਕ, ਬੋਲ ਕੇ ਲਿਖਵਾ ਸਕਦੇ ਹੋ)';

  @override
  String get narrHintNote => 'ਸੰਕੇਤ, ਇਸਨੂੰ ਉੱਚੀ ਨਾ ਬੋਲੋ, ਬੱਸ ਇੱਥੋਂ ਸ਼ੁਰੂ ਕਰੋ।';

  @override
  String get narrHintGeneric => 'ਆਮ';

  @override
  String get narrHintMotif => 'ਤੱਤ ਲਈ';

  @override
  String get narrSoundsNote => 'ਆਵਾਜ਼ਾਂ, ਕਹਾਣੀ ਨਾਲ ਮੇਲ ਖਾਣ ’ਤੇ ਚਲਾਓ।';

  @override
  String get narrMoodTense => 'ਤਣਾਅ';

  @override
  String get narrMoodCalm => 'ਸ਼ਾਂਤੀ';

  @override
  String get narrSearching => 'ਲੱਭ ਰਿਹਾ ਹਾਂ…';

  @override
  String get narrHint => 'ਸੰਕੇਤ ਦਿਓ';

  @override
  String get narrAnother => 'ਇੱਕ ਹੋਰ';

  @override
  String get back => 'ਪਿੱਛੇ';

  @override
  String get narrEnd => 'ਸਮਾਪਤ';

  @override
  String get narrNext => 'ਅੱਗੇ →';

  @override
  String get narrGoodNight => 'ਸ਼ੁਭ ਰਾਤਰੀ।';

  @override
  String get narrGoodNightBody =>
      'ਅੰਤਿਮ ਤਸਵੀਰ ਅਤੇ ਲਾਇਬ੍ਰੇਰੀ ਵਿੱਚ ਸੰਭਾਲਣਾ ਅਸੀਂ ਹਾਲੇ ਨਹੀਂ ਕਰ ਸਕਦੇ। ਇਹ ਕਹਾਣੀ ਕਿਤੇ ਨਹੀਂ ਜਾਂਦੀ, ਤੁਹਾਡੇ ਵਿਚਕਾਰ ਹੀ ਰਹਿੰਦੀ ਹੈ।';

  @override
  String get close => 'ਬੰਦ ਕਰੋ';

  @override
  String get settingsRate => 'ਐਪ ਨੂੰ ਰੇਟ ਕਰੋ';

  @override
  String get artExact => 'ਚਿੱਤਰ · ਇਸ ਤੱਤ ਲਈ';

  @override
  String get artSimilar => 'ਚਿੱਤਰ · ਮਿਲਦਾ-ਜੁਲਦਾ ਦ੍ਰਿਸ਼';

  @override
  String get artCard => 'ਤੱਤ ਕਾਰਡ · ਇਸ ਕਦਮ ਲਈ ਹਾਲੇ ਦ੍ਰਿਸ਼ ਨਹੀਂ ਹੈ';

  @override
  String get packDownloadFailed => 'ਕਹਾਣੀਆਂ ਡਾਊਨਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀਆਂ।';

  @override
  String get packPartUnavailable => 'ਇਹ ਭਾਗ ਹੁਣ ਖਰੀਦਿਆ ਨਹੀਂ ਜਾ ਸਕਦਾ।';

  @override
  String get packPurchasePending =>
      'ਖਰੀਦ ਮਨਜ਼ੂਰੀ ਦੀ ਉਡੀਕ ਵਿੱਚ ਹੈ। ਮਨਜ਼ੂਰ ਹੁੰਦਿਆਂ ਹੀ ਭਾਗ ਡਾਊਨਲੋਡ ਹੋ ਜਾਵੇਗਾ।';

  @override
  String get packPurchaseFailed => 'ਖਰੀਦ ਪੂਰੀ ਨਹੀਂ ਹੋਈ।';

  @override
  String get packScenesFailed => 'ਤਸਵੀਰਾਂ ਡਾਊਨਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀਆਂ।';

  @override
  String get packNoDownloads => 'ਇੱਥੇ ਡਾਊਨਲੋਡ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get packOffline =>
      'ਇੰਟਰਨੈੱਟ ਨਹੀਂ ਹੈ, ਸਿਗਨਲ ਆਉਣ ’ਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get restoreNone => 'ਇਸ ਖਾਤੇ ਵਿੱਚ ਕੋਈ ਖਰੀਦ ਨਹੀਂ ਹੈ।';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਭਾਗ ਬਹਾਲ ਹੋਏ। ਤੁਸੀਂ ਉਨ੍ਹਾਂ ਨੂੰ ਗ੍ਰਹਿ ਤੋਂ ਡਾਊਨਲੋਡ ਕਰ ਸਕਦੇ ਹੋ।',
      one: '$n ਭਾਗ ਬਹਾਲ ਹੋਇਆ। ਤੁਸੀਂ ਉਸਨੂੰ ਗ੍ਰਹਿ ਤੋਂ ਡਾਊਨਲੋਡ ਕਰ ਸਕਦੇ ਹੋ।',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'ਖਰੀਦਾਂ ਬਹਾਲ ਨਹੀਂ ਹੋ ਸਕੀਆਂ, ਸਿਗਨਲ ਆਉਣ ’ਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get storageTitle => 'ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਕਹਾਣੀਆਂ';

  @override
  String get storageEmpty =>
      'ਹਾਲੇ ਕੁਝ ਨਹੀਂ, ਹੋਰ ਕਹਾਣੀਆਂ ਗ੍ਰਹਿ ਤੋਂ ਡਾਊਨਲੋਡ ਹੋਣਗੀਆਂ।';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ਪੈਕ',
      one: '$n ਪੈਕ',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso ਦੇ ਦ੍ਰਿਸ਼';
  }

  @override
  String get storageFree => 'ਮੁਫ਼ਤ';

  @override
  String get storageBought => 'ਖਰੀਦਿਆ';

  @override
  String get storageDelete => 'ਮਿਟਾਓ';

  @override
  String storageScenesSubtitle(String size) {
    return 'ਸੁਣਾਉਣ ਦੇ ਹਰ ਕਦਮ ਲਈ ਇੱਕ ਤਸਵੀਰ · $size · ਮੁਫ਼ਤ';
  }

  @override
  String get storageDownload => 'ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get storageNothingFreed => 'ਪਿਛਲੇ 30 ਦਿਨਾਂ ਵਿੱਚ ਸਭ ਕੁਝ ਵਰਤਿਆ ਗਿਆ ਹੈ।';

  @override
  String storageFreed(String size) {
    return '$size ਖਾਲੀ ਹੋਇਆ।';
  }

  @override
  String get storageFreeUp => 'ਥਾਂ ਖਾਲੀ ਕਰੋ (30 ਦਿਨ ਨਾ ਵਰਤੀ)';

  @override
  String get storageRestoring => 'ਖਰੀਦਾਂ ਬਹਾਲ ਹੋ ਰਹੀਆਂ ਹਨ…';

  @override
  String get storageRestore => 'ਖਰੀਦਾਂ ਬਹਾਲ ਕਰੋ';

  @override
  String get decimalSeparator => '.';
}
