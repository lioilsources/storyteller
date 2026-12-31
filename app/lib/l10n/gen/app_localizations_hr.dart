// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planet se nije mogao učitati.';

  @override
  String get globeLoading => 'Pripremam planet…';

  @override
  String get globeTitle => 'Odakle će biti bajka?';

  @override
  String get globeDownloadedTooltip => 'Preuzete bajke';

  @override
  String get globeHintFar =>
      'Zavrti planet ili dodirni zemlju. Zelene zemlje već imaju bajke iz naše zbirke, sive još nemaju.';

  @override
  String get globeHintNear =>
      'Dodirni zemlju ili građevinu. Zelene zemlje već imaju bajke iz naše zbirke, sive još nemaju.';

  @override
  String get globeWhole => 'Cijeli planet';

  @override
  String get globeZoomIn => 'Približi';

  @override
  String get globeZoomOut => 'Udalji';

  @override
  String globeZoomInto(String region) {
    return 'Približi: $region →';
  }

  @override
  String get globeTellHere => 'Ispričaj bajku odavde';

  @override
  String globeTellFrom(String from) {
    return 'Ispričaj bajku: $from →';
  }

  @override
  String get globeOpenSea => 'Otvoreno more';

  @override
  String globeRegionCount(int n) {
    return '$n zemalja zajedno. Približi i odaberi jednu.';
  }

  @override
  String get globeTurnToCountry => 'Okreni planet prema nekoj zemlji.';

  @override
  String get globeNothingHere => 'Odavde još nemamo nijednu bajku.';

  @override
  String get globeSpin => 'Zavrti';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motiva iz paketa',
      few: '$n motiva iz paketa',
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
      other: '$motifs motiva',
      few: '$motifs motiva',
      one: '$motifs motiv',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'iz $tales bajki',
      few: 'iz $tales bajke',
      one: 'iz $tales bajke',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Čekam trgovinu…';

  @override
  String offerDownloading(int percent) {
    return 'Preuzimam bajke… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      few: '$n bajke',
      one: '$n bajka',
    );
    return 'Kupi $name: $_temp0 za $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      few: '$n bajke',
      one: '$n bajka',
    );
    return 'Preuzmi $name: $_temp0 besplatno ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      few: '$n bajke',
      one: '$n bajka',
    );
    return 'Preuzmi $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Preuzmi $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      few: '$n bajke',
      one: '$n bajku',
    );
    return 'Pripremamo $_temp0 odavde za paket $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n besplatno';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n u dijelovima $region $range',
      one: '$n u dijelu $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      few: '$n bajke',
      one: '$n bajka',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      few: '$n bajke',
      one: '$n bajka',
    );
    return '$_temp0 besplatno';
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
      other: 'još $n stiže',
      few: 'još $n stižu',
      one: 'još $n stiže',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Tko će biti u bajci?';

  @override
  String get castCaption =>
      'Dodirni kartu za drugi lik. Kartu ukloni križićem. Glazba i zvukovi uvijek su gotovi iz paketa zemlje; samo se slika lika ponekad dovrši trenutak kasnije.';

  @override
  String get castAdd => 'Dodaj lik';

  @override
  String get castCount => 'Postava: ';

  @override
  String get castShuffleAll => 'Promiješaj sve';

  @override
  String get next => 'Nastavi →';

  @override
  String get shuffle => 'Promiješaj';

  @override
  String get motifTaskTitle => 'Koji zadatak?';

  @override
  String get motifProblemTitle => 'Koji problem?';

  @override
  String get motifEndingTitle => 'Koji kraj?';

  @override
  String get motifTaskCaption => 'Dodirni kartu i odaberi zadatak za junaka.';

  @override
  String get motifProblemCaption =>
      'Dodirni kartu i odaberi prepreku ili zlikovca.';

  @override
  String get motifEndingCaption => 'Dodirni kartu i odaberi sretan kraj.';

  @override
  String get outlineTitle => 'Nacrt';

  @override
  String get outlineSummary => 'Bajka ukratko';

  @override
  String get outlineCharacters => 'Likovi';

  @override
  String get outlineTask => 'Zadatak';

  @override
  String get outlineProblem => 'Problem';

  @override
  String get outlineEnding => 'Kraj';

  @override
  String get outlineAgain => 'Ispočetka';

  @override
  String get outlineTell => 'Pričam →';

  @override
  String get outlineHero => 'Junak';

  @override
  String get beatCastTitle => 'Tko je u priči';

  @override
  String get beatTaskTitle => 'Što je junak naumio';

  @override
  String get beatProblemTitle => 'Što mu je stalo na put';

  @override
  String get beatEndingTitle => 'Kako je završilo';

  @override
  String get beatCastCaption =>
      'Predstavi likove: gdje su, kako izgledaju, što je na njima posebno.';

  @override
  String get beatTaskCaption => 'Reci što junak želi i zašto je krenuo.';

  @override
  String get beatProblemCaption =>
      'Stavi mu nešto na put. Neka se neko vrijeme čini da neće uspjeti.';

  @override
  String get beatEndingCaption =>
      'Dovedi priču do kraja. Ne žuri, dijete najbolje pamti kraj.';

  @override
  String get narrNoEmbedder => 'model za savjete nije dio ove inačice';

  @override
  String get narrGenericFallback =>
      'U paketu za ovo još nema ničega, evo općeg savjeta:';

  @override
  String get narrNotComposed => 'Ta bajka više nije sastavljena.';

  @override
  String get narrComposeNew => 'Sastavi novu';

  @override
  String narrTitle(int i, int n) {
    return 'Pričaš — $i od $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Kako nastaviti: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Što se upravo događa? (neobavezno, možeš diktirati)';

  @override
  String get narrHintNote =>
      'Savjet, ne govori ga naglas, samo se od njega odgurni.';

  @override
  String get narrHintGeneric => 'opći';

  @override
  String get narrHintMotif => 'za motiv';

  @override
  String get narrSoundsNote =>
      'Zvukovi, pusti ih kad se uklapaju u pripovijedanje.';

  @override
  String get narrMoodTense => 'napetost';

  @override
  String get narrMoodCalm => 'mir';

  @override
  String get narrSearching => 'Tražim…';

  @override
  String get narrHint => 'Daj savjet';

  @override
  String get narrAnother => 'Još jedan';

  @override
  String get back => 'Natrag';

  @override
  String get narrEnd => 'Kraj';

  @override
  String get narrNext => 'Dalje →';

  @override
  String get narrGoodNight => 'Laku noć.';

  @override
  String get narrGoodNightBody =>
      'Završnu sliku i spremanje u Knjižnicu još ne znamo napraviti. Ova bajka nikamo ne odlazi, ostaje među vama.';

  @override
  String get close => 'Zatvori';

  @override
  String get settingsRate => 'Ocijeni aplikaciju';

  @override
  String get artExact => 'ilustracija · za ovaj motiv';

  @override
  String get artSimilar => 'ilustracija · slična scena';

  @override
  String get artCard => 'kartica motiva · za ovaj korak još nemamo scenu';

  @override
  String get packDownloadFailed => 'Bajke se nisu mogle preuzeti.';

  @override
  String get packPartUnavailable => 'Taj se dio trenutačno ne može kupiti.';

  @override
  String get packPurchasePending =>
      'Kupnja čeka odobrenje. Dio će se preuzeti čim prođe.';

  @override
  String get packPurchaseFailed => 'Kupnja nije uspjela.';

  @override
  String get packScenesFailed => 'Slike se nisu mogle preuzeti.';

  @override
  String get packNoDownloads => 'Preuzimanje ovdje nije dostupno.';

  @override
  String get packOffline =>
      'Nema internetske veze, pokušaj ponovno kad budeš imao signal.';

  @override
  String get restoreNone => 'Na ovom računu nema kupnji.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vraćeno je $n dijelova. Preuzmi ih s planeta.',
      few: 'Vraćena su $n dijela. Preuzmi ih s planeta.',
      one: 'Vraćen je $n dio. Preuzmi ga s planeta.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Kupnje se nisu mogle vratiti, pokušaj ponovno kad budeš imao signal.';

  @override
  String get storageTitle => 'Preuzete bajke';

  @override
  String get storageEmpty => 'Još ništa, nove bajke preuzimaju se s planeta.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paketa',
      few: '$n paketa',
      one: '$n paket',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Scene: $iso';
  }

  @override
  String get storageFree => 'besplatno';

  @override
  String get storageBought => 'kupljeno';

  @override
  String get storageDelete => 'Izbriši';

  @override
  String storageScenesSubtitle(String size) {
    return 'Slika za svaki korak pripovijedanja · $size · besplatno';
  }

  @override
  String get storageDownload => 'Preuzmi';

  @override
  String get storageNothingFreed => 'Sve je korišteno u posljednjih 30 dana.';

  @override
  String storageFreed(String size) {
    return 'Oslobođeno: $size.';
  }

  @override
  String get storageFreeUp => 'Oslobodi prostor (nekorišteno 30 dana)';

  @override
  String get storageRestoring => 'Vraćam kupnje…';

  @override
  String get storageRestore => 'Vrati kupnje';

  @override
  String get decimalSeparator => ',';
}
