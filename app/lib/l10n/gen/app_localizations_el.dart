// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Ο πλανήτης δεν φορτώθηκε.';

  @override
  String get globeLoading => 'Ετοιμάζω τον πλανήτη…';

  @override
  String get globeTitle => 'Από πού θα είναι το παραμύθι;';

  @override
  String get globeDownloadedTooltip => 'Παραμύθια που κατέβηκαν';

  @override
  String get globeHintFar =>
      'Γύρνα τον πλανήτη ή άγγιξε μια χώρα. Οι πράσινες χώρες έχουν ήδη παραμύθια από τη συλλογή μας, οι γκρι όχι ακόμη.';

  @override
  String get globeHintNear =>
      'Άγγιξε μια χώρα ή ένα κτίριο. Οι πράσινες χώρες έχουν ήδη παραμύθια από τη συλλογή μας, οι γκρι όχι ακόμη.';

  @override
  String get globeWhole => 'Ολόκληρος ο πλανήτης';

  @override
  String get globeZoomIn => 'Μεγέθυνση';

  @override
  String get globeZoomOut => 'Σμίκρυνση';

  @override
  String globeZoomInto(String region) {
    return 'Μεγέθυνση: $region →';
  }

  @override
  String get globeTellHere => 'Πες ένα παραμύθι από εδώ';

  @override
  String globeTellFrom(String from) {
    return 'Πες ένα παραμύθι από: $from →';
  }

  @override
  String get globeOpenSea => 'Ανοιχτή θάλασσα';

  @override
  String globeRegionCount(int n) {
    return '$n χώρες μαζί. Μεγέθυνε και διάλεξε μία.';
  }

  @override
  String get globeTurnToCountry => 'Γύρνα τον πλανήτη προς μια χώρα.';

  @override
  String get globeNothingHere => 'Από εδώ δεν έχουμε ακόμη παραμύθια.';

  @override
  String get globeSpin => 'Γύρνα';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n μοτίβα από το πακέτο',
      one: '$n μοτίβο από το πακέτο',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n από το πακέτο';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs μοτίβα',
      one: '$motifs μοτίβο',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'από $tales παραμύθια',
      one: 'από $tales παραμύθι',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Αναμονή για το κατάστημα…';

  @override
  String offerDownloading(int percent) {
    return 'Λήψη παραμυθιών… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n παραμύθια',
      one: '$n παραμύθι',
    );
    return 'Αγορά $name: $_temp0 με $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n παραμύθια',
      one: '$n παραμύθι',
    );
    return 'Λήψη $name: $_temp0 δωρεάν ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n παραμύθια',
      one: '$n παραμύθι',
    );
    return 'Λήψη $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Λήψη $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n παραμύθια',
      one: '$n παραμύθι',
    );
    return 'Ετοιμάζουμε $_temp0 από εδώ για το πακέτο $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n δωρεάν';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n στα μέρη $region $range',
      one: '$n στο μέρος $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n παραμύθια',
      one: '$n παραμύθι',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n παραμύθια',
      one: '$n παραμύθι',
    );
    return '$_temp0 δωρεάν';
  }

  @override
  String talesYouHave(int n) {
    return 'έχεις $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ετοιμάζουμε ακόμη $n',
      one: 'ετοιμάζουμε ακόμη $n',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Ποιος θα είναι στο παραμύθι;';

  @override
  String get castCaption =>
      'Άγγιξε μια κάρτα για να πάρεις άλλον ήρωα. Σβήσε την κάρτα με το σταυρό. Η μουσική και οι ήχοι είναι πάντα έτοιμοι από το πακέτο της χώρας· μόνο η εικόνα του ήρωα ζωγραφίζεται κάποιες φορές λίγο αργότερα.';

  @override
  String get castAdd => 'Πρόσθεσε ήρωα';

  @override
  String get castCount => 'Διανομή: ';

  @override
  String get castShuffleAll => 'Ανάμειξε όλους';

  @override
  String get next => 'Συνέχεια →';

  @override
  String get shuffle => 'Ανάμειξε';

  @override
  String get motifTaskTitle => 'Ποια αποστολή;';

  @override
  String get motifProblemTitle => 'Ποιο πρόβλημα;';

  @override
  String get motifEndingTitle => 'Ποιο τέλος;';

  @override
  String get motifTaskCaption =>
      'Άγγιξε μια κάρτα για να διαλέξεις την αποστολή του ήρωα.';

  @override
  String get motifProblemCaption =>
      'Άγγιξε μια κάρτα για να διαλέξεις ένα εμπόδιο ή έναν κακό.';

  @override
  String get motifEndingCaption =>
      'Άγγιξε μια κάρτα για να διαλέξεις ένα ευτυχισμένο τέλος.';

  @override
  String get outlineTitle => 'Περίγραμμα';

  @override
  String get outlineSummary => 'Το παραμύθι με δυο λόγια';

  @override
  String get outlineCharacters => 'Ήρωες';

  @override
  String get outlineTask => 'Αποστολή';

  @override
  String get outlineProblem => 'Πρόβλημα';

  @override
  String get outlineEnding => 'Τέλος';

  @override
  String get outlineAgain => 'Ξανά';

  @override
  String get outlineTell => 'Αφηγούμαι →';

  @override
  String get outlineHero => 'Ο ήρωας';

  @override
  String get beatCastTitle => 'Ποιοι είναι μέσα';

  @override
  String get beatTaskTitle => 'Τι έβαλε στόχο ο ήρωας';

  @override
  String get beatProblemTitle => 'Τι βρέθηκε στο δρόμο του';

  @override
  String get beatEndingTitle => 'Πώς τελείωσε';

  @override
  String get beatCastCaption =>
      'Σύστησε τους ήρωες: πού βρίσκονται, πώς φαίνονται, τι έχουν ιδιαίτερο.';

  @override
  String get beatTaskCaption => 'Πες τι θέλει ο ήρωας και γιατί ξεκίνησε.';

  @override
  String get beatProblemCaption =>
      'Βάλε κάτι στο δρόμο του. Άσε να φαίνεται για λίγο ότι δεν θα τα καταφέρει.';

  @override
  String get beatEndingCaption =>
      'Οδήγησέ το ως το τέλος. Μην βιάζεσαι: το τέλος είναι αυτό που θυμάται περισσότερο ένα παιδί.';

  @override
  String get narrNoEmbedder =>
      'το μοντέλο υποδείξεων δεν περιλαμβάνεται σε αυτή την έκδοση';

  @override
  String get narrGenericFallback =>
      'Από το πακέτο δεν υπάρχει ακόμη τίποτα για αυτό. Μια γενική υπόδειξη:';

  @override
  String get narrNotComposed =>
      'Αυτό το παραμύθι δεν είναι πια συναρμολογημένο.';

  @override
  String get narrComposeNew => 'Φτιάξε καινούργιο';

  @override
  String narrTitle(int i, int n) {
    return 'Αφηγείσαι — $i από $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Πώς να συνεχίσεις: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Τι συμβαίνει τώρα; (προαιρετικό, μπορείς να υπαγορεύσεις)';

  @override
  String get narrHintNote =>
      'Υπόδειξη — μην την πεις φωναχτά, απλώς ξεκίνα από αυτήν.';

  @override
  String get narrHintGeneric => 'γενική';

  @override
  String get narrHintMotif => 'για το μοτίβο';

  @override
  String get narrSoundsNote =>
      'Ήχοι — παίξε τους όταν ταιριάζουν στην αφήγηση.';

  @override
  String get narrMoodTense => 'ένταση';

  @override
  String get narrMoodCalm => 'ηρεμία';

  @override
  String get narrSearching => 'Ψάχνω…';

  @override
  String get narrHint => 'Δώσε μου υπόδειξη';

  @override
  String get narrAnother => 'Άλλη μία';

  @override
  String get back => 'Πίσω';

  @override
  String get narrEnd => 'Τέλος';

  @override
  String get narrNext => 'Επόμενο →';

  @override
  String get narrGoodNight => 'Καληνύχτα.';

  @override
  String get narrGoodNightBody =>
      'Δεν μπορούμε ακόμη να φτιάξουμε τελική εικόνα ούτε να αποθηκεύσουμε στη Βιβλιοθήκη. Αυτό το παραμύθι δεν πάει πουθενά, μένει ανάμεσά σας.';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get settingsRate => 'Αξιολόγηση της εφαρμογής';

  @override
  String get artExact => 'εικονογράφηση · για αυτό το μοτίβο';

  @override
  String get artSimilar => 'εικονογράφηση · παρόμοια σκηνή';

  @override
  String get artCard =>
      'κάρτα μοτίβου · δεν έχουμε ακόμη σκηνή για αυτό το βήμα';

  @override
  String get packDownloadFailed => 'Τα παραμύθια δεν κατέβηκαν.';

  @override
  String get packPartUnavailable =>
      'Αυτό το μέρος δεν μπορεί να αγοραστεί τώρα.';

  @override
  String get packPurchasePending =>
      'Η αγορά περιμένει έγκριση. Το μέρος θα κατέβει μόλις εγκριθεί.';

  @override
  String get packPurchaseFailed => 'Η αγορά δεν ολοκληρώθηκε.';

  @override
  String get packScenesFailed => 'Οι εικόνες δεν κατέβηκαν.';

  @override
  String get packNoDownloads => 'Η λήψη δεν είναι διαθέσιμη εδώ.';

  @override
  String get packOffline =>
      'Δεν υπάρχει σύνδεση στο διαδίκτυο, δοκίμασε ξανά όταν έχεις σήμα.';

  @override
  String get restoreNone => 'Σε αυτόν τον λογαριασμό δεν υπάρχουν αγορές.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Επαναφέρθηκαν $n μέρη. Μπορείς να τα κατεβάσεις από τον πλανήτη.',
      one: 'Επαναφέρθηκε $n μέρος. Μπορείς να το κατεβάσεις από τον πλανήτη.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Η επαναφορά των αγορών δεν πέτυχε, δοκίμασε ξανά όταν έχεις σήμα.';

  @override
  String get storageTitle => 'Παραμύθια που κατέβηκαν';

  @override
  String get storageEmpty =>
      'Τίποτα ακόμη. Περισσότερα παραμύθια κατεβαίνουν από τον πλανήτη.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n πακέτα',
      one: '$n πακέτο',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Σκηνές: $iso';
  }

  @override
  String get storageFree => 'δωρεάν';

  @override
  String get storageBought => 'αγορασμένο';

  @override
  String get storageDelete => 'Διαγραφή';

  @override
  String storageScenesSubtitle(String size) {
    return 'Μια εικόνα για κάθε βήμα της αφήγησης · $size · δωρεάν';
  }

  @override
  String get storageDownload => 'Λήψη';

  @override
  String get storageNothingFreed =>
      'Όλα χρησιμοποιήθηκαν τις τελευταίες 30 ημέρες.';

  @override
  String storageFreed(String size) {
    return 'Αποδεσμεύτηκαν $size.';
  }

  @override
  String get storageFreeUp => 'Ελευθέρωση χώρου (αχρησιμοποίητα 30 ημέρες)';

  @override
  String get storageRestoring => 'Επαναφορά αγορών…';

  @override
  String get storageRestore => 'Επαναφορά αγορών';

  @override
  String get decimalSeparator => ',';
}
