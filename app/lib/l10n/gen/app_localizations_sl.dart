// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planeta ni bilo mogoče naložiti.';

  @override
  String get globeLoading => 'Pripravljam planet…';

  @override
  String get globeTitle => 'Od kod naj bo pravljica?';

  @override
  String get globeDownloadedTooltip => 'Prenesene pravljice';

  @override
  String get globeHintFar =>
      'Zavrti planet ali tapni državo. Zelene države že imajo pravljice iz naše zbirke, sive še ne.';

  @override
  String get globeHintNear =>
      'Tapni državo ali zgradbo. Zelene države že imajo pravljice iz naše zbirke, sive še ne.';

  @override
  String get globeWhole => 'Celoten planet';

  @override
  String get globeZoomIn => 'Povečaj';

  @override
  String get globeZoomOut => 'Pomanjšaj';

  @override
  String globeZoomInto(String region) {
    return 'Približaj: $region →';
  }

  @override
  String get globeTellHere => 'Povej pravljico od tod';

  @override
  String globeTellFrom(String from) {
    return 'Povej pravljico: $from →';
  }

  @override
  String get globeOpenSea => 'Odprto morje';

  @override
  String globeRegionCount(int n) {
    return '$n držav skupaj. Približaj in izberi eno.';
  }

  @override
  String get globeTurnToCountry => 'Obrni planet proti kateri državi.';

  @override
  String get globeNothingHere => 'Od tod še nimamo nobene pravljice.';

  @override
  String get globeSpin => 'Zavrti';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motivov iz paketa',
      few: '$n motivi iz paketa',
      two: '$n motiva iz paketa',
      one: '$n motiv iz paketa',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n iz paketa';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motivov',
      few: '$motifs motivi',
      two: '$motifs motiva',
      one: '$motifs motiv',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'iz $tales pravljic',
      few: 'iz $tales pravljic',
      two: 'iz $tales pravljic',
      one: 'iz $tales pravljice',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Čakam na trgovino…';

  @override
  String offerDownloading(int percent) {
    return 'Prenašam pravljice… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pravljic',
      few: '$n pravljice',
      two: '$n pravljici',
      one: '$n pravljica',
    );
    return 'Kupi $name: $_temp0 za $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pravljic',
      few: '$n pravljice',
      two: '$n pravljici',
      one: '$n pravljica',
    );
    return 'Prenesi $name: $_temp0 brezplačno ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pravljic',
      few: '$n pravljice',
      two: '$n pravljici',
      one: '$n pravljica',
    );
    return 'Prenesi $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Prenesi $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pravljic',
      few: '$n pravljice',
      two: '$n pravljici',
      one: '$n pravljico',
    );
    return 'Pripravljamo $_temp0 od tod za paket $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n brezplačno';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n v delih $region $range',
      one: '$n v delu $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pravljic',
      few: '$n pravljice',
      two: '$n pravljici',
      one: '$n pravljica',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pravljic',
      few: '$n pravljice',
      two: '$n pravljici',
      one: '$n pravljica',
    );
    return '$_temp0 brezplačno';
  }

  @override
  String talesYouHave(int n) {
    return 'imaš $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'še $n pripravljamo',
      few: 'še $n pripravljamo',
      two: 'še $n pripravljamo',
      one: 'še $n pripravljamo',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Kdo bo v pravljici?';

  @override
  String get castCaption =>
      'Tapni kartico za drug lik. Kartico odstraniš s križcem. Glasba in zvoki so vedno pripravljeni iz paketa države, samo slika lika se včasih dorisuje nekoliko pozneje.';

  @override
  String get castAdd => 'Dodaj lik';

  @override
  String get castCount => 'Zasedba: ';

  @override
  String get castShuffleAll => 'Premešaj vse';

  @override
  String get next => 'Naprej →';

  @override
  String get shuffle => 'Premešaj';

  @override
  String get motifTaskTitle => 'Katera naloga?';

  @override
  String get motifProblemTitle => 'Kateri problem?';

  @override
  String get motifEndingTitle => 'Kakšen konec?';

  @override
  String get motifTaskCaption => 'Tapni kartico in izberi junakovo nalogo.';

  @override
  String get motifProblemCaption =>
      'Tapni kartico in izberi oviro ali zlobneža.';

  @override
  String get motifEndingCaption => 'Tapni kartico in izberi srečen konec.';

  @override
  String get outlineTitle => 'Zasnova';

  @override
  String get outlineSummary => 'Pravljica na kratko';

  @override
  String get outlineCharacters => 'Liki';

  @override
  String get outlineTask => 'Naloga';

  @override
  String get outlineProblem => 'Problem';

  @override
  String get outlineEnding => 'Konec';

  @override
  String get outlineAgain => 'Znova';

  @override
  String get outlineTell => 'Pripovedujem →';

  @override
  String get outlineHero => 'Junak';

  @override
  String get beatCastTitle => 'Kdo je v zgodbi';

  @override
  String get beatTaskTitle => 'Kaj si je junak zadal';

  @override
  String get beatProblemTitle => 'Kaj mu je stopilo na pot';

  @override
  String get beatEndingTitle => 'Kako se je končalo';

  @override
  String get beatCastCaption =>
      'Predstavi like: kje so, kako izgledajo, kaj je na njih posebnega.';

  @override
  String get beatTaskCaption =>
      'Povej, kaj junak želi in zakaj se je odpravil.';

  @override
  String get beatProblemCaption =>
      'Postavi mu kaj na pot. Naj se nekaj časa zdi, da ne bo šlo.';

  @override
  String get beatEndingCaption =>
      'Pripelji zgodbo do konca. Ne hiti: konec si otrok najbolj zapomni.';

  @override
  String get narrNoEmbedder => 'modela namigov v tej različici ni';

  @override
  String get narrGenericFallback =>
      'V paketu za to še ni ničesar – splošen namig:';

  @override
  String get narrNotComposed => 'Ta pravljica ni več sestavljena.';

  @override
  String get narrComposeNew => 'Sestavi novo';

  @override
  String narrTitle(int i, int n) {
    return 'Pripoveduješ — $i od $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Kako navezati: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Kaj se zdaj dogaja? (neobvezno, lahko narekuješ)';

  @override
  String get narrHintNote =>
      'Namig — ne izgovori ga na glas, samo odbij se od njega.';

  @override
  String get narrHintGeneric => 'splošen';

  @override
  String get narrHintMotif => 'k motivu';

  @override
  String get narrSoundsNote =>
      'Zvoki — predvajaj jih, ko se prilegajo pripovedi.';

  @override
  String get narrMoodTense => 'napetost';

  @override
  String get narrMoodCalm => 'mir';

  @override
  String get narrSearching => 'Iščem…';

  @override
  String get narrHint => 'Daj namig';

  @override
  String get narrAnother => 'Še enega';

  @override
  String get back => 'Nazaj';

  @override
  String get narrEnd => 'Konec';

  @override
  String get narrNext => 'Naprej →';

  @override
  String get narrGoodNight => 'Lahko noč.';

  @override
  String get narrGoodNightBody =>
      'Sklepne slike in shranjevanja v Knjižnico še ne znamo – ta pravljica nikamor ne odide, ostane med vama.';

  @override
  String get close => 'Zapri';

  @override
  String get settingsRate => 'Oceni aplikacijo';

  @override
  String get artExact => 'ilustracija · k temu motivu';

  @override
  String get artSimilar => 'ilustracija · podobna scena';

  @override
  String get artCard => 'kartica motiva · za ta korak še nimamo scene';

  @override
  String get packDownloadFailed => 'Pravljic ni bilo mogoče prenesti.';

  @override
  String get packPartUnavailable => 'Tega dela trenutno ni mogoče kupiti.';

  @override
  String get packPurchasePending =>
      'Nakup čaka na odobritev. Del se bo prenesel, ko bo odobren.';

  @override
  String get packPurchaseFailed => 'Nakup ni uspel.';

  @override
  String get packScenesFailed => 'Slik ni bilo mogoče prenesti.';

  @override
  String get packNoDownloads => 'Prenos tu ni na voljo.';

  @override
  String get packOffline =>
      'Ni internetne povezave – poskusi znova, ko boš imel signal.';

  @override
  String get restoreNone => 'Na tem računu ni nobenih nakupov.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Obnovljenih $n delov. Prenesi jih s planeta.',
      few: 'Obnovljeni $n deli. Prenesi jih s planeta.',
      two: 'Obnovljena $n dela. Prenesi ju s planeta.',
      one: 'Obnovljen $n del. Prenesi ga s planeta.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Nakupov ni bilo mogoče obnoviti – poskusi znova, ko boš imel signal.';

  @override
  String get storageTitle => 'Prenesene pravljice';

  @override
  String get storageEmpty => 'Še nič – več pravljic se prenese s planeta.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paketov',
      few: '$n paketi',
      two: '$n paketa',
      one: '$n paket',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Prizori: $iso';
  }

  @override
  String get storageFree => 'brezplačno';

  @override
  String get storageBought => 'kupljeno';

  @override
  String get storageDelete => 'Izbriši';

  @override
  String storageScenesSubtitle(String size) {
    return 'Slika ob vsakem koraku pripovedi · $size · brezplačno';
  }

  @override
  String get storageDownload => 'Prenesi';

  @override
  String get storageNothingFreed =>
      'Vse je bilo uporabljeno v zadnjih 30 dneh.';

  @override
  String storageFreed(String size) {
    return 'Sproščeno: $size.';
  }

  @override
  String get storageFreeUp => 'Sprosti prostor (neuporabljeno 30 dni)';

  @override
  String get storageRestoring => 'Obnavljam nakupe…';

  @override
  String get storageRestore => 'Obnovi nakupe';

  @override
  String get decimalSeparator => ',';
}
