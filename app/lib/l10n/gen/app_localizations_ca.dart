// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'No s’ha pogut carregar el planeta.';

  @override
  String get globeLoading => 'Preparo el planeta…';

  @override
  String get globeTitle => 'D’on serà el conte?';

  @override
  String get globeDownloadedTooltip => 'Contes baixats';

  @override
  String get globeHintFar =>
      'Fes girar el planeta o toca un país. Els països verds ja tenen contes de la nostra col·lecció; els grisos, encara no.';

  @override
  String get globeHintNear =>
      'Toca un país o un edifici. Els països verds ja tenen contes de la nostra col·lecció; els grisos, encara no.';

  @override
  String get globeWhole => 'Planeta sencer';

  @override
  String get globeZoomIn => 'Apropa';

  @override
  String get globeZoomOut => 'Allunya';

  @override
  String globeZoomInto(String region) {
    return 'Apropa $region →';
  }

  @override
  String get globeTellHere => 'Explica un conte d’aquí';

  @override
  String globeTellFrom(String from) {
    return 'Explica un conte de $from →';
  }

  @override
  String get globeOpenSea => 'Mar obert';

  @override
  String globeRegionCount(int n) {
    return '$n països junts. Apropa i tria’n un.';
  }

  @override
  String get globeTurnToCountry => 'Gira el planeta cap a algun país.';

  @override
  String get globeNothingHere => 'D’aquí encara no tenim cap conte.';

  @override
  String get globeSpin => 'Fes-lo girar';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motius del paquet',
      one: '$n motiu del paquet',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n del paquet';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motius',
      one: '$motifs motiu',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'de $tales contes',
      one: 'de $tales conte',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Esperant la botiga…';

  @override
  String offerDownloading(int percent) {
    return 'Baixant contes… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '$n conte',
    );
    return 'Compra $name: $_temp0 per $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '$n conte',
    );
    return 'Baixa $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '$n conte',
    );
    return 'Baixa $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Baixa $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '$n conte',
    );
    return 'Preparem $_temp0 d’aquí per al paquet $region.';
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
      other: '$n a les parts $region $range',
      one: '$n a la part $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '$n conte',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '$n conte',
    );
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'en tens $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'en preparem $n més',
      one: 'en preparem $n més',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Qui sortirà al conte?';

  @override
  String get castCaption =>
      'Toca una carta per canviar de personatge. Esborra la carta amb la creu. La música i els sons sempre venen ja fets del paquet del país; només la imatge del personatge de vegades es dibuixa un moment més tard.';

  @override
  String get castAdd => 'Afegeix un personatge';

  @override
  String get castCount => 'Repartiment: ';

  @override
  String get castShuffleAll => 'Barreja-ho tot';

  @override
  String get next => 'Continua →';

  @override
  String get shuffle => 'Barreja';

  @override
  String get motifTaskTitle => 'Quina missió?';

  @override
  String get motifProblemTitle => 'Quin problema?';

  @override
  String get motifEndingTitle => 'Quin final?';

  @override
  String get motifTaskCaption =>
      'Toca una carta per triar la missió de l’heroi.';

  @override
  String get motifProblemCaption =>
      'Toca una carta per triar un obstacle o un dolent.';

  @override
  String get motifEndingCaption => 'Toca una carta per triar un final feliç.';

  @override
  String get outlineTitle => 'Esquema';

  @override
  String get outlineSummary => 'El conte en breu';

  @override
  String get outlineCharacters => 'Personatges';

  @override
  String get outlineTask => 'Missió';

  @override
  String get outlineProblem => 'Problema';

  @override
  String get outlineEnding => 'Fi';

  @override
  String get outlineAgain => 'Torna a començar';

  @override
  String get outlineTell => 'Ho explico →';

  @override
  String get outlineHero => 'L’heroi';

  @override
  String get beatCastTitle => 'Qui hi surt';

  @override
  String get beatTaskTitle => 'Què es proposa l’heroi';

  @override
  String get beatProblemTitle => 'Què se li posa al davant';

  @override
  String get beatEndingTitle => 'Com acaba';

  @override
  String get beatCastCaption =>
      'Presenta els personatges: on són, com són, què tenen d’especial.';

  @override
  String get beatTaskCaption =>
      'Digues què vol l’heroi i per què s’hi ha posat.';

  @override
  String get beatProblemCaption =>
      'Posa-li alguna cosa al camí. Que durant una estona sembli que no se’n sortirà.';

  @override
  String get beatEndingCaption =>
      'Porta-ho fins al final. No et precipitis: el final és el que més recorda un infant.';

  @override
  String get narrNoEmbedder => 'el model de pistes no és en aquesta versió';

  @override
  String get narrGenericFallback =>
      'Del paquet encara no hi ha res per a això; una pista general:';

  @override
  String get narrNotComposed => 'Aquest conte ja no està muntat.';

  @override
  String get narrComposeNew => 'Munta’n un de nou';

  @override
  String narrTitle(int i, int n) {
    return 'Expliques — $i de $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Com enllaçar: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Què passa ara mateix? (opcional, es pot dictar)';

  @override
  String get narrHintNote =>
      'Pista — no la diguis en veu alta, només parteix-ne.';

  @override
  String get narrHintGeneric => 'general';

  @override
  String get narrHintMotif => 'del motiu';

  @override
  String get narrSoundsNote => 'Sons — posa’ls quan vagin bé amb el relat.';

  @override
  String get narrMoodTense => 'tensió';

  @override
  String get narrMoodCalm => 'calma';

  @override
  String get narrSearching => 'Cercant…';

  @override
  String get narrHint => 'Dona’m una pista';

  @override
  String get narrAnother => 'Una altra';

  @override
  String get back => 'Enrere';

  @override
  String get narrEnd => 'Fi';

  @override
  String get narrNext => 'Endavant →';

  @override
  String get narrGoodNight => 'Bona nit.';

  @override
  String get narrGoodNightBody =>
      'Encara no sabem fer una imatge final ni desar a la Biblioteca: aquest conte no va enlloc, es queda entre vosaltres.';

  @override
  String get close => 'Tanca';

  @override
  String get settingsRate => 'Valora l’app';

  @override
  String get artExact => 'il·lustració · per a aquest motiu';

  @override
  String get artSimilar => 'il·lustració · escena semblant';

  @override
  String get artCard =>
      'carta del motiu · encara no tenim cap escena per a aquest pas';

  @override
  String get packDownloadFailed => 'No s’han pogut baixar els contes.';

  @override
  String get packPartUnavailable =>
      'Ara mateix no es pot comprar aquesta part.';

  @override
  String get packPurchasePending =>
      'La compra espera aprovació. La part es baixarà quan s’aprovi.';

  @override
  String get packPurchaseFailed => 'La compra no s’ha completat.';

  @override
  String get packScenesFailed => 'No s’han pogut baixar les imatges.';

  @override
  String get packNoDownloads => 'Aquí no es pot baixar res.';

  @override
  String get packOffline =>
      'No hi ha connexió a internet; torna-ho a provar quan tinguis senyal.';

  @override
  String get restoreNone => 'Aquest compte no té cap compra.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'S’han restaurat $n parts. Les pots baixar des del planeta.',
      one: 'S’ha restaurat $n part. La pots baixar des del planeta.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'No s’han pogut restaurar les compres; torna-ho a provar quan tinguis senyal.';

  @override
  String get storageTitle => 'Contes baixats';

  @override
  String get storageEmpty =>
      'Encara res: els contes nous es baixen des del planeta.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paquets',
      one: '$n paquet',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Escenes de $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'comprat';

  @override
  String get storageDelete => 'Elimina';

  @override
  String storageScenesSubtitle(String size) {
    return 'Una imatge per a cada pas del relat · $size · gratis';
  }

  @override
  String get storageDownload => 'Baixa';

  @override
  String get storageNothingFreed =>
      'Tot s’ha fet servir en els últims 30 dies.';

  @override
  String storageFreed(String size) {
    return 'S’han alliberat $size.';
  }

  @override
  String get storageFreeUp => 'Allibera espai (sense usar fa 30 dies)';

  @override
  String get storageRestoring => 'Restaurant les compres…';

  @override
  String get storageRestore => 'Restaura les compres';

  @override
  String get decimalSeparator => ',';
}
