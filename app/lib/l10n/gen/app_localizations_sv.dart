// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planeten gick inte att ladda.';

  @override
  String get globeLoading => 'Gör planeten klar…';

  @override
  String get globeTitle => 'Varifrån ska sagan komma?';

  @override
  String get globeDownloadedTooltip => 'Nedladdade sagor';

  @override
  String get globeHintFar =>
      'Snurra på planeten eller tryck på ett land. Gröna länder har redan sagor från vår samling, grå har inte det ännu.';

  @override
  String get globeHintNear =>
      'Tryck på ett land eller en byggnad. Gröna länder har redan sagor från vår samling, grå har inte det ännu.';

  @override
  String get globeWhole => 'Hela planeten';

  @override
  String get globeZoomIn => 'Zooma in';

  @override
  String get globeZoomOut => 'Zooma ut';

  @override
  String globeZoomInto(String region) {
    return 'Zooma in på $region →';
  }

  @override
  String get globeTellHere => 'Berätta en saga härifrån';

  @override
  String globeTellFrom(String from) {
    return 'Berätta en saga från $from →';
  }

  @override
  String get globeOpenSea => 'Öppet hav';

  @override
  String globeRegionCount(int n) {
    return '$n länder tillsammans. Zooma in och välj ett.';
  }

  @override
  String get globeTurnToCountry => 'Vrid planeten mot något land.';

  @override
  String get globeNothingHere => 'Vi har inga sagor härifrån ännu.';

  @override
  String get globeSpin => 'Snurra';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motiv från paketet',
      one: '$n motiv från paketet',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n från paketet';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motiv',
      one: '$motifs motiv',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'från $tales sagor',
      one: 'från $tales saga',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Väntar på butiken…';

  @override
  String offerDownloading(int percent) {
    return 'Laddar ner sagor… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sagor',
      one: '$n saga',
    );
    return 'Köp $name: $_temp0 för $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sagor',
      one: '$n saga',
    );
    return 'Ladda ner $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sagor',
      one: '$n saga',
    );
    return 'Ladda ner $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Ladda ner $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sagor',
      one: '$n saga',
    );
    return 'Vi gör $_temp0 härifrån klara för paketet $region.';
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
      other: '$n i delarna $region $range',
      one: '$n i delen $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sagor',
      one: '$n saga',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sagor',
      one: '$n saga',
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
      other: '$n till på väg',
      one: '$n till på väg',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Vilka ska vara med i sagan?';

  @override
  String get castCaption =>
      'Tryck på ett kort för att få en annan figur. Ta bort kortet med krysset. Musik och ljud är alltid färdiga från landets paket – bara figurens bild ritas ibland en liten stund senare.';

  @override
  String get castAdd => 'Lägg till figur';

  @override
  String get castCount => 'Rollista: ';

  @override
  String get castShuffleAll => 'Blanda alla';

  @override
  String get next => 'Fortsätt →';

  @override
  String get shuffle => 'Blanda';

  @override
  String get motifTaskTitle => 'Vilket uppdrag?';

  @override
  String get motifProblemTitle => 'Vilket problem?';

  @override
  String get motifEndingTitle => 'Vilket slut?';

  @override
  String get motifTaskCaption =>
      'Tryck på ett kort för att välja hjältens uppdrag.';

  @override
  String get motifProblemCaption =>
      'Tryck på ett kort för att välja ett hinder eller en skurk.';

  @override
  String get motifEndingCaption =>
      'Tryck på ett kort för att välja ett lyckligt slut.';

  @override
  String get outlineTitle => 'Disposition';

  @override
  String get outlineSummary => 'Sagan i korthet';

  @override
  String get outlineCharacters => 'Figurer';

  @override
  String get outlineTask => 'Uppdrag';

  @override
  String get outlineProblem => 'Problem';

  @override
  String get outlineEnding => 'Slut';

  @override
  String get outlineAgain => 'Från början';

  @override
  String get outlineTell => 'Jag berättar →';

  @override
  String get outlineHero => 'Hjälten';

  @override
  String get beatCastTitle => 'Vilka som är med';

  @override
  String get beatTaskTitle => 'Vad hjälten har föresatt sig';

  @override
  String get beatProblemTitle => 'Vad som kom i vägen';

  @override
  String get beatEndingTitle => 'Hur det gick';

  @override
  String get beatCastCaption =>
      'Presentera figurerna. Var de är, hur de ser ut, vad som är speciellt med dem.';

  @override
  String get beatTaskCaption =>
      'Berätta vad hjälten vill och varför hjälten gav sig av.';

  @override
  String get beatProblemCaption =>
      'Ställ något i vägen för hjälten. Låt det en stund se ut som om det inte går.';

  @override
  String get beatEndingCaption =>
      'För det till slut. Ingen brådska – slutet minns ett barn bäst.';

  @override
  String get narrNoEmbedder => 'tipsmodellen ingår inte i den här versionen';

  @override
  String get narrGenericFallback =>
      'Paketet har ännu inget om detta – ett allmänt tips:';

  @override
  String get narrNotComposed => 'Den här sagan är inte hopsatt längre.';

  @override
  String get narrComposeNew => 'Sätt ihop en ny';

  @override
  String narrTitle(int i, int n) {
    return 'Du berättar – $i av $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Så fortsätter du: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Vad händer just nu? (valfritt, kan dikteras)';

  @override
  String get narrHintNote =>
      'Tips – säg det inte högt, använd det bara som avstamp.';

  @override
  String get narrHintGeneric => 'allmänt';

  @override
  String get narrHintMotif => 'till motivet';

  @override
  String get narrSoundsNote =>
      'Ljud – spela upp dem när de passar berättelsen.';

  @override
  String get narrMoodTense => 'spänning';

  @override
  String get narrMoodCalm => 'lugn';

  @override
  String get narrSearching => 'Söker…';

  @override
  String get narrHint => 'Ge ett tips';

  @override
  String get narrAnother => 'Ett till';

  @override
  String get back => 'Tillbaka';

  @override
  String get narrEnd => 'Slut';

  @override
  String get narrNext => 'Vidare →';

  @override
  String get narrGoodNight => 'Godnatt.';

  @override
  String get narrGoodNightBody =>
      'Vi kan ännu inte göra en avslutande bild eller spara i Biblioteket – sagan går ingenstans, den stannar mellan er.';

  @override
  String get close => 'Stäng';

  @override
  String get settingsRate => 'Betygsätt appen';

  @override
  String get artExact => 'illustration · till det här motivet';

  @override
  String get artSimilar => 'illustration · liknande scen';

  @override
  String get artCard => 'motivkort · vi har ännu ingen scen för det här steget';

  @override
  String get packDownloadFailed => 'Sagorna gick inte att ladda ner.';

  @override
  String get packPartUnavailable => 'Den här delen går inte att köpa just nu.';

  @override
  String get packPurchasePending =>
      'Köpet väntar på godkännande. Delen laddas ner när det har gått igenom.';

  @override
  String get packPurchaseFailed => 'Köpet gick inte igenom.';

  @override
  String get packScenesFailed => 'Bilderna gick inte att ladda ner.';

  @override
  String get packNoDownloads => 'Nedladdning är inte tillgänglig här.';

  @override
  String get packOffline =>
      'Ingen internetanslutning – försök igen när du har täckning.';

  @override
  String get restoreNone => 'Det finns inga köp på det här kontot.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n delar återställda. Du kan ladda ner dem från planeten.',
      one: '$n del återställd. Du kan ladda ner den från planeten.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Köpen gick inte att återställa – försök igen när du har täckning.';

  @override
  String get storageTitle => 'Nedladdade sagor';

  @override
  String get storageEmpty =>
      'Inget ännu – fler sagor laddas ner från planeten.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paket',
      one: '$n paket',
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
  String get storageBought => 'köpt';

  @override
  String get storageDelete => 'Radera';

  @override
  String storageScenesSubtitle(String size) {
    return 'En bild till varje steg i berättandet · $size · gratis';
  }

  @override
  String get storageDownload => 'Ladda ner';

  @override
  String get storageNothingFreed => 'Allt har använts de senaste 30 dagarna.';

  @override
  String storageFreed(String size) {
    return '$size frigjort.';
  }

  @override
  String get storageFreeUp => 'Frigör utrymme (oanvänt i 30 dagar)';

  @override
  String get storageRestoring => 'Återställer köp…';

  @override
  String get storageRestore => 'Återställ köp';

  @override
  String get decimalSeparator => ',';
}
