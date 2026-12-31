// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Nie udało się wczytać planety.';

  @override
  String get globeLoading => 'Przygotowuję planetę…';

  @override
  String get globeTitle => 'Skąd ma być bajka?';

  @override
  String get globeDownloadedTooltip => 'Pobrane bajki';

  @override
  String get globeHintFar =>
      'Obracaj planetę albo dotknij kraju. Zielone kraje mają już bajki z naszej kolekcji, szare jeszcze nie.';

  @override
  String get globeHintNear =>
      'Dotknij kraju albo budowli. Zielone kraje mają już bajki z naszej kolekcji, szare jeszcze nie.';

  @override
  String get globeWhole => 'Cała planeta';

  @override
  String get globeZoomIn => 'Przybliż';

  @override
  String get globeZoomOut => 'Oddal';

  @override
  String globeZoomInto(String region) {
    return 'Przybliż: $region →';
  }

  @override
  String get globeTellHere => 'Opowiedz bajkę stąd';

  @override
  String globeTellFrom(String from) {
    return 'Opowiedz bajkę: $from →';
  }

  @override
  String get globeOpenSea => 'Pełne morze';

  @override
  String globeRegionCount(int n) {
    return '$n krajów razem. Przybliż i wybierz jeden.';
  }

  @override
  String get globeTurnToCountry => 'Obróć planetę w stronę jakiegoś kraju.';

  @override
  String get globeNothingHere => 'Stąd nie mamy jeszcze żadnych bajek.';

  @override
  String get globeSpin => 'Zakręć';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motywu z paczki',
      many: '$n motywów z paczki',
      few: '$n motywy z paczki',
      one: '$n motyw z paczki',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n z paczki';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motywu',
      many: '$motifs motywów',
      few: '$motifs motywy',
      one: '$motifs motyw',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'z $tales bajki',
      many: 'z $tales bajek',
      few: 'z $tales bajek',
      one: 'z $tales bajki',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Czekam na sklep…';

  @override
  String offerDownloading(int percent) {
    return 'Pobieranie bajek… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      many: '$n bajek',
      few: '$n bajki',
      one: '$n bajka',
    );
    return 'Kup $name: $_temp0 za $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      many: '$n bajek',
      few: '$n bajki',
      one: '$n bajka',
    );
    return 'Pobierz $name: $_temp0 za darmo ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      many: '$n bajek',
      few: '$n bajki',
      one: '$n bajka',
    );
    return 'Pobierz $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Pobierz $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      many: '$n bajek',
      few: '$n bajki',
      one: '$n bajkę',
    );
    return 'Przygotowujemy $_temp0 stąd do paczki $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n za darmo';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n w częściach $region $range',
      one: '$n w części $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      many: '$n bajek',
      few: '$n bajki',
      one: '$n bajka',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bajki',
      many: '$n bajek',
      few: '$n bajki',
      one: '$n bajka',
    );
    return '$_temp0 za darmo';
  }

  @override
  String talesYouHave(int n) {
    return 'masz $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'jeszcze $n w przygotowaniu',
      many: 'jeszcze $n w przygotowaniu',
      few: 'jeszcze $n w przygotowaniu',
      one: 'jeszcze $n w przygotowaniu',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Kto wystąpi w bajce?';

  @override
  String get castCaption =>
      'Dotknij karty, aby dostać inną postać. Kartę usuniesz krzyżykiem. Muzyka i dźwięki są zawsze gotowe z paczki kraju – tylko obrazek postaci bywa dorysowywany chwilę później.';

  @override
  String get castAdd => 'Dodaj postać';

  @override
  String get castCount => 'Obsada: ';

  @override
  String get castShuffleAll => 'Przetasuj wszystko';

  @override
  String get next => 'Dalej →';

  @override
  String get shuffle => 'Przetasuj';

  @override
  String get motifTaskTitle => 'Jakie zadanie?';

  @override
  String get motifProblemTitle => 'Jaki problem?';

  @override
  String get motifEndingTitle => 'Jakie zakończenie?';

  @override
  String get motifTaskCaption => 'Dotknij karty, aby wybrać zadanie bohatera.';

  @override
  String get motifProblemCaption =>
      'Dotknij karty, aby wybrać przeszkodę albo złoczyńcę.';

  @override
  String get motifEndingCaption =>
      'Dotknij karty, aby wybrać szczęśliwe zakończenie.';

  @override
  String get outlineTitle => 'Plan';

  @override
  String get outlineSummary => 'Bajka w skrócie';

  @override
  String get outlineCharacters => 'Postaci';

  @override
  String get outlineTask => 'Zadanie';

  @override
  String get outlineProblem => 'Problem';

  @override
  String get outlineEnding => 'Koniec';

  @override
  String get outlineAgain => 'Od nowa';

  @override
  String get outlineTell => 'Opowiadam →';

  @override
  String get outlineHero => 'Bohater';

  @override
  String get beatCastTitle => 'Kto w tym jest';

  @override
  String get beatTaskTitle => 'Co sobie bohater postanowił';

  @override
  String get beatProblemTitle => 'Co stanęło mu na drodze';

  @override
  String get beatEndingTitle => 'Jak się skończyło';

  @override
  String get beatCastCaption =>
      'Przedstaw postaci. Gdzie są, jak wyglądają, co jest w nich niezwykłego.';

  @override
  String get beatTaskCaption =>
      'Powiedz, czego bohater chce i dlaczego wyruszył.';

  @override
  String get beatProblemCaption =>
      'Postaw coś na jego drodze. Niech przez chwilę wygląda na to, że się nie uda.';

  @override
  String get beatEndingCaption =>
      'Doprowadź to do końca. Nie spiesz się – zakończenie dziecko pamięta najlepiej.';

  @override
  String get narrNoEmbedder => 'modelu podpowiedzi nie ma w tej wersji';

  @override
  String get narrGenericFallback =>
      'W paczce nie ma jeszcze nic do tego – ogólna podpowiedź:';

  @override
  String get narrNotComposed => 'Ta bajka nie jest już poskładana.';

  @override
  String get narrComposeNew => 'Poskładaj nową';

  @override
  String narrTitle(int i, int n) {
    return 'Opowiadasz — $i z $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Jak nawiązać: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Co się teraz dzieje? (opcjonalnie, można podyktować)';

  @override
  String get narrHintNote =>
      'Podpowiedź – nie czytaj jej na głos, tylko od niej odbij.';

  @override
  String get narrHintGeneric => 'ogólna';

  @override
  String get narrHintMotif => 'do motywu';

  @override
  String get narrSoundsNote => 'Dźwięki – puść je, gdy pasują do opowieści.';

  @override
  String get narrMoodTense => 'napięcie';

  @override
  String get narrMoodCalm => 'spokój';

  @override
  String get narrSearching => 'Szukam…';

  @override
  String get narrHint => 'Podpowiedz';

  @override
  String get narrAnother => 'Jeszcze jedną';

  @override
  String get back => 'Wstecz';

  @override
  String get narrEnd => 'Koniec';

  @override
  String get narrNext => 'Dalej →';

  @override
  String get narrGoodNight => 'Dobranoc.';

  @override
  String get narrGoodNightBody =>
      'Obrazka na zakończenie i zapisu w Bibliotece jeszcze nie umiemy – ta bajka nigdzie nie odchodzi, zostaje między wami.';

  @override
  String get close => 'Zamknij';

  @override
  String get settingsRate => 'Oceń aplikację';

  @override
  String get artExact => 'ilustracja · do tego motywu';

  @override
  String get artSimilar => 'ilustracja · podobna scena';

  @override
  String get artCard => 'karta motywu · do tego kroku nie mamy jeszcze sceny';

  @override
  String get packDownloadFailed => 'Nie udało się pobrać bajek.';

  @override
  String get packPartUnavailable => 'Tej części nie można teraz kupić.';

  @override
  String get packPurchasePending =>
      'Zakup czeka na zatwierdzenie. Część zostanie pobrana, gdy przejdzie.';

  @override
  String get packPurchaseFailed => 'Zakup się nie udał.';

  @override
  String get packScenesFailed => 'Nie udało się pobrać obrazków.';

  @override
  String get packNoDownloads => 'Pobieranie nie jest tu dostępne.';

  @override
  String get packOffline =>
      'Brak połączenia z internetem – spróbuj ponownie, gdy złapiesz zasięg.';

  @override
  String get restoreNone => 'Na tym koncie nie ma żadnych zakupów.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Przywrócono $n części. Pobierzesz je z planety.',
      many: 'Przywrócono $n części. Pobierzesz je z planety.',
      few: 'Przywrócono $n części. Pobierzesz je z planety.',
      one: 'Przywrócono $n część. Pobierzesz ją z planety.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Nie udało się przywrócić zakupów – spróbuj ponownie, gdy złapiesz zasięg.';

  @override
  String get storageTitle => 'Pobrane bajki';

  @override
  String get storageEmpty =>
      'Jeszcze nic – kolejne bajki pobierzesz z planety.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paczki',
      many: '$n paczek',
      few: '$n paczki',
      one: '$n paczka',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Sceny: $iso';
  }

  @override
  String get storageFree => 'za darmo';

  @override
  String get storageBought => 'kupione';

  @override
  String get storageDelete => 'Usuń';

  @override
  String storageScenesSubtitle(String size) {
    return 'Obrazek do każdego kroku opowiadania · $size · za darmo';
  }

  @override
  String get storageDownload => 'Pobierz';

  @override
  String get storageNothingFreed =>
      'Wszystko było używane w ciągu ostatnich 30 dni.';

  @override
  String storageFreed(String size) {
    return 'Zwolniono $size.';
  }

  @override
  String get storageFreeUp => 'Zwolnij miejsce (nieużywane od 30 dni)';

  @override
  String get storageRestoring => 'Przywracam zakupy…';

  @override
  String get storageRestore => 'Przywróć zakupy';

  @override
  String get decimalSeparator => ',';
}
