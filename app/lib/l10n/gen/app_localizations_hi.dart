// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'ग्रह लोड नहीं हो सका।';

  @override
  String get globeLoading => 'ग्रह तैयार कर रहा हूँ…';

  @override
  String get globeTitle => 'कहानी कहाँ की होगी?';

  @override
  String get globeDownloadedTooltip => 'डाउनलोड की हुई कहानियाँ';

  @override
  String get globeHintFar =>
      'ग्रह को घुमाएँ या किसी देश को छुएँ। हरे देशों की कहानियाँ हमारे संग्रह में हैं, भूरे देशों की अभी नहीं।';

  @override
  String get globeHintNear =>
      'किसी देश या इमारत को छुएँ। हरे देशों की कहानियाँ हमारे संग्रह में हैं, भूरे देशों की अभी नहीं।';

  @override
  String get globeWhole => 'पूरा ग्रह';

  @override
  String get globeZoomIn => 'पास लाएँ';

  @override
  String get globeZoomOut => 'दूर करें';

  @override
  String globeZoomInto(String region) {
    return '$region पास लाएँ →';
  }

  @override
  String get globeTellHere => 'यहाँ की कहानी सुनाएँ';

  @override
  String globeTellFrom(String from) {
    return '$from की कहानी सुनाएँ →';
  }

  @override
  String get globeOpenSea => 'खुला समुद्र';

  @override
  String globeRegionCount(int n) {
    return '$n देश साथ-साथ। पास लाकर एक चुनें।';
  }

  @override
  String get globeTurnToCountry => 'ग्रह को किसी देश की ओर घुमाएँ।';

  @override
  String get globeNothingHere => 'यहाँ की कोई कहानी अभी हमारे पास नहीं है।';

  @override
  String get globeSpin => 'घुमाएँ';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पैक से $n तत्व',
      one: 'पैक से $n तत्व',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + पैक से $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs तत्व',
      one: '$motifs तत्व',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales कहानियों से',
      one: '$tales कहानी से',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'स्टोर का इंतज़ार…';

  @override
  String offerDownloading(int percent) {
    return 'कहानियाँ डाउनलोड हो रही हैं… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कहानियाँ',
      one: '$n कहानी',
    );
    return '$name खरीदें: $_temp0, $price में';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कहानियाँ',
      one: '$n कहानी',
    );
    return '$name डाउनलोड करें: $_temp0 मुफ़्त ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कहानियाँ',
      one: '$n कहानी',
    );
    return '$name डाउनलोड करें: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name डाउनलोड करें';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कहानियाँ',
      one: '$n कहानी',
    );
    return 'यहाँ की $_temp0 $region पैक के लिए तैयार कर रहे हैं।';
  }

  @override
  String talesFreeCount(int n) {
    return '$n मुफ़्त';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range भागों में $n',
      one: '$region $range भाग में $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कहानियाँ',
      one: '$n कहानी',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कहानियाँ',
      one: '$n कहानी',
    );
    return '$_temp0 मुफ़्त';
  }

  @override
  String talesYouHave(int n) {
    return 'आपके पास $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और आ रही हैं',
      one: '$n और आ रही है',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'कहानी में कौन-कौन होगा?';

  @override
  String get castCaption =>
      'दूसरा पात्र पाने के लिए कार्ड को छुएँ। कार्ड हटाने के लिए क्रॉस दबाएँ। संगीत और आवाज़ें हमेशा देश के पैक से तैयार मिलती हैं, बस पात्र की तस्वीर कभी-कभी थोड़ी देर बाद बनती है।';

  @override
  String get castAdd => 'पात्र जोड़ें';

  @override
  String get castCount => 'पात्र: ';

  @override
  String get castShuffleAll => 'सबको फेंटें';

  @override
  String get next => 'आगे बढ़ें →';

  @override
  String get shuffle => 'फेंटें';

  @override
  String get motifTaskTitle => 'कौन-सा काम?';

  @override
  String get motifProblemTitle => 'कौन-सी समस्या?';

  @override
  String get motifEndingTitle => 'कैसा अंत?';

  @override
  String get motifTaskCaption => 'नायक का काम चुनने के लिए कार्ड को छुएँ।';

  @override
  String get motifProblemCaption =>
      'कोई बाधा या खलनायक चुनने के लिए कार्ड को छुएँ।';

  @override
  String get motifEndingCaption => 'सुखद अंत चुनने के लिए कार्ड को छुएँ।';

  @override
  String get outlineTitle => 'रूपरेखा';

  @override
  String get outlineSummary => 'संक्षेप में कहानी';

  @override
  String get outlineCharacters => 'पात्र';

  @override
  String get outlineTask => 'काम';

  @override
  String get outlineProblem => 'समस्या';

  @override
  String get outlineEnding => 'समाप्त';

  @override
  String get outlineAgain => 'फिर से';

  @override
  String get outlineTell => 'मैं सुनाता हूँ →';

  @override
  String get outlineHero => 'नायक';

  @override
  String get beatCastTitle => 'कहानी में कौन है';

  @override
  String get beatTaskTitle => 'नायक ने क्या ठाना';

  @override
  String get beatProblemTitle => 'रास्ते में क्या आड़े आया';

  @override
  String get beatEndingTitle => 'अंत कैसे हुआ';

  @override
  String get beatCastCaption =>
      'पात्रों का परिचय दें: वे कहाँ हैं, कैसे दिखते हैं, उनमें क्या खास है।';

  @override
  String get beatTaskCaption =>
      'बताएँ कि नायक क्या चाहता है और वह क्यों निकल पड़ा।';

  @override
  String get beatProblemCaption =>
      'उसके रास्ते में कुछ खड़ा कर दें। कुछ देर लगने दें कि यह नहीं हो पाएगा।';

  @override
  String get beatEndingCaption =>
      'कहानी को अंत तक पहुँचाएँ। जल्दबाज़ी न करें, बच्चा अंत को सबसे ज़्यादा याद रखता है।';

  @override
  String get narrNoEmbedder => 'संकेत मॉडल इस संस्करण में नहीं है।';

  @override
  String get narrGenericFallback =>
      'इसके लिए पैक में अभी कुछ नहीं है, एक सामान्य संकेत:';

  @override
  String get narrNotComposed => 'यह कहानी अब जुड़ी हुई नहीं है।';

  @override
  String get narrComposeNew => 'नई बनाएँ';

  @override
  String narrTitle(int i, int n) {
    return 'आप सुना रहे हैं — $n में से $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'कैसे जोड़ें: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'अभी क्या हो रहा है? (वैकल्पिक, बोलकर लिखवा सकते हैं)';

  @override
  String get narrHintNote =>
      'संकेत, इसे ज़ोर से न बोलें, बस यहाँ से आगे बढ़ें।';

  @override
  String get narrHintGeneric => 'सामान्य';

  @override
  String get narrHintMotif => 'तत्व के लिए';

  @override
  String get narrSoundsNote => 'आवाज़ें, कहानी में जब जमें तब बजाएँ।';

  @override
  String get narrMoodTense => 'तनाव';

  @override
  String get narrMoodCalm => 'शांति';

  @override
  String get narrSearching => 'खोज रहा हूँ…';

  @override
  String get narrHint => 'संकेत दीजिए';

  @override
  String get narrAnother => 'एक और';

  @override
  String get back => 'पीछे';

  @override
  String get narrEnd => 'समाप्त';

  @override
  String get narrNext => 'आगे →';

  @override
  String get narrGoodNight => 'शुभ रात्रि।';

  @override
  String get narrGoodNightBody =>
      'अंतिम चित्र बनाना और लाइब्रेरी में सहेजना हम अभी नहीं कर सकते। यह कहानी कहीं नहीं जाती, आपके बीच ही रहती है।';

  @override
  String get close => 'बंद करें';

  @override
  String get settingsRate => 'ऐप को रेटिंग दें';

  @override
  String get artExact => 'चित्र · इस तत्व के लिए';

  @override
  String get artSimilar => 'चित्र · मिलता-जुलता दृश्य';

  @override
  String get artCard => 'तत्व कार्ड · इस चरण के लिए अभी दृश्य नहीं है';

  @override
  String get packDownloadFailed => 'कहानियाँ डाउनलोड नहीं हो सकीं।';

  @override
  String get packPartUnavailable => 'यह भाग अभी खरीदा नहीं जा सकता।';

  @override
  String get packPurchasePending =>
      'खरीदारी मंज़ूरी का इंतज़ार कर रही है। मंज़ूर होते ही भाग डाउनलोड होगा।';

  @override
  String get packPurchaseFailed => 'खरीदारी पूरी नहीं हुई।';

  @override
  String get packScenesFailed => 'चित्र डाउनलोड नहीं हो सके।';

  @override
  String get packNoDownloads => 'यहाँ डाउनलोड उपलब्ध नहीं है।';

  @override
  String get packOffline => 'इंटरनेट नहीं है, सिग्नल आने पर फिर कोशिश करें।';

  @override
  String get restoreNone => 'इस खाते में कोई खरीदारी नहीं है।';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n भाग वापस मिले। आप उन्हें ग्रह से डाउनलोड कर सकते हैं।',
      one: '$n भाग वापस मिला। आप उसे ग्रह से डाउनलोड कर सकते हैं।',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'खरीदारियाँ वापस नहीं मिल सकीं, सिग्नल आने पर फिर कोशिश करें।';

  @override
  String get storageTitle => 'डाउनलोड की हुई कहानियाँ';

  @override
  String get storageEmpty => 'अभी कुछ नहीं, और कहानियाँ ग्रह से डाउनलोड होंगी।';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n पैक',
      one: '$n पैक',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso के दृश्य';
  }

  @override
  String get storageFree => 'मुफ़्त';

  @override
  String get storageBought => 'खरीदा हुआ';

  @override
  String get storageDelete => 'हटाएँ';

  @override
  String storageScenesSubtitle(String size) {
    return 'सुनाने के हर चरण के लिए एक चित्र · $size · मुफ़्त';
  }

  @override
  String get storageDownload => 'डाउनलोड करें';

  @override
  String get storageNothingFreed =>
      'पिछले 30 दिनों में सब कुछ इस्तेमाल हुआ है।';

  @override
  String storageFreed(String size) {
    return '$size खाली हुआ।';
  }

  @override
  String get storageFreeUp => 'जगह खाली करें (30 दिन से अनुपयोगी)';

  @override
  String get storageRestoring => 'खरीदारियाँ वापस लाई जा रही हैं…';

  @override
  String get storageRestore => 'खरीदारियाँ वापस लाएँ';

  @override
  String get decimalSeparator => '.';
}
