// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'గ్రహాన్ని లోడ్ చేయలేకపోయాం.';

  @override
  String get globeLoading => 'గ్రహాన్ని సిద్ధం చేస్తున్నాను…';

  @override
  String get globeTitle => 'కథ ఎక్కడి నుండి రావాలి?';

  @override
  String get globeDownloadedTooltip => 'డౌన్‌లోడ్ చేసిన కథలు';

  @override
  String get globeHintFar =>
      'గ్రహాన్ని తిప్పండి లేదా ఒక దేశాన్ని తాకండి. ఆకుపచ్చ దేశాలకు మా సేకరణలోని కథలు ఉన్నాయి, బూడిద రంగు దేశాలకు ఇంకా లేవు.';

  @override
  String get globeHintNear =>
      'ఒక దేశాన్ని లేదా కట్టడాన్ని తాకండి. ఆకుపచ్చ దేశాలకు మా సేకరణలోని కథలు ఉన్నాయి, బూడిద రంగు దేశాలకు ఇంకా లేవు.';

  @override
  String get globeWhole => 'పూర్తి గ్రహం';

  @override
  String get globeZoomIn => 'దగ్గరకు తీసుకురండి';

  @override
  String get globeZoomOut => 'దూరం చేయండి';

  @override
  String globeZoomInto(String region) {
    return '$region ను దగ్గరకు తీసుకురండి →';
  }

  @override
  String get globeTellHere => 'ఇక్కడి కథ చెప్పండి';

  @override
  String globeTellFrom(String from) {
    return '$from కథ చెప్పండి →';
  }

  @override
  String get globeOpenSea => 'తెరిచిన సముద్రం';

  @override
  String globeRegionCount(int n) {
    return '$n దేశాలు కలిపి. దగ్గరకు తెచ్చి ఒకదాన్ని ఎంచుకోండి.';
  }

  @override
  String get globeTurnToCountry => 'గ్రహాన్ని ఏదైనా దేశం వైపు తిప్పండి.';

  @override
  String get globeNothingHere => 'ఇక్కడి నుండి మా వద్ద ఇంకా కథలు లేవు.';

  @override
  String get globeSpin => 'తిప్పండి';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ప్యాక్ నుండి $n అంశాలు',
      one: 'ప్యాక్ నుండి $n అంశం',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + ప్యాక్ నుండి $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs అంశాలు',
      one: '$motifs అంశం',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales కథల నుండి',
      one: '$tales కథ నుండి',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'స్టోర్ కోసం వేచి ఉంది…';

  @override
  String offerDownloading(int percent) {
    return 'కథలను డౌన్‌లోడ్ చేస్తోంది… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n కథలు',
      one: '$n కథ',
    );
    return '$name కొనండి: $_temp0, $price కు';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n కథలు',
      one: '$n కథ',
    );
    return '$name డౌన్‌లోడ్ చేయండి: $_temp0 ఉచితం ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n కథలు',
      one: '$n కథ',
    );
    return '$name డౌన్‌లోడ్ చేయండి: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name డౌన్‌లోడ్ చేయండి';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n కథలను',
      one: '$n కథను',
    );
    return 'ఇక్కడి $_temp0 $region ప్యాక్ కోసం సిద్ధం చేస్తున్నాం.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n ఉచితం';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range భాగాలలో $n',
      one: '$region $range భాగంలో $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n కథలు',
      one: '$n కథ',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n కథలు',
      one: '$n కథ',
    );
    return '$_temp0 ఉచితం';
  }

  @override
  String talesYouHave(int n) {
    return 'మీ వద్ద $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ఇంకా $n వస్తున్నాయి',
      one: 'ఇంకా $n వస్తోంది',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'కథలో ఎవరెవరు ఉంటారు?';

  @override
  String get castCaption =>
      'మరో పాత్ర కోసం కార్డును తాకండి. కార్డును తొలగించడానికి క్రాస్ నొక్కండి. సంగీతం, శబ్దాలు ఎల్లప్పుడూ దేశ ప్యాక్ నుండి సిద్ధంగా ఉంటాయి, పాత్ర చిత్రం మాత్రం కొన్నిసార్లు కొద్దిగా ఆలస్యంగా గీయబడుతుంది.';

  @override
  String get castAdd => 'పాత్రను జోడించండి';

  @override
  String get castCount => 'పాత్రలు: ';

  @override
  String get castShuffleAll => 'అన్నింటినీ కలపండి';

  @override
  String get next => 'కొనసాగించండి →';

  @override
  String get shuffle => 'కలపండి';

  @override
  String get motifTaskTitle => 'ఏ పని?';

  @override
  String get motifProblemTitle => 'ఏ సమస్య?';

  @override
  String get motifEndingTitle => 'ఎలాంటి ముగింపు?';

  @override
  String get motifTaskCaption => 'హీరో పనిని ఎంచుకోవడానికి కార్డును తాకండి.';

  @override
  String get motifProblemCaption =>
      'అడ్డంకి లేదా విలన్‌ను ఎంచుకోవడానికి కార్డును తాకండి.';

  @override
  String get motifEndingCaption => 'సుఖాంతాన్ని ఎంచుకోవడానికి కార్డును తాకండి.';

  @override
  String get outlineTitle => 'రూపురేఖ';

  @override
  String get outlineSummary => 'క్లుప్తంగా కథ';

  @override
  String get outlineCharacters => 'పాత్రలు';

  @override
  String get outlineTask => 'పని';

  @override
  String get outlineProblem => 'సమస్య';

  @override
  String get outlineEnding => 'సమాప్తం';

  @override
  String get outlineAgain => 'మళ్లీ';

  @override
  String get outlineTell => 'నేను చెబుతాను →';

  @override
  String get outlineHero => 'హీరో';

  @override
  String get beatCastTitle => 'కథలో ఎవరున్నారు';

  @override
  String get beatTaskTitle => 'హీరో ఏమి నిశ్చయించాడు';

  @override
  String get beatProblemTitle => 'దారిలో ఏమి అడ్డుపడింది';

  @override
  String get beatEndingTitle => 'చివరికి ఏమైంది';

  @override
  String get beatCastCaption =>
      'పాత్రలను పరిచయం చేయండి: వారు ఎక్కడ ఉన్నారు, ఎలా ఉంటారు, వారిలో ప్రత్యేకత ఏమిటి.';

  @override
  String get beatTaskCaption =>
      'హీరో ఏమి కోరుకుంటున్నాడో, ఎందుకు బయలుదేరాడో చెప్పండి.';

  @override
  String get beatProblemCaption =>
      'అతని దారిలో ఏదైనా పెట్టండి. కాసేపు ఇది జరగదేమో అనిపించనివ్వండి.';

  @override
  String get beatEndingCaption =>
      'కథను ముగింపు వరకు తీసుకెళ్లండి. తొందర వద్దు, పిల్లలు ముగింపునే ఎక్కువగా గుర్తుంచుకుంటారు.';

  @override
  String get narrNoEmbedder => 'సూచన మోడల్ ఈ వెర్షన్‌లో లేదు';

  @override
  String get narrGenericFallback =>
      'దీనికి ప్యాక్‌లో ఇంకా ఏమీ లేదు, ఒక సాధారణ సూచన:';

  @override
  String get narrNotComposed => 'ఈ కథ ఇక అమర్చబడి లేదు.';

  @override
  String get narrComposeNew => 'కొత్తది అమర్చండి';

  @override
  String narrTitle(int i, int n) {
    return 'మీరు చెబుతున్నారు — $n లో $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'ఎలా కలపాలి: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'ఇప్పుడు ఏమి జరుగుతోంది? (ఐచ్ఛికం, చెప్పి రాయించవచ్చు)';

  @override
  String get narrHintNote =>
      'సూచన, దీన్ని బిగ్గరగా చెప్పకండి, ఇక్కడినుండి మొదలుపెట్టండి చాలు.';

  @override
  String get narrHintGeneric => 'సాధారణ';

  @override
  String get narrHintMotif => 'అంశం కోసం';

  @override
  String get narrSoundsNote => 'శబ్దాలు, కథకు సరిపోయినప్పుడు ప్లే చేయండి.';

  @override
  String get narrMoodTense => 'ఉత్కంఠ';

  @override
  String get narrMoodCalm => 'ప్రశాంతత';

  @override
  String get narrSearching => 'వెతుకుతోంది…';

  @override
  String get narrHint => 'సూచన ఇవ్వండి';

  @override
  String get narrAnother => 'ఇంకొకటి';

  @override
  String get back => 'వెనుకకు';

  @override
  String get narrEnd => 'సమాప్తం';

  @override
  String get narrNext => 'తరువాత →';

  @override
  String get narrGoodNight => 'శుభరాత్రి.';

  @override
  String get narrGoodNightBody =>
      'చివరి చిత్రం, లైబ్రరీలో భద్రపరచడం మేము ఇంకా చేయలేము. ఈ కథ ఎక్కడికీ వెళ్లదు, మీ ఇద్దరి మధ్యే ఉండిపోతుంది.';

  @override
  String get close => 'మూసివేయండి';

  @override
  String get settingsRate => 'యాప్‌ను రేట్ చేయండి';

  @override
  String get artExact => 'చిత్రం · ఈ అంశం కోసం';

  @override
  String get artSimilar => 'చిత్రం · సమానమైన దృశ్యం';

  @override
  String get artCard => 'అంశం కార్డ్ · ఈ దశకు ఇంకా దృశ్యం లేదు';

  @override
  String get packDownloadFailed => 'కథలను డౌన్‌లోడ్ చేయలేకపోయాం.';

  @override
  String get packPartUnavailable => 'ఈ భాగాన్ని ఇప్పుడు కొనలేరు.';

  @override
  String get packPurchasePending =>
      'కొనుగోలు ఆమోదం కోసం వేచి ఉంది. ఆమోదం రాగానే భాగం డౌన్‌లోడ్ అవుతుంది.';

  @override
  String get packPurchaseFailed => 'కొనుగోలు పూర్తి కాలేదు.';

  @override
  String get packScenesFailed => 'చిత్రాలను డౌన్‌లోడ్ చేయలేకపోయాం.';

  @override
  String get packNoDownloads => 'ఇక్కడ డౌన్‌లోడ్ అందుబాటులో లేదు.';

  @override
  String get packOffline =>
      'ఇంటర్నెట్ లేదు, సిగ్నల్ వచ్చాక మళ్లీ ప్రయత్నించండి.';

  @override
  String get restoreNone => 'ఈ ఖాతాలో కొనుగోళ్లు ఏవీ లేవు.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n భాగాలు పునరుద్ధరించబడ్డాయి. గ్రహం నుండి డౌన్‌లోడ్ చేసుకోవచ్చు.',
      one: '$n భాగం పునరుద్ధరించబడింది. గ్రహం నుండి డౌన్‌లోడ్ చేసుకోవచ్చు.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'కొనుగోళ్లను పునరుద్ధరించలేకపోయాం, సిగ్నల్ వచ్చాక మళ్లీ ప్రయత్నించండి.';

  @override
  String get storageTitle => 'డౌన్‌లోడ్ చేసిన కథలు';

  @override
  String get storageEmpty =>
      'ఇంకా ఏమీ లేదు, మరిన్ని కథలు గ్రహం నుండి డౌన్‌లోడ్ అవుతాయి.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ప్యాక్‌లు',
      one: '$n ప్యాక్',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso దృశ్యాలు';
  }

  @override
  String get storageFree => 'ఉచితం';

  @override
  String get storageBought => 'కొన్నది';

  @override
  String get storageDelete => 'తొలగించండి';

  @override
  String storageScenesSubtitle(String size) {
    return 'చెప్పడంలోని ప్రతి దశకు ఒక చిత్రం · $size · ఉచితం';
  }

  @override
  String get storageDownload => 'డౌన్‌లోడ్ చేయండి';

  @override
  String get storageNothingFreed => 'గత 30 రోజుల్లో అన్నీ ఉపయోగించబడ్డాయి.';

  @override
  String storageFreed(String size) {
    return '$size ఖాళీ అయ్యింది.';
  }

  @override
  String get storageFreeUp => 'స్థలం ఖాళీ చేయండి (30 రోజులు వాడనివి)';

  @override
  String get storageRestoring => 'కొనుగోళ్లను పునరుద్ధరిస్తోంది…';

  @override
  String get storageRestore => 'కొనుగోళ్లను పునరుద్ధరించండి';

  @override
  String get decimalSeparator => '.';
}
