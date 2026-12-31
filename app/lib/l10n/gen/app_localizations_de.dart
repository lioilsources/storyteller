// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Der Planet ließ sich nicht laden.';

  @override
  String get globeLoading => 'Der Planet wird vorbereitet…';

  @override
  String get globeTitle => 'Märchen von wo?';

  @override
  String get globeDownloadedTooltip => 'Geladene Märchen';

  @override
  String get globeHintFar =>
      'Dreh den Planeten oder tippe auf ein Land. In grünen Ländern gibt es schon Märchen aus unserer Sammlung, in grauen noch nicht.';

  @override
  String get globeHintNear =>
      'Tippe auf ein Land oder ein Wahrzeichen. In grünen Ländern gibt es schon Märchen aus unserer Sammlung, in grauen noch nicht.';

  @override
  String get globeWhole => 'Ganzer Planet';

  @override
  String get globeZoomIn => 'Heranzoomen';

  @override
  String get globeZoomOut => 'Herauszoomen';

  @override
  String globeZoomInto(String region) {
    return 'Zu $region →';
  }

  @override
  String get globeTellHere => 'Ein Märchen von hier erzählen';

  @override
  String globeTellFrom(String from) {
    return 'Ein Märchen $from erzählen →';
  }

  @override
  String get globeOpenSea => 'Offenes Meer';

  @override
  String globeRegionCount(int n) {
    return '$n Länder zusammen. Zoom heran und wähle eins.';
  }

  @override
  String get globeTurnToCountry => 'Dreh den Planeten zu einem Land.';

  @override
  String get globeNothingHere => 'Von hier haben wir noch keine Märchen.';

  @override
  String get globeSpin => 'Drehen';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Motive',
      one: '1 Motiv',
    );
    return '$_temp0 aus dem Paket';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n aus dem Paket';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs Motive',
      one: '1 Motiv',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales Märchen',
      one: '1 Märchen',
    );
    return '$_temp0 aus $_temp1';
  }

  @override
  String get offerWaitingStore => 'Warte auf den Store…';

  @override
  String offerDownloading(int percent) {
    return 'Märchen werden geladen… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Märchen',
      one: '1 Märchen',
    );
    return '$name kaufen: $_temp0 für $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Märchen',
      one: '1 Märchen',
    );
    return '$name laden: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Märchen',
      one: '1 Märchen',
    );
    return '$name laden: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name laden';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Märchen',
      one: '1 Märchen',
    );
    return 'Wir bereiten $_temp0 von hier für das Paket $region vor.';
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
      other: 'Teile',
      one: 'Teil',
    );
    return '$n in $region, $_temp0 $range';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Märchen',
      one: '1 Märchen',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Märchen',
      one: '1 Märchen',
    );
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'du hast $n';
  }

  @override
  String talesMoreComing(int n) {
    return '$n kommen noch';
  }

  @override
  String get castTitle => 'Wer spielt mit?';

  @override
  String get castCaption =>
      'Tippe auf eine Karte für eine andere Figur. Mit dem Kreuz nimmst du eine Karte weg. Musik und Geräusche kommen immer mit dem Paket des Landes – nur das Bild einer Figur braucht manchmal einen Moment.';

  @override
  String get castAdd => 'Figur hinzufügen';

  @override
  String get castCount => 'Figuren: ';

  @override
  String get castShuffleAll => 'Alle mischen';

  @override
  String get next => 'Weiter →';

  @override
  String get shuffle => 'Mischen';

  @override
  String get motifTaskTitle => 'Welche Aufgabe?';

  @override
  String get motifProblemTitle => 'Was geht schief?';

  @override
  String get motifEndingTitle => 'Wie endet es?';

  @override
  String get motifTaskCaption =>
      'Tippe auf eine Karte und wähle die Aufgabe der Heldin oder des Helden.';

  @override
  String get motifProblemCaption =>
      'Tippe auf eine Karte und wähle ein Hindernis oder einen Bösewicht.';

  @override
  String get motifEndingCaption =>
      'Tippe auf eine Karte und wähle ein gutes Ende.';

  @override
  String get outlineTitle => 'Handlung';

  @override
  String get outlineSummary => 'Das Märchen in Kürze';

  @override
  String get outlineCharacters => 'Figuren';

  @override
  String get outlineTask => 'Aufgabe';

  @override
  String get outlineProblem => 'Hindernis';

  @override
  String get outlineEnding => 'Ende';

  @override
  String get outlineAgain => 'Neu anfangen';

  @override
  String get outlineTell => 'Ich erzähle →';

  @override
  String get outlineHero => 'Die Hauptfigur';

  @override
  String get beatCastTitle => 'Wer dabei ist';

  @override
  String get beatTaskTitle => 'Was zu tun war';

  @override
  String get beatProblemTitle => 'Was im Weg stand';

  @override
  String get beatEndingTitle => 'Wie es ausging';

  @override
  String get beatCastCaption =>
      'Stell die Figuren vor. Wo sind sie, wie sehen sie aus, was ist besonders an ihnen?';

  @override
  String get beatTaskCaption =>
      'Erzähl, was die Hauptfigur will und warum sie loszieht.';

  @override
  String get beatProblemCaption =>
      'Leg ein Hindernis in den Weg. Eine Weile soll es so aussehen, als ginge es nicht.';

  @override
  String get beatEndingCaption =>
      'Bring es zu Ende. Ohne Eile – an das Ende erinnert sich ein Kind am meisten.';

  @override
  String get narrNoEmbedder =>
      'das Modell für Tipps ist in diesem Build nicht dabei';

  @override
  String get narrGenericFallback =>
      'Dazu gibt es im Paket noch nichts – ein allgemeiner Tipp:';

  @override
  String get narrNotComposed =>
      'Dieses Märchen ist nicht mehr zusammengestellt.';

  @override
  String get narrComposeNew => 'Ein neues zusammenstellen';

  @override
  String narrTitle(int i, int n) {
    return 'Erzählen — $i von $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Wie es weitergeht: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Was passiert gerade? (optional, du kannst diktieren)';

  @override
  String get narrHintNote => 'Ein Tipp – nicht vorlesen, nur davon abstoßen.';

  @override
  String get narrHintGeneric => 'allgemein';

  @override
  String get narrHintMotif => 'zum Motiv';

  @override
  String get narrSoundsNote =>
      'Geräusche – spiel eins ab, wenn es zur Geschichte passt.';

  @override
  String get narrMoodTense => 'Spannung';

  @override
  String get narrMoodCalm => 'Ruhe';

  @override
  String get narrSearching => 'Ich suche…';

  @override
  String get narrHint => 'Gib mir einen Tipp';

  @override
  String get narrAnother => 'Noch einen';

  @override
  String get back => 'Zurück';

  @override
  String get narrEnd => 'Ende';

  @override
  String get narrNext => 'Weiter →';

  @override
  String get narrGoodNight => 'Gute Nacht.';

  @override
  String get narrGoodNightBody =>
      'Ein Schlussbild oder das Speichern in eine Bibliothek gibt es noch nicht – dieses Märchen geht nirgendwohin, es ist bei euch beiden geblieben.';

  @override
  String get close => 'Schließen';

  @override
  String get settingsRate => 'App bewerten';

  @override
  String get artExact => 'Illustration · zu diesem Motiv';

  @override
  String get artSimilar => 'Illustration · eine ähnliche Szene';

  @override
  String get artCard =>
      'Motivkarte · für diesen Schritt gibt es noch keine Szene';

  @override
  String get packDownloadFailed => 'Die Märchen ließen sich nicht laden.';

  @override
  String get packPartUnavailable =>
      'Dieser Teil kann gerade nicht gekauft werden.';

  @override
  String get packPurchasePending =>
      'Der Kauf wartet auf Freigabe. Der Teil wird geladen, sobald er durch ist.';

  @override
  String get packPurchaseFailed => 'Der Kauf hat nicht geklappt.';

  @override
  String get packScenesFailed => 'Die Bilder ließen sich nicht laden.';

  @override
  String get packNoDownloads => 'Downloads sind hier nicht verfügbar.';

  @override
  String get packOffline =>
      'Wir sind offline – versuch es wieder, wenn es Netz gibt.';

  @override
  String get restoreNone => 'Auf diesem Konto gibt es keine Käufe.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Teile wiederhergestellt. Lade sie auf dem Planeten.',
      one: '1 Teil wiederhergestellt. Lade ihn auf dem Planeten.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Käufe ließen sich nicht wiederherstellen – versuch es wieder, wenn es Netz gibt.';

  @override
  String get storageTitle => 'Geladene Märchen';

  @override
  String get storageEmpty =>
      'Noch nichts – weitere Märchen lädst du auf dem Planeten.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Pakete',
      one: '1 Paket',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Szenen $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'gekauft';

  @override
  String get storageDelete => 'Löschen';

  @override
  String storageScenesSubtitle(String size) {
    return 'Ein Bild für jeden Schritt beim Erzählen · $size · gratis';
  }

  @override
  String get storageDownload => 'Laden';

  @override
  String get storageNothingFreed =>
      'Alles wurde in den letzten 30 Tagen benutzt.';

  @override
  String storageFreed(String size) {
    return '$size freigegeben.';
  }

  @override
  String get storageFreeUp => 'Platz freigeben (30 Tage unbenutzt)';

  @override
  String get storageRestoring => 'Käufe werden wiederhergestellt…';

  @override
  String get storageRestore => 'Käufe wiederherstellen';

  @override
  String get decimalSeparator => ',';
}
