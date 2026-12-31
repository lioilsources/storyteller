// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Impossibile caricare il pianeta.';

  @override
  String get globeLoading => 'Preparo il pianeta…';

  @override
  String get globeTitle => 'Da dove sarà la fiaba?';

  @override
  String get globeDownloadedTooltip => 'Fiabe scaricate';

  @override
  String get globeHintFar =>
      'Fai girare il pianeta o tocca un paese. I paesi verdi hanno già fiabe della nostra raccolta, quelli grigi ancora no.';

  @override
  String get globeHintNear =>
      'Tocca un paese o un edificio. I paesi verdi hanno già fiabe della nostra raccolta, quelli grigi ancora no.';

  @override
  String get globeWhole => 'Pianeta intero';

  @override
  String get globeZoomIn => 'Avvicina';

  @override
  String get globeZoomOut => 'Allontana';

  @override
  String globeZoomInto(String region) {
    return 'Avvicina $region →';
  }

  @override
  String get globeTellHere => 'Racconta una fiaba di qui';

  @override
  String globeTellFrom(String from) {
    return 'Racconta una fiaba da $from →';
  }

  @override
  String get globeOpenSea => 'Mare aperto';

  @override
  String globeRegionCount(int n) {
    return '$n paesi insieme. Avvicinati e sceglierne uno.';
  }

  @override
  String get globeTurnToCountry => 'Gira il pianeta verso un paese.';

  @override
  String get globeNothingHere => 'Da qui non abbiamo ancora nessuna fiaba.';

  @override
  String get globeSpin => 'Gira';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motivi dal pacchetto',
      one: '$n motivo dal pacchetto',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n dal pacchetto';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motivi',
      one: '$motifs motivo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'da $tales fiabe',
      one: 'da $tales fiaba',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'In attesa dello store…';

  @override
  String offerDownloading(int percent) {
    return 'Scaricamento delle fiabe… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fiabe',
      one: '$n fiaba',
    );
    return 'Acquista $name: $_temp0 a $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fiabe',
      one: '$n fiaba',
    );
    return 'Scarica $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fiabe',
      one: '$n fiaba',
    );
    return 'Scarica $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Scarica $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fiabe',
      one: '$n fiaba',
    );
    return 'Stiamo preparando $_temp0 di qui per il pacchetto $region.';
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
      other: '$n nelle parti $region $range',
      one: '$n nella parte $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fiabe',
      one: '$n fiaba',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fiabe',
      one: '$n fiaba',
    );
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'ne hai $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ne arrivano ancora $n',
      one: 'ne arriva ancora $n',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Chi ci sarà nella fiaba?';

  @override
  String get castCaption =>
      'Tocca una carta per avere un altro personaggio. Elimina la carta con la croce. Musica e suoni sono sempre pronti dal pacchetto del paese; solo l’immagine del personaggio a volte viene disegnata un attimo dopo.';

  @override
  String get castAdd => 'Aggiungi personaggio';

  @override
  String get castCount => 'Cast: ';

  @override
  String get castShuffleAll => 'Mescola tutto';

  @override
  String get next => 'Continua →';

  @override
  String get shuffle => 'Mescola';

  @override
  String get motifTaskTitle => 'Quale compito?';

  @override
  String get motifProblemTitle => 'Quale problema?';

  @override
  String get motifEndingTitle => 'Quale finale?';

  @override
  String get motifTaskCaption =>
      'Tocca una carta per scegliere il compito dell’eroe.';

  @override
  String get motifProblemCaption =>
      'Tocca una carta per scegliere un ostacolo o un cattivo.';

  @override
  String get motifEndingCaption =>
      'Tocca una carta per scegliere un lieto fine.';

  @override
  String get outlineTitle => 'Traccia';

  @override
  String get outlineSummary => 'La fiaba in breve';

  @override
  String get outlineCharacters => 'Personaggi';

  @override
  String get outlineTask => 'Compito';

  @override
  String get outlineProblem => 'Problema';

  @override
  String get outlineEnding => 'Fine';

  @override
  String get outlineAgain => 'Ricomincia';

  @override
  String get outlineTell => 'Racconto →';

  @override
  String get outlineHero => 'L’eroe';

  @override
  String get beatCastTitle => 'Chi c’è';

  @override
  String get beatTaskTitle => 'Cosa si è proposto l’eroe';

  @override
  String get beatProblemTitle => 'Cosa gli si è parato davanti';

  @override
  String get beatEndingTitle => 'Com’è andata a finire';

  @override
  String get beatCastCaption =>
      'Presenta i personaggi: dove sono, che aspetto hanno, cosa hanno di particolare.';

  @override
  String get beatTaskCaption =>
      'Di’ cosa vuole l’eroe e perché si è messo in cammino.';

  @override
  String get beatProblemCaption =>
      'Mettigli qualcosa sulla strada. Per un po’ deve sembrare che non ce la farà.';

  @override
  String get beatEndingCaption =>
      'Portala fino in fondo. Senza fretta: il finale è ciò che un bambino ricorda di più.';

  @override
  String get narrNoEmbedder =>
      'il modello dei suggerimenti non è incluso in questa versione';

  @override
  String get narrGenericFallback =>
      'Dal pacchetto per ora non c’è nulla su questo; un suggerimento generale:';

  @override
  String get narrNotComposed => 'Questa fiaba non è più composta.';

  @override
  String get narrComposeNew => 'Componine una nuova';

  @override
  String narrTitle(int i, int n) {
    return 'Racconti — $i di $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Come collegare: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Cosa sta succedendo ora? (facoltativo, puoi dettare)';

  @override
  String get narrHintNote =>
      'Suggerimento: non dirlo ad alta voce, usalo solo come spunto.';

  @override
  String get narrHintGeneric => 'generale';

  @override
  String get narrHintMotif => 'per il motivo';

  @override
  String get narrSoundsNote =>
      'Suoni: riproducili quando si adattano al racconto.';

  @override
  String get narrMoodTense => 'tensione';

  @override
  String get narrMoodCalm => 'calma';

  @override
  String get narrSearching => 'Cerco…';

  @override
  String get narrHint => 'Dammi un suggerimento';

  @override
  String get narrAnother => 'Ancora uno';

  @override
  String get back => 'Indietro';

  @override
  String get narrEnd => 'Fine';

  @override
  String get narrNext => 'Avanti →';

  @override
  String get narrGoodNight => 'Buonanotte.';

  @override
  String get narrGoodNightBody =>
      'Non sappiamo ancora fare un’immagine finale né salvare nella Biblioteca: questa fiaba non va da nessuna parte, resta tra voi.';

  @override
  String get close => 'Chiudi';

  @override
  String get settingsRate => 'Valuta l’app';

  @override
  String get artExact => 'illustrazione · per questo motivo';

  @override
  String get artSimilar => 'illustrazione · scena simile';

  @override
  String get artCard =>
      'carta del motivo · per questo passaggio non abbiamo ancora una scena';

  @override
  String get packDownloadFailed => 'Impossibile scaricare le fiabe.';

  @override
  String get packPartUnavailable =>
      'Questa parte al momento non si può acquistare.';

  @override
  String get packPurchasePending =>
      'L’acquisto attende l’approvazione. La parte verrà scaricata appena approvato.';

  @override
  String get packPurchaseFailed => 'L’acquisto non è andato a buon fine.';

  @override
  String get packScenesFailed => 'Impossibile scaricare le immagini.';

  @override
  String get packNoDownloads => 'Qui il download non è disponibile.';

  @override
  String get packOffline =>
      'Nessuna connessione a internet: riprova quando avrai segnale.';

  @override
  String get restoreNone => 'Su questo account non ci sono acquisti.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parti ripristinate. Puoi scaricarle dal pianeta.',
      one: '$n parte ripristinata. Puoi scaricarla dal pianeta.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Impossibile ripristinare gli acquisti: riprova quando avrai segnale.';

  @override
  String get storageTitle => 'Fiabe scaricate';

  @override
  String get storageEmpty =>
      'Ancora niente: altre fiabe si scaricano dal pianeta.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pacchetti',
      one: '$n pacchetto',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Scene $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'acquistato';

  @override
  String get storageDelete => 'Elimina';

  @override
  String storageScenesSubtitle(String size) {
    return 'Un’immagine per ogni passaggio del racconto · $size · gratis';
  }

  @override
  String get storageDownload => 'Scarica';

  @override
  String get storageNothingFreed =>
      'Tutto è stato usato negli ultimi 30 giorni.';

  @override
  String storageFreed(String size) {
    return 'Liberati $size.';
  }

  @override
  String get storageFreeUp => 'Libera spazio (non usato da 30 giorni)';

  @override
  String get storageRestoring => 'Ripristino degli acquisti…';

  @override
  String get storageRestore => 'Ripristina acquisti';

  @override
  String get decimalSeparator => ',';
}
