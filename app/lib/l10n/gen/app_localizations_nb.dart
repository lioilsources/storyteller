// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planeten kunne ikke lastes.';

  @override
  String get globeLoading => 'Gjør planeten klar…';

  @override
  String get globeTitle => 'Hvor skal eventyret komme fra?';

  @override
  String get globeDownloadedTooltip => 'Nedlastede eventyr';

  @override
  String get globeHintFar =>
      'Drei planeten, eller trykk på et land. Grønne land har allerede eventyr fra samlingen vår, grå har ikke det ennå.';

  @override
  String get globeHintNear =>
      'Trykk på et land eller en bygning. Grønne land har allerede eventyr fra samlingen vår, grå har ikke det ennå.';

  @override
  String get globeWhole => 'Hele planeten';

  @override
  String get globeZoomIn => 'Zoom inn';

  @override
  String get globeZoomOut => 'Zoom ut';

  @override
  String globeZoomInto(String region) {
    return 'Zoom inn på $region →';
  }

  @override
  String get globeTellHere => 'Fortell et eventyr herfra';

  @override
  String globeTellFrom(String from) {
    return 'Fortell et eventyr fra $from →';
  }

  @override
  String get globeOpenSea => 'Åpent hav';

  @override
  String globeRegionCount(int n) {
    return '$n land samlet. Zoom inn og velg ett.';
  }

  @override
  String get globeTurnToCountry => 'Drei planeten mot et land.';

  @override
  String get globeNothingHere => 'Vi har ingen eventyr herfra ennå.';

  @override
  String get globeSpin => 'Drei';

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
    return 'Laster ned eventyr… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Kjøp $name: $_temp0 for $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Last ned $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Last ned $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Last ned $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n eventyr',
      one: '$n eventyr',
    );
    return 'Vi gjør $_temp0 herfra klart til pakken $region.';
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
      other: '$n flere på vei',
      one: '$n til på vei',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Hvem skal være med i eventyret?';

  @override
  String get castCaption =>
      'Trykk på et kort for å få en annen figur. Fjern kortet med krysset. Musikk og lyder er alltid ferdige fra landets pakke – bare bildet av figuren blir av og til tegnet litt senere.';

  @override
  String get castAdd => 'Legg til figur';

  @override
  String get castCount => 'Rolleliste: ';

  @override
  String get castShuffleAll => 'Bland alle';

  @override
  String get next => 'Fortsett →';

  @override
  String get shuffle => 'Bland';

  @override
  String get motifTaskTitle => 'Hvilken oppgave?';

  @override
  String get motifProblemTitle => 'Hvilket problem?';

  @override
  String get motifEndingTitle => 'Hvilken slutt?';

  @override
  String get motifTaskCaption =>
      'Trykk på et kort for å velge heltens oppgave.';

  @override
  String get motifProblemCaption =>
      'Trykk på et kort for å velge en hindring eller en skurk.';

  @override
  String get motifEndingCaption =>
      'Trykk på et kort for å velge en lykkelig slutt.';

  @override
  String get outlineTitle => 'Disposisjon';

  @override
  String get outlineSummary => 'Eventyret i korte trekk';

  @override
  String get outlineCharacters => 'Figurer';

  @override
  String get outlineTask => 'Oppgave';

  @override
  String get outlineProblem => 'Problem';

  @override
  String get outlineEnding => 'Slutt';

  @override
  String get outlineAgain => 'På nytt';

  @override
  String get outlineTell => 'Jeg forteller →';

  @override
  String get outlineHero => 'Helten';

  @override
  String get beatCastTitle => 'Hvem er med';

  @override
  String get beatTaskTitle => 'Hva helten har satt seg fore';

  @override
  String get beatProblemTitle => 'Hva som kom i veien';

  @override
  String get beatEndingTitle => 'Hvordan det gikk';

  @override
  String get beatCastCaption =>
      'Presenter figurene. Hvor de er, hvordan de ser ut, hva som er spesielt med dem.';

  @override
  String get beatTaskCaption =>
      'Fortell hva helten vil, og hvorfor helten la ut på reisen.';

  @override
  String get beatProblemCaption =>
      'Sett noe i veien for helten. La det en stund se ut som om det ikke kan gå.';

  @override
  String get beatEndingCaption =>
      'Før det til ende. Ikke hast – slutten husker et barn best.';

  @override
  String get narrNoEmbedder => 'hintmodellen er ikke med i denne versjonen';

  @override
  String get narrGenericFallback =>
      'Pakken har ennå ikke noe om dette – et generelt hint:';

  @override
  String get narrNotComposed => 'Dette eventyret er ikke satt sammen lenger.';

  @override
  String get narrComposeNew => 'Sett sammen et nytt';

  @override
  String narrTitle(int i, int n) {
    return 'Du forteller – $i av $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Slik fortsetter du: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Hva skjer akkurat nå? (valgfritt, kan dikteres)';

  @override
  String get narrHintNote =>
      'Hint – ikke si det høyt, bruk det bare som utgangspunkt.';

  @override
  String get narrHintGeneric => 'generelt';

  @override
  String get narrHintMotif => 'til motivet';

  @override
  String get narrSoundsNote =>
      'Lyder – spill dem når de passer til fortellingen.';

  @override
  String get narrMoodTense => 'spenning';

  @override
  String get narrMoodCalm => 'ro';

  @override
  String get narrSearching => 'Søker…';

  @override
  String get narrHint => 'Gi et hint';

  @override
  String get narrAnother => 'Ett til';

  @override
  String get back => 'Tilbake';

  @override
  String get narrEnd => 'Slutt';

  @override
  String get narrNext => 'Videre →';

  @override
  String get narrGoodNight => 'God natt.';

  @override
  String get narrGoodNightBody =>
      'Vi kan ennå ikke lage et avsluttende bilde eller lagre i Biblioteket – eventyret går ingen steder, det blir mellom dere.';

  @override
  String get close => 'Lukk';

  @override
  String get settingsRate => 'Vurder appen';

  @override
  String get artExact => 'illustrasjon · til dette motivet';

  @override
  String get artSimilar => 'illustrasjon · lignende scene';

  @override
  String get artCard => 'motivkort · vi har ennå ingen scene til dette trinnet';

  @override
  String get packDownloadFailed => 'Eventyrene kunne ikke lastes ned.';

  @override
  String get packPartUnavailable => 'Denne delen kan ikke kjøpes akkurat nå.';

  @override
  String get packPurchasePending =>
      'Kjøpet venter på godkjenning. Delen lastes ned når det er gått gjennom.';

  @override
  String get packPurchaseFailed => 'Kjøpet gikk ikke gjennom.';

  @override
  String get packScenesFailed => 'Bildene kunne ikke lastes ned.';

  @override
  String get packNoDownloads => 'Nedlasting er ikke tilgjengelig her.';

  @override
  String get packOffline =>
      'Ingen internettforbindelse – prøv igjen når du har signal.';

  @override
  String get restoreNone => 'Det finnes ingen kjøp på denne kontoen.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n deler gjenopprettet. Du kan laste dem ned fra planeten.',
      one: '$n del gjenopprettet. Du kan laste den ned fra planeten.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Kjøpene kunne ikke gjenopprettes – prøv igjen når du har signal.';

  @override
  String get storageTitle => 'Nedlastede eventyr';

  @override
  String get storageEmpty =>
      'Ingenting ennå – flere eventyr lastes ned fra planeten.';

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
  String get storageBought => 'kjøpt';

  @override
  String get storageDelete => 'Slett';

  @override
  String storageScenesSubtitle(String size) {
    return 'Ett bilde til hvert trinn i fortellingen · $size · gratis';
  }

  @override
  String get storageDownload => 'Last ned';

  @override
  String get storageNothingFreed => 'Alt er brukt de siste 30 dagene.';

  @override
  String storageFreed(String size) {
    return '$size frigjort.';
  }

  @override
  String get storageFreeUp => 'Frigjør plass (ikke brukt på 30 dager)';

  @override
  String get storageRestoring => 'Gjenoppretter kjøp…';

  @override
  String get storageRestore => 'Gjenopprett kjøp';

  @override
  String get decimalSeparator => ',';
}
