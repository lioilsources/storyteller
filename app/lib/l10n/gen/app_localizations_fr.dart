// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Impossible de charger la planète.';

  @override
  String get globeLoading => 'On prépare la planète…';

  @override
  String get globeTitle => 'Un conte d’où ?';

  @override
  String get globeDownloadedTooltip => 'Contes téléchargés';

  @override
  String get globeHintFar =>
      'Fais tourner la planète ou touche un pays. Les pays verts ont déjà des contes de notre collection, les gris pas encore.';

  @override
  String get globeHintNear =>
      'Touche un pays ou un monument. Les pays verts ont déjà des contes de notre collection, les gris pas encore.';

  @override
  String get globeWhole => 'Toute la planète';

  @override
  String get globeZoomIn => 'Zoomer';

  @override
  String get globeZoomOut => 'Dézoomer';

  @override
  String globeZoomInto(String region) {
    return 'Zoom : $region →';
  }

  @override
  String get globeTellHere => 'Raconter un conte d’ici';

  @override
  String globeTellFrom(String from) {
    return 'Raconter un conte $from →';
  }

  @override
  String get globeOpenSea => 'Pleine mer';

  @override
  String globeRegionCount(int n) {
    return '$n pays ensemble. Zoome et choisis-en un.';
  }

  @override
  String get globeTurnToCountry => 'Tourne la planète vers un pays.';

  @override
  String get globeNothingHere => 'Nous n’avons pas encore de contes d’ici.';

  @override
  String get globeSpin => 'Tourner';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motifs',
      one: '1 motif',
    );
    return '$_temp0 du pack';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n du pack';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motifs',
      one: '1 motif',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales contes',
      one: '1 conte',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String get offerWaitingStore => 'En attente de la boutique…';

  @override
  String offerDownloading(int percent) {
    return 'Téléchargement des contes… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '1 conte',
    );
    return 'Acheter $name : $_temp0 pour $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '1 conte',
    );
    return 'Télécharger $name : $_temp0 gratuits ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '1 conte',
    );
    return 'Télécharger $name : $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Télécharger $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '1 conte',
    );
    return 'Nous préparons $_temp0 d’ici pour le pack $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n gratuits';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: 'parties',
      one: 'partie',
    );
    return '$n dans $region, $_temp0 $range';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes',
      one: '1 conte',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n contes gratuits',
      one: '1 conte gratuit',
    );
    return '$_temp0';
  }

  @override
  String talesYouHave(int n) {
    return 'tu en as $n';
  }

  @override
  String talesMoreComing(int n) {
    return '$n à venir';
  }

  @override
  String get castTitle => 'Qui joue ?';

  @override
  String get castCaption =>
      'Touche une carte pour un autre personnage. Retire une carte avec la croix. La musique et les sons arrivent toujours avec le pack du pays – seule l’image d’un personnage met parfois un moment à se terminer.';

  @override
  String get castAdd => 'Ajouter un personnage';

  @override
  String get castCount => 'Personnages : ';

  @override
  String get castShuffleAll => 'Tout mélanger';

  @override
  String get next => 'Continuer →';

  @override
  String get shuffle => 'Mélanger';

  @override
  String get motifTaskTitle => 'Quelle mission ?';

  @override
  String get motifProblemTitle => 'Quel obstacle ?';

  @override
  String get motifEndingTitle => 'Comment ça finit ?';

  @override
  String get motifTaskCaption =>
      'Touche une carte pour choisir la mission du personnage principal.';

  @override
  String get motifProblemCaption =>
      'Touche une carte pour choisir un obstacle ou un méchant.';

  @override
  String get motifEndingCaption =>
      'Touche une carte pour choisir une fin heureuse.';

  @override
  String get outlineTitle => 'Trame';

  @override
  String get outlineSummary => 'Le conte en bref';

  @override
  String get outlineCharacters => 'Personnages';

  @override
  String get outlineTask => 'Mission';

  @override
  String get outlineProblem => 'Obstacle';

  @override
  String get outlineEnding => 'Fin';

  @override
  String get outlineAgain => 'Recommencer';

  @override
  String get outlineTell => 'Je raconte →';

  @override
  String get outlineHero => 'Le personnage principal';

  @override
  String get beatCastTitle => 'Qui est là';

  @override
  String get beatTaskTitle => 'Ce qu’il fallait faire';

  @override
  String get beatProblemTitle => 'Ce qui barrait la route';

  @override
  String get beatEndingTitle => 'Comment ça s’est fini';

  @override
  String get beatCastCaption =>
      'Présente les personnages. Où sont-ils, à quoi ressemblent-ils, qu’ont-ils de spécial ?';

  @override
  String get beatTaskCaption =>
      'Dis ce que veut le personnage principal et pourquoi le voyage commence.';

  @override
  String get beatProblemCaption =>
      'Mets un obstacle sur la route. Pendant un moment, il faut que ça paraisse impossible.';

  @override
  String get beatEndingCaption =>
      'Termine l’histoire. Sans te presser – c’est la fin dont l’enfant se souvient le mieux.';

  @override
  String get narrNoEmbedder =>
      'le modèle des indices n’est pas dans cette version';

  @override
  String get narrGenericFallback =>
      'Rien dans le pack pour ça pour l’instant – un indice général :';

  @override
  String get narrNotComposed => 'Ce conte n’est plus assemblé.';

  @override
  String get narrComposeNew => 'En créer un nouveau';

  @override
  String narrTitle(int i, int n) {
    return 'Raconter — $i sur $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Pour continuer : $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Que se passe-t-il en ce moment ? (facultatif, tu peux dicter)';

  @override
  String get narrHintNote =>
      'Un indice – ne le lis pas à voix haute, sers-t’en juste d’élan.';

  @override
  String get narrHintGeneric => 'général';

  @override
  String get narrHintMotif => 'pour le motif';

  @override
  String get narrSoundsNote =>
      'Sons – joues-en un quand ça va avec l’histoire.';

  @override
  String get narrMoodTense => 'suspense';

  @override
  String get narrMoodCalm => 'calme';

  @override
  String get narrSearching => 'Je cherche…';

  @override
  String get narrHint => 'Donne-moi un indice';

  @override
  String get narrAnother => 'Encore un';

  @override
  String get back => 'Retour';

  @override
  String get narrEnd => 'Fin';

  @override
  String get narrNext => 'Suivant →';

  @override
  String get narrGoodNight => 'Bonne nuit.';

  @override
  String get narrGoodNightBody =>
      'On ne peut pas encore faire d’image finale ni enregistrer dans une bibliothèque – ce conte ne part nulle part, il est resté entre vous deux.';

  @override
  String get close => 'Fermer';

  @override
  String get settingsRate => 'Noter l’app';

  @override
  String get artExact => 'illustration · pour ce motif';

  @override
  String get artSimilar => 'illustration · une scène proche';

  @override
  String get artCard => 'carte du motif · pas encore de scène pour cette étape';

  @override
  String get packDownloadFailed => 'Impossible de télécharger les contes.';

  @override
  String get packPartUnavailable =>
      'Cette partie ne peut pas être achetée pour l’instant.';

  @override
  String get packPurchasePending =>
      'L’achat attend une validation. La partie se téléchargera dès qu’il sera confirmé.';

  @override
  String get packPurchaseFailed => 'L’achat n’a pas abouti.';

  @override
  String get packScenesFailed => 'Impossible de télécharger les images.';

  @override
  String get packNoDownloads =>
      'Les téléchargements ne sont pas disponibles ici.';

  @override
  String get packOffline =>
      'Pas de connexion – réessaie quand il y aura du réseau.';

  @override
  String get restoreNone => 'Aucun achat sur ce compte.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parties restaurées. Télécharge-les depuis la planète.',
      one: '1 partie restaurée. Télécharge-la depuis la planète.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Impossible de restaurer les achats – réessaie quand il y aura du réseau.';

  @override
  String get storageTitle => 'Contes téléchargés';

  @override
  String get storageEmpty =>
      'Rien pour l’instant – d’autres contes se téléchargent depuis la planète.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n packs',
      one: '1 pack',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Scènes $iso';
  }

  @override
  String get storageFree => 'gratuit';

  @override
  String get storageBought => 'acheté';

  @override
  String get storageDelete => 'Supprimer';

  @override
  String storageScenesSubtitle(String size) {
    return 'Une image pour chaque étape du récit · $size · gratuit';
  }

  @override
  String get storageDownload => 'Télécharger';

  @override
  String get storageNothingFreed => 'Tout a été utilisé ces 30 derniers jours.';

  @override
  String storageFreed(String size) {
    return '$size libérés.';
  }

  @override
  String get storageFreeUp => 'Libérer de l’espace (inutilisé depuis 30 jours)';

  @override
  String get storageRestoring => 'Restauration des achats…';

  @override
  String get storageRestore => 'Restaurer les achats';

  @override
  String get decimalSeparator => ',';
}
