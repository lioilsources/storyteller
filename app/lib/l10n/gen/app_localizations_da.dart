// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planeten kunne ikke indlæses.';

  @override
  String get globeLoading => 'Gør planeten klar…';

  @override
  String get globeTitle => 'Hvor skal eventyret komme fra?';

  @override
  String get globeDownloadedTooltip => 'Hentede eventyr';

  @override
  String get globeHintFar =>
      'Drej planeten, eller tryk på et land. Grønne lande har allerede eventyr fra vores samling, grå har ikke endnu.';

  @override
  String get globeHintNear =>
      'Tryk på et land eller en bygning. Grønne lande har allerede eventyr fra vores samling, grå har ikke endnu.';

  @override
  String get globeWhole => 'Hele planeten';

  @override
  String get globeZoomIn => 'Zoom ind';

  @override
  String get globeZoomOut => 'Zoom ud';

  @override
  String globeZoomInto(String region) {
    return 'Zoom ind på $region →';
  }

  @override
  String get globeTellHere => 'Fortæl et eventyr herfra';

  @override
  String globeTellFrom(String from) {
    return 'Fortæl et eventyr fra $from →';
  }

  @override
  String get globeOpenSea => 'Åbent hav';

  @override
  String globeRegionCount(int n) {
    return '$n lande samlet. Zoom ind og vælg ét.';
  }

  @override
  String get globeTurnToCountry => 'Drej planeten hen på et land.';

  @override
  String get globeNothingHere => 'Vi har endnu ingen eventyr herfra.';

  @override
  String get globeSpin => 'Drej';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motiver fra pakken',
      one: '$n motiv fra pakken',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n fra pakken';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motiver',
      one: '$motifs motiv',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'fra $tales eventyr',
      one: 'fra $tales eventyr',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Venter på butikken…';

  @override
  String offerDownloading(int percent) {
    return 'Henter eventyr… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Køb $name: $_temp0 for $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Hent $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Hent $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Hent $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Vi gør $_temp0 herfra klar til pakken $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n gratis';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n i delene $region $range',
      one: '$n i delen $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'du har $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n flere på vej',
      one: '$n mere på vej',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Hvem skal være med i eventyret?';

  @override
  String get castCaption =>
      'Tryk på et kort for at få en anden figur. Fjern kortet med krydset. Musik og lyde er altid klar fra landets pakke – kun figurens billede bliver nogle gange tegnet lidt senere.';

  @override
  String get castAdd => 'Tilføj en figur';

  @override
  String get castCount => 'Rollebesætning: ';

  @override
  String get castShuffleAll => 'Bland alle';

  @override
  String get next => 'Fortsæt →';

  @override
  String get shuffle => 'Bland';

  @override
  String get motifTaskTitle => 'Hvilken opgave?';

  @override
  String get motifProblemTitle => 'Hvilket problem?';

  @override
  String get motifEndingTitle => 'Hvilken slutning?';

  @override
  String get motifTaskCaption => 'Tryk på et kort for at vælge heltens opgave.';

  @override
  String get motifProblemCaption =>
      'Tryk på et kort for at vælge en forhindring eller en skurk.';

  @override
  String get motifEndingCaption =>
      'Tryk på et kort for at vælge en lykkelig slutning.';

  @override
  String get outlineTitle => 'Disposition';

  @override
  String get outlineSummary => 'Eventyret i kort form';

  @override
  String get outlineCharacters => 'Figurer';

  @override
  String get outlineTask => 'Opgave';

  @override
  String get outlineProblem => 'Problem';

  @override
  String get outlineEnding => 'Slut';

  @override
  String get outlineAgain => 'Forfra';

  @override
  String get outlineTell => 'Jeg fortæller →';

  @override
  String get outlineHero => 'Helten';

  @override
  String get beatCastTitle => 'Hvem er med';

  @override
  String get beatTaskTitle => 'Hvad helten har sat sig for';

  @override
  String get beatProblemTitle => 'Hvad der kom i vejen';

  @override
  String get beatEndingTitle => 'Hvordan det gik';

  @override
  String get beatCastCaption =>
      'Præsenter figurerne. Hvor de er, hvordan de ser ud, hvad der er særligt ved dem.';

  @override
  String get beatTaskCaption =>
      'Fortæl, hvad helten vil, og hvorfor helten tog af sted.';

  @override
  String get beatProblemCaption =>
      'Sæt noget i vejen for helten. Lad det et øjeblik se ud, som om det ikke kan lade sig gøre.';

  @override
  String get beatEndingCaption =>
      'Før det til ende. Skynd dig ikke – slutningen husker et barn bedst.';

  @override
  String get narrNoEmbedder => 'hintmodellen er ikke med i denne version';

  @override
  String get narrGenericFallback =>
      'Pakken har endnu ikke noget til dette – et generelt hint:';

  @override
  String get narrNotComposed => 'Dette eventyr er ikke sat sammen længere.';

  @override
  String get narrComposeNew => 'Sæt et nyt sammen';

  @override
  String narrTitle(int i, int n) {
    return 'Du fortæller – $i af $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Sådan fortsætter du: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Hvad sker der lige nu? (valgfrit, kan dikteres)';

  @override
  String get narrHintNote =>
      'Hint – sig det ikke højt, brug det bare som afsæt.';

  @override
  String get narrHintGeneric => 'generelt';

  @override
  String get narrHintMotif => 'til motivet';

  @override
  String get narrSoundsNote =>
      'Lyde – afspil dem, når de passer til fortællingen.';

  @override
  String get narrMoodTense => 'spænding';

  @override
  String get narrMoodCalm => 'ro';

  @override
  String get narrSearching => 'Søger…';

  @override
  String get narrHint => 'Giv et hint';

  @override
  String get narrAnother => 'Et mere';

  @override
  String get back => 'Tilbage';

  @override
  String get narrEnd => 'Slut';

  @override
  String get narrNext => 'Videre →';

  @override
  String get narrGoodNight => 'Godnat.';

  @override
  String get narrGoodNightBody =>
      'Vi kan endnu ikke lave et afsluttende billede eller gemme i Biblioteket – eventyret går ingen steder, det bliver mellem jer.';

  @override
  String get close => 'Luk';

  @override
  String get settingsRate => 'Bedøm appen';

  @override
  String get artExact => 'illustration · til dette motiv';

  @override
  String get artSimilar => 'illustration · lignende scene';

  @override
  String get artCard => 'motivkort · vi har endnu ingen scene til dette trin';

  @override
  String get packDownloadFailed => 'Eventyrene kunne ikke hentes.';

  @override
  String get packPartUnavailable => 'Den del kan ikke købes lige nu.';

  @override
  String get packPurchasePending =>
      'Købet afventer godkendelse. Delen hentes, når det er gået igennem.';

  @override
  String get packPurchaseFailed => 'Købet gik ikke igennem.';

  @override
  String get packScenesFailed => 'Billederne kunne ikke hentes.';

  @override
  String get packNoDownloads => 'Her kan der ikke hentes noget.';

  @override
  String get packOffline =>
      'Ingen internetforbindelse – prøv igen, når du har signal.';

  @override
  String get restoreNone => 'Der er ingen køb på denne konto.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dele gendannet. Du kan hente dem fra planeten.',
      one: '$n del gendannet. Du kan hente den fra planeten.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Køb kunne ikke gendannes – prøv igen, når du har signal.';

  @override
  String get storageTitle => 'Hentede eventyr';

  @override
  String get storageEmpty => 'Intet endnu – flere eventyr hentes fra planeten.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pakker',
      one: '$n pakke',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Scener: $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'købt';

  @override
  String get storageDelete => 'Slet';

  @override
  String storageScenesSubtitle(String size) {
    return 'Et billede til hvert trin i fortællingen · $size · gratis';
  }

  @override
  String get storageDownload => 'Hent';

  @override
  String get storageNothingFreed =>
      'Alt er blevet brugt inden for de sidste 30 dage.';

  @override
  String storageFreed(String size) {
    return '$size frigjort.';
  }

  @override
  String get storageFreeUp => 'Frigør plads (ikke brugt i 30 dage)';

  @override
  String get storageRestoring => 'Gendanner køb…';

  @override
  String get storageRestore => 'Gendan køb';

  @override
  String get decimalSeparator => ',';
}
