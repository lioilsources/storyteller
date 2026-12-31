// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'No se pudo cargar el planeta.';

  @override
  String get globeLoading => 'Preparando el planeta…';

  @override
  String get globeTitle => '¿Cuento de dónde?';

  @override
  String get globeDownloadedTooltip => 'Cuentos descargados';

  @override
  String get globeHintFar =>
      'Gira el planeta o toca un país. Los países verdes ya tienen cuentos de nuestra colección; los grises, todavía no.';

  @override
  String get globeHintNear =>
      'Toca un país o un monumento. Los países verdes ya tienen cuentos de nuestra colección; los grises, todavía no.';

  @override
  String get globeWhole => 'Todo el planeta';

  @override
  String get globeZoomIn => 'Acercar';

  @override
  String get globeZoomOut => 'Alejar';

  @override
  String globeZoomInto(String region) {
    return 'Acercar a $region →';
  }

  @override
  String get globeTellHere => 'Contar un cuento de aquí';

  @override
  String globeTellFrom(String from) {
    return 'Contar un cuento $from →';
  }

  @override
  String get globeOpenSea => 'Mar abierto';

  @override
  String globeRegionCount(int n) {
    return '$n países juntos. Acerca y elige uno.';
  }

  @override
  String get globeTurnToCountry => 'Gira el planeta hacia un país.';

  @override
  String get globeNothingHere => 'Todavía no tenemos cuentos de aquí.';

  @override
  String get globeSpin => 'Girar';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motivos',
      one: '1 motivo',
    );
    return '$_temp0 del paquete';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n del paquete';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motivos',
      one: '1 motivo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales cuentos',
      one: '1 cuento',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String get offerWaitingStore => 'Esperando a la tienda…';

  @override
  String offerDownloading(int percent) {
    return 'Descargando cuentos… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cuentos',
      one: '1 cuento',
    );
    return 'Comprar $name: $_temp0 por $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cuentos',
      one: '1 cuento',
    );
    return 'Descargar $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cuentos',
      one: '1 cuento',
    );
    return 'Descargar $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Descargar $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cuentos',
      one: '1 cuento',
    );
    return 'Estamos preparando $_temp0 de aquí para el paquete $region.';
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
      other: 'partes',
      one: 'parte',
    );
    return '$n en $region, $_temp0 $range';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cuentos',
      one: '1 cuento',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cuentos',
      one: '1 cuento',
    );
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'tienes $n';
  }

  @override
  String talesMoreComing(int n) {
    return 'vienen $n más';
  }

  @override
  String get castTitle => '¿Quién aparece?';

  @override
  String get castCaption =>
      'Toca una tarjeta para cambiar de personaje. Quita una tarjeta con la cruz. La música y los sonidos siempre vienen listos con el paquete del país; solo la imagen de un personaje a veces tarda un momento.';

  @override
  String get castAdd => 'Añadir un personaje';

  @override
  String get castCount => 'Personajes: ';

  @override
  String get castShuffleAll => 'Mezclar todo';

  @override
  String get next => 'Seguir →';

  @override
  String get shuffle => 'Mezclar';

  @override
  String get motifTaskTitle => '¿Cuál es la misión?';

  @override
  String get motifProblemTitle => '¿Qué sale mal?';

  @override
  String get motifEndingTitle => '¿Cómo termina?';

  @override
  String get motifTaskCaption =>
      'Toca una tarjeta para elegir la misión del personaje principal.';

  @override
  String get motifProblemCaption =>
      'Toca una tarjeta para elegir un obstáculo o un villano.';

  @override
  String get motifEndingCaption =>
      'Toca una tarjeta para elegir un final feliz.';

  @override
  String get outlineTitle => 'Esquema';

  @override
  String get outlineSummary => 'El cuento en breve';

  @override
  String get outlineCharacters => 'Personajes';

  @override
  String get outlineTask => 'Misión';

  @override
  String get outlineProblem => 'Obstáculo';

  @override
  String get outlineEnding => 'Final';

  @override
  String get outlineAgain => 'Empezar de nuevo';

  @override
  String get outlineTell => 'Lo cuento yo →';

  @override
  String get outlineHero => 'El personaje principal';

  @override
  String get beatCastTitle => 'Quién aparece';

  @override
  String get beatTaskTitle => 'Qué había que hacer';

  @override
  String get beatProblemTitle => 'Qué se interpuso';

  @override
  String get beatEndingTitle => 'Cómo terminó';

  @override
  String get beatCastCaption =>
      'Presenta a los personajes. ¿Dónde están, cómo son, qué tienen de especial?';

  @override
  String get beatTaskCaption =>
      'Cuenta qué quiere el personaje principal y por qué se pone en camino.';

  @override
  String get beatProblemCaption =>
      'Pon algo en el camino. Que por un rato parezca que no se puede.';

  @override
  String get beatEndingCaption =>
      'Llévalo hasta el final. Sin prisa: el final es lo que más recuerdan los niños.';

  @override
  String get narrNoEmbedder => 'el modelo de pistas no está en esta versión';

  @override
  String get narrGenericFallback =>
      'Todavía no hay nada del paquete para esto; una pista general:';

  @override
  String get narrNotComposed => 'Este cuento ya no está armado.';

  @override
  String get narrComposeNew => 'Armar uno nuevo';

  @override
  String narrTitle(int i, int n) {
    return 'Contando — $i de $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Cómo seguir: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      '¿Qué está pasando ahora? (opcional, puedes dictarlo)';

  @override
  String get narrHintNote =>
      'Una pista: no la leas en voz alta, solo tómala como impulso.';

  @override
  String get narrHintGeneric => 'general';

  @override
  String get narrHintMotif => 'para el motivo';

  @override
  String get narrSoundsNote =>
      'Sonidos: pon uno cuando encaje con la historia.';

  @override
  String get narrMoodTense => 'tensión';

  @override
  String get narrMoodCalm => 'calma';

  @override
  String get narrSearching => 'Buscando…';

  @override
  String get narrHint => 'Dame una pista';

  @override
  String get narrAnother => 'Otra más';

  @override
  String get back => 'Atrás';

  @override
  String get narrEnd => 'Fin';

  @override
  String get narrNext => 'Siguiente →';

  @override
  String get narrGoodNight => 'Buenas noches.';

  @override
  String get narrGoodNightBody =>
      'Todavía no podemos hacer una imagen final ni guardar en una biblioteca: este cuento no se va a ningún lado, se quedó entre ustedes dos.';

  @override
  String get close => 'Cerrar';

  @override
  String get settingsRate => 'Valorar la app';

  @override
  String get artExact => 'ilustración · para este motivo';

  @override
  String get artSimilar => 'ilustración · una escena parecida';

  @override
  String get artCard =>
      'tarjeta del motivo · todavía no hay escena para este paso';

  @override
  String get packDownloadFailed => 'No se pudieron descargar los cuentos.';

  @override
  String get packPartUnavailable => 'Esta parte no se puede comprar ahora.';

  @override
  String get packPurchasePending =>
      'La compra está esperando aprobación. La parte se descargará cuando se confirme.';

  @override
  String get packPurchaseFailed => 'La compra no se completó.';

  @override
  String get packScenesFailed => 'No se pudieron descargar las imágenes.';

  @override
  String get packNoDownloads => 'Aquí no hay descargas disponibles.';

  @override
  String get packOffline =>
      'Estamos sin conexión. Inténtalo de nuevo cuando haya señal.';

  @override
  String get restoreNone => 'No hay compras en esta cuenta.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Se restauraron $n partes. Descárgalas desde el planeta.',
      one: 'Se restauró 1 parte. Descárgala desde el planeta.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'No se pudieron restaurar las compras. Inténtalo de nuevo cuando haya señal.';

  @override
  String get storageTitle => 'Cuentos descargados';

  @override
  String get storageEmpty =>
      'Nada todavía; descarga más cuentos desde el planeta.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paquetes',
      one: '1 paquete',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Escenas $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'comprado';

  @override
  String get storageDelete => 'Borrar';

  @override
  String storageScenesSubtitle(String size) {
    return 'Una imagen para cada paso del relato · $size · gratis';
  }

  @override
  String get storageDownload => 'Descargar';

  @override
  String get storageNothingFreed => 'Todo se usó en los últimos 30 días.';

  @override
  String storageFreed(String size) {
    return 'Se liberaron $size.';
  }

  @override
  String get storageFreeUp => 'Liberar espacio (sin usar 30 días)';

  @override
  String get storageRestoring => 'Restaurando compras…';

  @override
  String get storageRestore => 'Restaurar compras';

  @override
  String get decimalSeparator => ',';
}
