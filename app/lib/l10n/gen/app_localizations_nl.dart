// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'De planeet kon niet worden geladen.';

  @override
  String get globeLoading => 'De planeet wordt klaargemaakt…';

  @override
  String get globeTitle => 'Waar komt het sprookje vandaan?';

  @override
  String get globeDownloadedTooltip => 'Gedownloade sprookjes';

  @override
  String get globeHintFar =>
      'Draai de planeet of tik op een land. Groene landen hebben al sprookjes uit onze verzameling, grijze nog niet.';

  @override
  String get globeHintNear =>
      'Tik op een land of een gebouw. Groene landen hebben al sprookjes uit onze verzameling, grijze nog niet.';

  @override
  String get globeWhole => 'Hele planeet';

  @override
  String get globeZoomIn => 'Inzoomen';

  @override
  String get globeZoomOut => 'Uitzoomen';

  @override
  String globeZoomInto(String region) {
    return 'Inzoomen op $region →';
  }

  @override
  String get globeTellHere => 'Vertel een sprookje van hier';

  @override
  String globeTellFrom(String from) {
    return 'Vertel een sprookje uit $from →';
  }

  @override
  String get globeOpenSea => 'Open zee';

  @override
  String globeRegionCount(int n) {
    return '$n landen samen. Zoom in en kies er één.';
  }

  @override
  String get globeTurnToCountry => 'Draai de planeet naar een land.';

  @override
  String get globeNothingHere => 'Van hier hebben we nog geen sprookjes.';

  @override
  String get globeSpin => 'Draaien';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motieven uit het pakket',
      one: '$n motief uit het pakket',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n uit het pakket';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motieven',
      one: '$motifs motief',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'uit $tales sprookjes',
      one: 'uit $tales sprookje',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Wachten op de winkel…';

  @override
  String offerDownloading(int percent) {
    return 'Sprookjes downloaden… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sprookjes',
      one: '$n sprookje',
    );
    return '$name kopen: $_temp0 voor $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sprookjes',
      one: '$n sprookje',
    );
    return '$name downloaden: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sprookjes',
      one: '$n sprookje',
    );
    return '$name downloaden: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name downloaden';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sprookjes',
      one: '$n sprookje',
    );
    return 'We maken $_temp0 van hier klaar voor het pakket $region.';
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
      other: '$n in delen $region $range',
      one: '$n in deel $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sprookjes',
      one: '$n sprookje',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sprookjes',
      one: '$n sprookje',
    );
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'je hebt er $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'nog $n onderweg',
      one: 'nog $n onderweg',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Wie zitten er in het sprookje?';

  @override
  String get castCaption =>
      'Tik op een kaart voor een ander personage. Verwijder een kaart met het kruisje. Muziek en geluiden zijn altijd klaar uit het landenpakket – alleen het plaatje van het personage wordt soms iets later getekend.';

  @override
  String get castAdd => 'Personage toevoegen';

  @override
  String get castCount => 'Rolbezetting: ';

  @override
  String get castShuffleAll => 'Alles schudden';

  @override
  String get next => 'Verder →';

  @override
  String get shuffle => 'Schudden';

  @override
  String get motifTaskTitle => 'Welke opdracht?';

  @override
  String get motifProblemTitle => 'Welk probleem?';

  @override
  String get motifEndingTitle => 'Welk einde?';

  @override
  String get motifTaskCaption =>
      'Tik op een kaart om de opdracht van de held te kiezen.';

  @override
  String get motifProblemCaption =>
      'Tik op een kaart om een obstakel of een schurk te kiezen.';

  @override
  String get motifEndingCaption =>
      'Tik op een kaart om een gelukkig einde te kiezen.';

  @override
  String get outlineTitle => 'Opzet';

  @override
  String get outlineSummary => 'Het sprookje in het kort';

  @override
  String get outlineCharacters => 'Personages';

  @override
  String get outlineTask => 'Opdracht';

  @override
  String get outlineProblem => 'Probleem';

  @override
  String get outlineEnding => 'Einde';

  @override
  String get outlineAgain => 'Opnieuw';

  @override
  String get outlineTell => 'Ik vertel →';

  @override
  String get outlineHero => 'De held';

  @override
  String get beatCastTitle => 'Wie er in zitten';

  @override
  String get beatTaskTitle => 'Wat de held zich voorgenomen heeft';

  @override
  String get beatProblemTitle => 'Wat er in de weg kwam';

  @override
  String get beatEndingTitle => 'Hoe het afliep';

  @override
  String get beatCastCaption =>
      'Stel de personages voor. Waar ze zijn, hoe ze eruitzien, wat er bijzonder aan hen is.';

  @override
  String get beatTaskCaption =>
      'Vertel wat de held wil en waarom hij is vertrokken.';

  @override
  String get beatProblemCaption =>
      'Zet iets in de weg van de held. Laat het even lijken alsof het niet gaat lukken.';

  @override
  String get beatEndingCaption =>
      'Breng het tot een einde. Geen haast – het einde onthoudt een kind het best.';

  @override
  String get narrNoEmbedder => 'het hintmodel zit niet in deze versie';

  @override
  String get narrGenericFallback =>
      'Uit het pakket is er hier nog niets voor – een algemene hint:';

  @override
  String get narrNotComposed => 'Dit sprookje is niet meer samengesteld.';

  @override
  String get narrComposeNew => 'Stel een nieuw samen';

  @override
  String narrTitle(int i, int n) {
    return 'Jij vertelt – $i van $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Zo ga je verder: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Wat gebeurt er nu? (optioneel, je kunt dicteren)';

  @override
  String get narrHintNote =>
      'Hint – zeg het niet hardop, gebruik het alleen als uitgangspunt.';

  @override
  String get narrHintGeneric => 'algemeen';

  @override
  String get narrHintMotif => 'bij het motief';

  @override
  String get narrSoundsNote =>
      'Geluiden – speel ze af wanneer ze bij het verhaal passen.';

  @override
  String get narrMoodTense => 'spanning';

  @override
  String get narrMoodCalm => 'rust';

  @override
  String get narrSearching => 'Zoeken…';

  @override
  String get narrHint => 'Geef een hint';

  @override
  String get narrAnother => 'Nog een';

  @override
  String get back => 'Terug';

  @override
  String get narrEnd => 'Einde';

  @override
  String get narrNext => 'Verder →';

  @override
  String get narrGoodNight => 'Welterusten.';

  @override
  String get narrGoodNightBody =>
      'Een afsluitend plaatje en opslaan in de Bibliotheek kunnen we nog niet – dit sprookje gaat nergens heen, het blijft tussen jullie.';

  @override
  String get close => 'Sluiten';

  @override
  String get settingsRate => 'Beoordeel de app';

  @override
  String get artExact => 'illustratie · bij dit motief';

  @override
  String get artSimilar => 'illustratie · vergelijkbare scène';

  @override
  String get artCard => 'motiefkaart · voor deze stap hebben we nog geen scène';

  @override
  String get packDownloadFailed =>
      'De sprookjes konden niet worden gedownload.';

  @override
  String get packPartUnavailable => 'Dit deel kan nu niet worden gekocht.';

  @override
  String get packPurchasePending =>
      'De aankoop wacht op goedkeuring. Het deel wordt gedownload zodra die er is.';

  @override
  String get packPurchaseFailed => 'De aankoop is niet gelukt.';

  @override
  String get packScenesFailed =>
      'De afbeeldingen konden niet worden gedownload.';

  @override
  String get packNoDownloads => 'Downloaden is hier niet beschikbaar.';

  @override
  String get packOffline =>
      'Geen internetverbinding – probeer het opnieuw als je bereik hebt.';

  @override
  String get restoreNone => 'Er zijn geen aankopen op dit account.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n delen hersteld. Je kunt ze downloaden vanaf de planeet.',
      one: '$n deel hersteld. Je kunt het downloaden vanaf de planeet.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'De aankopen konden niet worden hersteld – probeer het opnieuw als je bereik hebt.';

  @override
  String get storageTitle => 'Gedownloade sprookjes';

  @override
  String get storageEmpty =>
      'Nog niets – meer sprookjes worden van de planeet gedownload.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pakketten',
      one: '$n pakket',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Scènes $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'gekocht';

  @override
  String get storageDelete => 'Verwijderen';

  @override
  String storageScenesSubtitle(String size) {
    return 'Een plaatje bij elke stap van het vertellen · $size · gratis';
  }

  @override
  String get storageDownload => 'Downloaden';

  @override
  String get storageNothingFreed => 'Alles is de afgelopen 30 dagen gebruikt.';

  @override
  String storageFreed(String size) {
    return '$size vrijgemaakt.';
  }

  @override
  String get storageFreeUp => 'Ruimte vrijmaken (30 dagen ongebruikt)';

  @override
  String get storageRestoring => 'Aankopen herstellen…';

  @override
  String get storageRestore => 'Aankopen herstellen';

  @override
  String get decimalSeparator => ',';
}
