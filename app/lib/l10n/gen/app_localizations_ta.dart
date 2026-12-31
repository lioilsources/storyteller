// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'கோளை ஏற்ற முடியவில்லை.';

  @override
  String get globeLoading => 'கோளைத் தயார் செய்கிறேன்…';

  @override
  String get globeTitle => 'கதை எங்கிருந்து வரவேண்டும்?';

  @override
  String get globeDownloadedTooltip => 'பதிவிறக்கிய கதைகள்';

  @override
  String get globeHintFar =>
      'கோளைச் சுழற்றுங்கள் அல்லது ஒரு நாட்டைத் தொடுங்கள். பச்சை நாடுகளுக்கு நம் தொகுப்பிலிருந்து கதைகள் உள்ளன, சாம்பல் நாடுகளுக்கு இன்னும் இல்லை.';

  @override
  String get globeHintNear =>
      'ஒரு நாடு அல்லது கட்டடத்தைத் தொடுங்கள். பச்சை நாடுகளுக்கு நம் தொகுப்பிலிருந்து கதைகள் உள்ளன, சாம்பல் நாடுகளுக்கு இன்னும் இல்லை.';

  @override
  String get globeWhole => 'முழு கோள்';

  @override
  String get globeZoomIn => 'அருகில் கொண்டுவா';

  @override
  String get globeZoomOut => 'தொலைவில் கொண்டுசெல்';

  @override
  String globeZoomInto(String region) {
    return '$region ஐ அருகில் கொண்டுவா →';
  }

  @override
  String get globeTellHere => 'இங்கிருந்து ஒரு கதை சொல்';

  @override
  String globeTellFrom(String from) {
    return '$from கதை சொல் →';
  }

  @override
  String get globeOpenSea => 'திறந்த கடல்';

  @override
  String globeRegionCount(int n) {
    return '$n நாடுகள் சேர்ந்து. அருகில் கொண்டுவந்து ஒன்றைத் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String get globeTurnToCountry =>
      'கோளை ஏதாவது ஒரு நாட்டின் பக்கம் திருப்புங்கள்.';

  @override
  String get globeNothingHere => 'இங்கிருந்து இன்னும் எங்களிடம் கதைகள் இல்லை.';

  @override
  String get globeSpin => 'சுழற்று';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'பேக்கிலிருந்து $n கூறுகள்',
      one: 'பேக்கிலிருந்து $n கூறு',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + பேக்கிலிருந்து $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs கூறுகள்',
      one: '$motifs கூறு',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales கதைகளிலிருந்து',
      one: '$tales கதையிலிருந்து',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'ஸ்டோருக்காகக் காத்திருக்கிறது…';

  @override
  String offerDownloading(int percent) {
    return 'கதைகளைப் பதிவிறக்குகிறது… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n கதைகள்',
      one: '$n கதை',
    );
    return '$name வாங்கு: $_temp0, $price க்கு';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n கதைகள்',
      one: '$n கதை',
    );
    return '$name பதிவிறக்கு: $_temp0 இலவசம் ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n கதைகள்',
      one: '$n கதை',
    );
    return '$name பதிவிறக்கு: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name பதிவிறக்கு';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n கதைகளை',
      one: '$n கதையை',
    );
    return 'இங்கிருந்து $_temp0 $region பேக்கிற்காகத் தயார் செய்கிறோம்.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n இலவசம்';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range பகுதிகளில் $n',
      one: '$region $range பகுதியில் $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n கதைகள்',
      one: '$n கதை',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n கதைகள்',
      one: '$n கதை',
    );
    return '$_temp0 இலவசம்';
  }

  @override
  String talesYouHave(int n) {
    return 'உங்களிடம் $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'இன்னும் $n வருகின்றன',
      one: 'இன்னும் $n வருகிறது',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'கதையில் யார் யார் இருப்பார்கள்?';

  @override
  String get castCaption =>
      'வேறு கதாபாத்திரத்தைப் பெற அட்டையைத் தொடவும். அட்டையை நீக்க அடுக்குக் குறியை அழுத்தவும். இசையும் ஒலிகளும் எப்போதும் நாட்டின் பேக்கிலிருந்து தயாராக இருக்கும், கதாபாத்திரத்தின் படம் மட்டும் சில நேரம் சற்று தாமதமாக வரையப்படும்.';

  @override
  String get castAdd => 'கதாபாத்திரத்தைச் சேர்';

  @override
  String get castCount => 'கதாபாத்திரங்கள்: ';

  @override
  String get castShuffleAll => 'அனைத்தையும் கலக்கு';

  @override
  String get next => 'தொடர் →';

  @override
  String get shuffle => 'கலக்கு';

  @override
  String get motifTaskTitle => 'எந்தப் பணி?';

  @override
  String get motifProblemTitle => 'எந்தப் பிரச்சினை?';

  @override
  String get motifEndingTitle => 'எப்படிப்பட்ட முடிவு?';

  @override
  String get motifTaskCaption =>
      'நாயகனின் பணியைத் தேர்ந்தெடுக்க அட்டையைத் தொடவும்.';

  @override
  String get motifProblemCaption =>
      'தடை அல்லது வில்லனைத் தேர்ந்தெடுக்க அட்டையைத் தொடவும்.';

  @override
  String get motifEndingCaption =>
      'மகிழ்ச்சியான முடிவைத் தேர்ந்தெடுக்க அட்டையைத் தொடவும்.';

  @override
  String get outlineTitle => 'வடிவம்';

  @override
  String get outlineSummary => 'கதை சுருக்கமாக';

  @override
  String get outlineCharacters => 'கதாபாத்திரங்கள்';

  @override
  String get outlineTask => 'பணி';

  @override
  String get outlineProblem => 'பிரச்சினை';

  @override
  String get outlineEnding => 'முற்றும்';

  @override
  String get outlineAgain => 'மீண்டும்';

  @override
  String get outlineTell => 'நான் சொல்கிறேன் →';

  @override
  String get outlineHero => 'நாயகன்';

  @override
  String get beatCastTitle => 'கதையில் யார் இருக்கிறார்கள்';

  @override
  String get beatTaskTitle => 'நாயகன் என்ன முடிவு செய்தான்';

  @override
  String get beatProblemTitle => 'வழியில் என்ன குறுக்கிட்டது';

  @override
  String get beatEndingTitle => 'கடைசியில் என்ன ஆனது';

  @override
  String get beatCastCaption =>
      'கதாபாத்திரங்களை அறிமுகப்படுத்துங்கள்: அவர்கள் எங்கே, எப்படி இருக்கிறார்கள், அவர்களிடம் என்ன சிறப்பு.';

  @override
  String get beatTaskCaption =>
      'நாயகன் எதை விரும்புகிறான், ஏன் புறப்பட்டான் என்று சொல்லுங்கள்.';

  @override
  String get beatProblemCaption =>
      'அவன் வழியில் ஏதாவது வையுங்கள். சிறிது நேரம் இது நடக்காது என்று தோன்றட்டும்.';

  @override
  String get beatEndingCaption =>
      'கதையை முடிவு வரை கொண்டு செல்லுங்கள். அவசரம் வேண்டாம், குழந்தை முடிவைத்தான் அதிகம் நினைவில் வைத்திருக்கும்.';

  @override
  String get narrNoEmbedder => 'குறிப்பு மாதிரி இந்தப் பதிப்பில் இல்லை';

  @override
  String get narrGenericFallback =>
      'இதற்கு பேக்கில் இன்னும் எதுவும் இல்லை, ஒரு பொதுவான குறிப்பு:';

  @override
  String get narrNotComposed => 'இந்தக் கதை இனி அமைக்கப்படவில்லை.';

  @override
  String get narrComposeNew => 'புதியதை அமையுங்கள்';

  @override
  String narrTitle(int i, int n) {
    return 'நீங்கள் சொல்கிறீர்கள் — $n இல் $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'எப்படி இணைப்பது: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'இப்போது என்ன நடக்கிறது? (விருப்பம், சொல்லி எழுதவைக்கலாம்)';

  @override
  String get narrHintNote =>
      'குறிப்பு, இதை உரக்கச் சொல்லாதீர்கள், இதிலிருந்து தொடங்குங்கள் போதும்.';

  @override
  String get narrHintGeneric => 'பொது';

  @override
  String get narrHintMotif => 'கூறுக்கு';

  @override
  String get narrSoundsNote => 'ஒலிகள், கதைக்குப் பொருந்தும்போது இயக்குங்கள்.';

  @override
  String get narrMoodTense => 'பதற்றம்';

  @override
  String get narrMoodCalm => 'அமைதி';

  @override
  String get narrSearching => 'தேடுகிறேன்…';

  @override
  String get narrHint => 'குறிப்பு கொடு';

  @override
  String get narrAnother => 'இன்னொன்று';

  @override
  String get back => 'பின்';

  @override
  String get narrEnd => 'முற்றும்';

  @override
  String get narrNext => 'அடுத்து →';

  @override
  String get narrGoodNight => 'இனிய இரவு.';

  @override
  String get narrGoodNightBody =>
      'இறுதிப் படமும் நூலகத்தில் சேமிப்பதும் எங்களுக்கு இன்னும் முடியவில்லை. இந்தக் கதை எங்கும் போவதில்லை, உங்களிடையே தங்கிவிடுகிறது.';

  @override
  String get close => 'மூடு';

  @override
  String get settingsRate => 'ஆப்பை மதிப்பிடுங்கள்';

  @override
  String get artExact => 'விளக்கப்படம் · இந்தக் கூறுக்கு';

  @override
  String get artSimilar => 'விளக்கப்படம் · ஒத்த காட்சி';

  @override
  String get artCard => 'கூறு அட்டை · இந்தப் படிக்கு இன்னும் காட்சி இல்லை';

  @override
  String get packDownloadFailed => 'கதைகளைப் பதிவிறக்க முடியவில்லை.';

  @override
  String get packPartUnavailable => 'இந்தப் பகுதியை இப்போது வாங்க முடியாது.';

  @override
  String get packPurchasePending =>
      'வாங்குதல் அனுமதிக்காகக் காத்திருக்கிறது. அனுமதி கிடைத்ததும் பகுதி பதிவிறக்கப்படும்.';

  @override
  String get packPurchaseFailed => 'வாங்குதல் நடக்கவில்லை.';

  @override
  String get packScenesFailed => 'படங்களைப் பதிவிறக்க முடியவில்லை.';

  @override
  String get packNoDownloads => 'இங்கே பதிவிறக்கம் கிடைக்காது.';

  @override
  String get packOffline =>
      'இணைய இணைப்பு இல்லை, சிக்னல் கிடைத்ததும் மீண்டும் முயலுங்கள்.';

  @override
  String get restoreNone => 'இந்தக் கணக்கில் வாங்குதல்கள் எதுவும் இல்லை.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n பகுதிகள் மீட்கப்பட்டன. கோளிலிருந்து பதிவிறக்கலாம்.',
      one: '$n பகுதி மீட்கப்பட்டது. கோளிலிருந்து பதிவிறக்கலாம்.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'வாங்குதல்களை மீட்க முடியவில்லை, சிக்னல் கிடைத்ததும் மீண்டும் முயலுங்கள்.';

  @override
  String get storageTitle => 'பதிவிறக்கிய கதைகள்';

  @override
  String get storageEmpty =>
      'இன்னும் எதுவும் இல்லை, மேலும் கதைகள் கோளிலிருந்து பதிவிறக்கப்படும்.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n பேக்குகள்',
      one: '$n பேக்',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso காட்சிகள்';
  }

  @override
  String get storageFree => 'இலவசம்';

  @override
  String get storageBought => 'வாங்கியது';

  @override
  String get storageDelete => 'நீக்கு';

  @override
  String storageScenesSubtitle(String size) {
    return 'சொல்லலின் ஒவ்வொரு படிக்கும் ஒரு படம் · $size · இலவசம்';
  }

  @override
  String get storageDownload => 'பதிவிறக்கு';

  @override
  String get storageNothingFreed =>
      'கடந்த 30 நாட்களில் அனைத்தும் பயன்படுத்தப்பட்டன.';

  @override
  String storageFreed(String size) {
    return '$size விடுவிக்கப்பட்டது.';
  }

  @override
  String get storageFreeUp => 'இடத்தை விடுவி (30 நாட்கள் பயன்படுத்தாதது)';

  @override
  String get storageRestoring => 'வாங்குதல்களை மீட்கிறது…';

  @override
  String get storageRestore => 'வாங்குதல்களை மீட்டெடு';

  @override
  String get decimalSeparator => '.';
}
