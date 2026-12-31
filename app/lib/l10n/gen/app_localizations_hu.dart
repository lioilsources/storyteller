// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'A bolygót nem sikerült betölteni.';

  @override
  String get globeLoading => 'Előkészítem a bolygót…';

  @override
  String get globeTitle => 'Honnan legyen a mese?';

  @override
  String get globeDownloadedTooltip => 'Letöltött mesék';

  @override
  String get globeHintFar =>
      'Forgasd a bolygót, vagy koppints egy országra. A zöld országoknak már van meséjük a gyűjteményünkből, a szürkéknek még nincs.';

  @override
  String get globeHintNear =>
      'Koppints egy országra vagy egy épületre. A zöld országoknak már van meséjük a gyűjteményünkből, a szürkéknek még nincs.';

  @override
  String get globeWhole => 'Az egész bolygó';

  @override
  String get globeZoomIn => 'Nagyítás';

  @override
  String get globeZoomOut => 'Kicsinyítés';

  @override
  String globeZoomInto(String region) {
    return 'Nagyítás: $region →';
  }

  @override
  String get globeTellHere => 'Meséljünk innen';

  @override
  String globeTellFrom(String from) {
    return 'Mesélj: $from →';
  }

  @override
  String get globeOpenSea => 'Nyílt tenger';

  @override
  String globeRegionCount(int n) {
    return '$n ország együtt. Nagyíts rá, és válassz egyet.';
  }

  @override
  String get globeTurnToCountry => 'Fordítsd a bolygót egy ország felé.';

  @override
  String get globeNothingHere => 'Innen még nincs mesénk.';

  @override
  String get globeSpin => 'Forgatás';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motívum a csomagból',
      one: '$n motívum a csomagból',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n a csomagból';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motívum',
      one: '$motifs motívum',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales meséből',
      one: '$tales meséből',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Várakozás az áruházra…';

  @override
  String offerDownloading(int percent) {
    return 'Mesék letöltése… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mese',
      one: '$n mese',
    );
    return '$name megvásárlása: $_temp0, $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mese',
      one: '$n mese',
    );
    return '$name letöltése: $_temp0 ingyen ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mese',
      one: '$n mese',
    );
    return '$name letöltése: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name letöltése';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mesét',
      one: '$n mesét',
    );
    return '$_temp0 készítünk elő innen a(z) $region csomagba.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n ingyen';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n a(z) $region $range részekben',
      one: '$n a(z) $region $range részben',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mese',
      one: '$n mese',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mese',
      one: '$n mese',
    );
    return '$_temp0 ingyen';
  }

  @override
  String talesYouHave(int n) {
    return 'nálad $n van';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'még $n készül',
      one: 'még $n készül',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Kik szerepelnek a mesében?';

  @override
  String get castCaption =>
      'Koppints egy kártyára, hogy másik szereplőt kapj. A kártyát az x-szel törölheted. A zene és a hangok mindig készen jönnek az ország csomagjából, csak a szereplő képe készül el olykor egy pillanattal később.';

  @override
  String get castAdd => 'Szereplő hozzáadása';

  @override
  String get castCount => 'Szereposztás: ';

  @override
  String get castShuffleAll => 'Mind összekeverése';

  @override
  String get next => 'Tovább →';

  @override
  String get shuffle => 'Keverés';

  @override
  String get motifTaskTitle => 'Milyen feladat?';

  @override
  String get motifProblemTitle => 'Milyen probléma?';

  @override
  String get motifEndingTitle => 'Milyen befejezés?';

  @override
  String get motifTaskCaption =>
      'Koppints egy kártyára, és válaszd ki a hős feladatát.';

  @override
  String get motifProblemCaption =>
      'Koppints egy kártyára, és válassz akadályt vagy gonosztevőt.';

  @override
  String get motifEndingCaption =>
      'Koppints egy kártyára, és válassz boldog véget.';

  @override
  String get outlineTitle => 'Vázlat';

  @override
  String get outlineSummary => 'A mese dióhéjban';

  @override
  String get outlineCharacters => 'Szereplők';

  @override
  String get outlineTask => 'Feladat';

  @override
  String get outlineProblem => 'Probléma';

  @override
  String get outlineEnding => 'Vége';

  @override
  String get outlineAgain => 'Elölről';

  @override
  String get outlineTell => 'Mesélek →';

  @override
  String get outlineHero => 'A hős';

  @override
  String get beatCastTitle => 'Kik szerepelnek';

  @override
  String get beatTaskTitle => 'Mit tűzött ki célul a hős';

  @override
  String get beatProblemTitle => 'Mi állt az útjába';

  @override
  String get beatEndingTitle => 'Hogyan végződött';

  @override
  String get beatCastCaption =>
      'Mutasd be a szereplőket: hol vannak, hogyan néznek ki, mi különleges bennük.';

  @override
  String get beatTaskCaption => 'Mondd el, mit akar a hős, és miért indult el.';

  @override
  String get beatProblemCaption =>
      'Állíts valamit az útjába. Egy ideig úgy tűnjön, hogy nem fog sikerülni.';

  @override
  String get beatEndingCaption =>
      'Vidd végig a mesét. Ne siess, a gyerek a végére emlékszik a legjobban.';

  @override
  String get narrNoEmbedder => 'a súgásmodell nincs benne ebben a verzióban';

  @override
  String get narrGenericFallback =>
      'A csomagban ehhez még nincs semmi – egy általános súgás:';

  @override
  String get narrNotComposed => 'Ez a mese már nincs összeállítva.';

  @override
  String get narrComposeNew => 'Új összeállítása';

  @override
  String narrTitle(int i, int n) {
    return 'Mesélsz – $i/$n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Hogyan folytasd: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Mi történik éppen? (nem kötelező, diktálhatod)';

  @override
  String get narrHintNote =>
      'Súgás – ne mondd ki hangosan, csak indulj ki belőle.';

  @override
  String get narrHintGeneric => 'általános';

  @override
  String get narrHintMotif => 'a motívumhoz';

  @override
  String get narrSoundsNote =>
      'Hangok – akkor indítsd el őket, amikor illenek a meséhez.';

  @override
  String get narrMoodTense => 'feszültség';

  @override
  String get narrMoodCalm => 'nyugalom';

  @override
  String get narrSearching => 'Keresés…';

  @override
  String get narrHint => 'Adj súgást';

  @override
  String get narrAnother => 'Még egyet';

  @override
  String get back => 'Vissza';

  @override
  String get narrEnd => 'Vége';

  @override
  String get narrNext => 'Tovább →';

  @override
  String get narrGoodNight => 'Jó éjszakát.';

  @override
  String get narrGoodNightBody =>
      'Záróképet és a Könyvtárba mentést még nem tudunk – ez a mese sehová sem megy, köztetek marad.';

  @override
  String get close => 'Bezárás';

  @override
  String get settingsRate => 'Értékeld az appot';

  @override
  String get artExact => 'illusztráció · ehhez a motívumhoz';

  @override
  String get artSimilar => 'illusztráció · hasonló jelenet';

  @override
  String get artCard => 'motívumkártya · ehhez a lépéshez még nincs jelenetünk';

  @override
  String get packDownloadFailed => 'A meséket nem sikerült letölteni.';

  @override
  String get packPartUnavailable => 'Ezt a részt most nem lehet megvásárolni.';

  @override
  String get packPurchasePending =>
      'A vásárlás jóváhagyásra vár. A rész letöltődik, amint átmegy.';

  @override
  String get packPurchaseFailed => 'A vásárlás nem sikerült.';

  @override
  String get packScenesFailed => 'A képeket nem sikerült letölteni.';

  @override
  String get packNoDownloads => 'Itt nem érhető el a letöltés.';

  @override
  String get packOffline =>
      'Nincs internetkapcsolat – próbáld újra, ha lesz térerő.';

  @override
  String get restoreNone => 'Ezen a fiókon nincs vásárlás.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rész visszaállítva. A bolygóról letöltheted őket.',
      one: '$n rész visszaállítva. A bolygóról letöltheted.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'A vásárlásokat nem sikerült visszaállítani – próbáld újra, ha lesz térerő.';

  @override
  String get storageTitle => 'Letöltött mesék';

  @override
  String get storageEmpty =>
      'Még semmi – további mesék a bolygóról tölthetők le.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n csomag',
      one: '$n csomag',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso jelenetei';
  }

  @override
  String get storageFree => 'ingyenes';

  @override
  String get storageBought => 'megvásárolva';

  @override
  String get storageDelete => 'Törlés';

  @override
  String storageScenesSubtitle(String size) {
    return 'Egy kép a mesélés minden lépéséhez · $size · ingyen';
  }

  @override
  String get storageDownload => 'Letöltés';

  @override
  String get storageNothingFreed => 'Mindent használtak az elmúlt 30 napban.';

  @override
  String storageFreed(String size) {
    return '$size felszabadítva.';
  }

  @override
  String get storageFreeUp => 'Hely felszabadítása (30 napja nem használt)';

  @override
  String get storageRestoring => 'Vásárlások visszaállítása…';

  @override
  String get storageRestore => 'Vásárlások visszaállítása';

  @override
  String get decimalSeparator => ',';
}
