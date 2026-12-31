// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'ग्रह लोड होऊ शकला नाही.';

  @override
  String get globeLoading => 'ग्रह तयार करत आहे…';

  @override
  String get globeTitle => 'गोष्ट कुठली असेल?';

  @override
  String get globeDownloadedTooltip => 'डाउनलोड केलेल्या गोष्टी';

  @override
  String get globeHintFar =>
      'ग्रह फिरवा किंवा एखाद्या देशाला स्पर्श करा. हिरव्या देशांच्या गोष्टी आमच्या संग्रहात आहेत, राखाडी देशांच्या अजून नाहीत.';

  @override
  String get globeHintNear =>
      'एखादा देश किंवा इमारतीला स्पर्श करा. हिरव्या देशांच्या गोष्टी आमच्या संग्रहात आहेत, राखाडी देशांच्या अजून नाहीत.';

  @override
  String get globeWhole => 'संपूर्ण ग्रह';

  @override
  String get globeZoomIn => 'जवळ आणा';

  @override
  String get globeZoomOut => 'दूर न्या';

  @override
  String globeZoomInto(String region) {
    return '$region जवळ आणा →';
  }

  @override
  String get globeTellHere => 'इथली गोष्ट सांगा';

  @override
  String globeTellFrom(String from) {
    return '$from ची गोष्ट सांगा →';
  }

  @override
  String get globeOpenSea => 'खुला समुद्र';

  @override
  String globeRegionCount(int n) {
    return '$n देश एकत्र. जवळ आणून एक निवडा.';
  }

  @override
  String get globeTurnToCountry => 'ग्रह एखाद्या देशाकडे फिरवा.';

  @override
  String get globeNothingHere => 'इथली कोणतीही गोष्ट अजून आमच्याकडे नाही.';

  @override
  String get globeSpin => 'फिरवा';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पॅकमधून $n घटक',
      one: 'पॅकमधून $n घटक',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + पॅकमधून $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs घटक',
      one: '$motifs घटक',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales गोष्टींतून',
      one: '$tales गोष्टीतून',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'स्टोअरची वाट पाहत आहे…';

  @override
  String offerDownloading(int percent) {
    return 'गोष्टी डाउनलोड होत आहेत… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गोष्टी',
      one: '$n गोष्ट',
    );
    return '$name खरेदी करा: $_temp0, $price मध्ये';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गोष्टी',
      one: '$n गोष्ट',
    );
    return '$name डाउनलोड करा: $_temp0 मोफत ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गोष्टी',
      one: '$n गोष्ट',
    );
    return '$name डाउनलोड करा: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name डाउनलोड करा';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गोष्टी',
      one: '$n गोष्ट',
    );
    return 'इथल्या $_temp0 $region पॅकसाठी तयार करत आहोत.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n मोफत';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range भागांत $n',
      one: '$region $range भागात $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गोष्टी',
      one: '$n गोष्ट',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गोष्टी',
      one: '$n गोष्ट',
    );
    return '$_temp0 मोफत';
  }

  @override
  String talesYouHave(int n) {
    return 'तुमच्याकडे $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'आणखी $n येत आहेत',
      one: 'आणखी $n येत आहे',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'गोष्टीत कोण कोण असेल?';

  @override
  String get castCaption =>
      'दुसरे पात्र मिळवण्यासाठी कार्डला स्पर्श करा. कार्ड काढण्यासाठी क्रॉस दाबा. संगीत आणि आवाज नेहमी देशाच्या पॅकमधून तयार असतात, फक्त पात्राचे चित्र कधीकधी थोड्या वेळाने काढले जाते.';

  @override
  String get castAdd => 'पात्र जोडा';

  @override
  String get castCount => 'पात्रे: ';

  @override
  String get castShuffleAll => 'सगळे पिसा';

  @override
  String get next => 'पुढे चला →';

  @override
  String get shuffle => 'पिसा';

  @override
  String get motifTaskTitle => 'कोणती कामगिरी?';

  @override
  String get motifProblemTitle => 'कोणती समस्या?';

  @override
  String get motifEndingTitle => 'कसा शेवट?';

  @override
  String get motifTaskCaption =>
      'नायकाची कामगिरी निवडण्यासाठी कार्डला स्पर्श करा.';

  @override
  String get motifProblemCaption =>
      'अडथळा किंवा खलनायक निवडण्यासाठी कार्डला स्पर्श करा.';

  @override
  String get motifEndingCaption =>
      'आनंदी शेवट निवडण्यासाठी कार्डला स्पर्श करा.';

  @override
  String get outlineTitle => 'रूपरेषा';

  @override
  String get outlineSummary => 'गोष्ट थोडक्यात';

  @override
  String get outlineCharacters => 'पात्रे';

  @override
  String get outlineTask => 'कामगिरी';

  @override
  String get outlineProblem => 'समस्या';

  @override
  String get outlineEnding => 'समाप्त';

  @override
  String get outlineAgain => 'पुन्हा';

  @override
  String get outlineTell => 'मी सांगतो →';

  @override
  String get outlineHero => 'नायक';

  @override
  String get beatCastTitle => 'गोष्टीत कोण आहे';

  @override
  String get beatTaskTitle => 'नायकाने काय ठरवले';

  @override
  String get beatProblemTitle => 'वाटेत काय आडवे आले';

  @override
  String get beatEndingTitle => 'शेवटी काय झाले';

  @override
  String get beatCastCaption =>
      'पात्रांची ओळख करून द्या: ते कुठे आहेत, कसे दिसतात, त्यांच्यात काय खास आहे.';

  @override
  String get beatTaskCaption =>
      'नायकाला काय हवे आहे आणि तो का निघाला ते सांगा.';

  @override
  String get beatProblemCaption =>
      'त्याच्या वाटेत काहीतरी ठेवा. थोडा वेळ असे वाटू द्या की हे जमणार नाही.';

  @override
  String get beatEndingCaption =>
      'गोष्ट शेवटपर्यंत न्या. घाई करू नका, मूल शेवट सर्वात जास्त लक्षात ठेवते.';

  @override
  String get narrNoEmbedder => 'सूचना मॉडेल या आवृत्तीत नाही';

  @override
  String get narrGenericFallback =>
      'यासाठी पॅकमध्ये अजून काही नाही, एक सामान्य सूचना:';

  @override
  String get narrNotComposed => 'ही गोष्ट आता जुळवलेली नाही.';

  @override
  String get narrComposeNew => 'नवी जुळवा';

  @override
  String narrTitle(int i, int n) {
    return 'तुम्ही सांगत आहात — $n पैकी $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'कसे जोडावे: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'आत्ता काय चालले आहे? (ऐच्छिक, बोलून लिहिता येते)';

  @override
  String get narrHintNote =>
      'सूचना, ती मोठ्याने वाचू नका, फक्त तिथून सुरुवात करा.';

  @override
  String get narrHintGeneric => 'सामान्य';

  @override
  String get narrHintMotif => 'घटकासाठी';

  @override
  String get narrSoundsNote => 'आवाज, गोष्टीला शोभतील तेव्हा वाजवा.';

  @override
  String get narrMoodTense => 'तणाव';

  @override
  String get narrMoodCalm => 'शांतता';

  @override
  String get narrSearching => 'शोधत आहे…';

  @override
  String get narrHint => 'सूचना द्या';

  @override
  String get narrAnother => 'आणखी एक';

  @override
  String get back => 'मागे';

  @override
  String get narrEnd => 'समाप्त';

  @override
  String get narrNext => 'पुढे →';

  @override
  String get narrGoodNight => 'शुभ रात्री.';

  @override
  String get narrGoodNightBody =>
      'शेवटचे चित्र आणि लायब्ररीत साठवणे आम्हाला अजून जमत नाही. ही गोष्ट कुठेही जात नाही, तुमच्यातच राहते.';

  @override
  String get close => 'बंद करा';

  @override
  String get settingsRate => 'ॲपला रेटिंग द्या';

  @override
  String get artExact => 'चित्र · या घटकासाठी';

  @override
  String get artSimilar => 'चित्र · तसाच प्रसंग';

  @override
  String get artCard => 'घटक कार्ड · या टप्प्यासाठी अजून प्रसंग नाही';

  @override
  String get packDownloadFailed => 'गोष्टी डाउनलोड होऊ शकल्या नाहीत.';

  @override
  String get packPartUnavailable => 'हा भाग आत्ता खरेदी करता येत नाही.';

  @override
  String get packPurchasePending =>
      'खरेदी मंजुरीची वाट पाहत आहे. मंजूर होताच भाग डाउनलोड होईल.';

  @override
  String get packPurchaseFailed => 'खरेदी झाली नाही.';

  @override
  String get packScenesFailed => 'चित्रे डाउनलोड होऊ शकली नाहीत.';

  @override
  String get packNoDownloads => 'इथे डाउनलोड उपलब्ध नाही.';

  @override
  String get packOffline => 'इंटरनेट नाही, सिग्नल आल्यावर पुन्हा प्रयत्न करा.';

  @override
  String get restoreNone => 'या खात्यावर कोणतीही खरेदी नाही.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n भाग परत मिळाले. तुम्ही ते ग्रहावरून डाउनलोड करू शकता.',
      one: '$n भाग परत मिळाला. तुम्ही तो ग्रहावरून डाउनलोड करू शकता.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'खरेदी परत मिळवता आली नाही, सिग्नल आल्यावर पुन्हा प्रयत्न करा.';

  @override
  String get storageTitle => 'डाउनलोड केलेल्या गोष्टी';

  @override
  String get storageEmpty =>
      'अजून काही नाही, आणखी गोष्टी ग्रहावरून डाउनलोड होतील.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n पॅक',
      one: '$n पॅक',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso प्रसंग';
  }

  @override
  String get storageFree => 'मोफत';

  @override
  String get storageBought => 'खरेदी केलेले';

  @override
  String get storageDelete => 'हटवा';

  @override
  String storageScenesSubtitle(String size) {
    return 'सांगण्याच्या प्रत्येक टप्प्यासाठी एक चित्र · $size · मोफत';
  }

  @override
  String get storageDownload => 'डाउनलोड करा';

  @override
  String get storageNothingFreed => 'गेल्या 30 दिवसांत सर्व काही वापरले गेले.';

  @override
  String storageFreed(String size) {
    return '$size मोकळे झाले.';
  }

  @override
  String get storageFreeUp => 'जागा मोकळी करा (30 दिवस न वापरलेले)';

  @override
  String get storageRestoring => 'खरेदी परत मिळवत आहे…';

  @override
  String get storageRestore => 'खरेदी परत मिळवा';

  @override
  String get decimalSeparator => '.';
}
