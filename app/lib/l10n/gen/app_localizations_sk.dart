// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planétu sa nepodarilo načítať.';

  @override
  String get globeLoading => 'Pripravujem planétu…';

  @override
  String get globeTitle => 'Odkiaľ bude rozprávka?';

  @override
  String get globeDownloadedTooltip => 'Stiahnuté rozprávky';

  @override
  String get globeHintFar =>
      'Roztoč planétu alebo ťukni na krajinu. Zelené krajiny už majú rozprávky z našej zbierky, sivé zatiaľ nie.';

  @override
  String get globeHintNear =>
      'Ťukni na krajinu alebo na stavbu. Zelené krajiny už majú rozprávky z našej zbierky, sivé zatiaľ nie.';

  @override
  String get globeWhole => 'Celá planéta';

  @override
  String get globeZoomIn => 'Priblížiť';

  @override
  String get globeZoomOut => 'Oddialiť';

  @override
  String globeZoomInto(String region) {
    return 'Priblížiť: $region →';
  }

  @override
  String get globeTellHere => 'Rozprávať odtiaľto';

  @override
  String globeTellFrom(String from) {
    return 'Rozprávať: $from →';
  }

  @override
  String get globeOpenSea => 'Šíre more';

  @override
  String globeRegionCount(int n) {
    return '$n krajín pokope. Priblíž sa a vyber jednu.';
  }

  @override
  String get globeTurnToCountry => 'Otoč planétu na nejakú krajinu.';

  @override
  String get globeNothingHere => 'Odtiaľto zatiaľ nemáme žiadne rozprávky.';

  @override
  String get globeSpin => 'Roztočiť';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motívov z balíčka',
      few: '$n motívy z balíčka',
      one: '$n motív z balíčka',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n z balíčka';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motívov',
      few: '$motifs motívy',
      one: '$motifs motív',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'z $tales rozprávok',
      few: 'z $tales rozprávok',
      one: 'z $tales rozprávky',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Čakám na obchod…';

  @override
  String offerDownloading(int percent) {
    return 'Sťahujem rozprávky… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rozprávok',
      few: '$n rozprávky',
      one: '$n rozprávka',
    );
    return 'Kúpiť $name: $_temp0 za $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rozprávok',
      few: '$n rozprávky',
      one: '$n rozprávka',
    );
    return 'Stiahnuť $name: $_temp0 zadarmo ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rozprávok',
      few: '$n rozprávky',
      one: '$n rozprávka',
    );
    return 'Stiahnuť $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Stiahnuť $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rozprávok',
      few: '$n rozprávky',
      one: '$n rozprávku',
    );
    return 'Pripravujeme $_temp0 odtiaľto do balíčka $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n zadarmo';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n v dieloch $region $range',
      one: '$n v dieli $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rozprávok',
      few: '$n rozprávky',
      one: '$n rozprávka',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rozprávok',
      few: '$n rozprávky',
      one: '$n rozprávka',
    );
    return '$_temp0 zadarmo';
  }

  @override
  String talesYouHave(int n) {
    return 'máš $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ďalších $n sa chystá',
      few: 'ďalšie $n sa chystajú',
      one: 'ďalšia $n sa chystá',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Kto bude v rozprávke?';

  @override
  String get castCaption =>
      'Ťukni na kartu a dostaneš inú postavu. Kartu zmažeš krížikom. Hudba a zvuky sú vždy hotové z balíčka krajiny, len obrázok postavy sa niekedy dokreslí o chvíľu neskôr.';

  @override
  String get castAdd => 'Pridať postavu';

  @override
  String get castCount => 'Obsadenie: ';

  @override
  String get castShuffleAll => 'Zamiešať všetko';

  @override
  String get next => 'Pokračovať →';

  @override
  String get shuffle => 'Zamiešať';

  @override
  String get motifTaskTitle => 'Aká úloha?';

  @override
  String get motifProblemTitle => 'Aký problém?';

  @override
  String get motifEndingTitle => 'Aký koniec?';

  @override
  String get motifTaskCaption => 'Ťukni na kartu a vyber úlohu pre hrdinu.';

  @override
  String get motifProblemCaption =>
      'Ťukni na kartu a vyber prekážku alebo záporáka.';

  @override
  String get motifEndingCaption => 'Ťukni na kartu a vyber šťastný koniec.';

  @override
  String get outlineTitle => 'Osnova';

  @override
  String get outlineSummary => 'Rozprávka v kocke';

  @override
  String get outlineCharacters => 'Postavy';

  @override
  String get outlineTask => 'Úloha';

  @override
  String get outlineProblem => 'Problém';

  @override
  String get outlineEnding => 'Koniec';

  @override
  String get outlineAgain => 'Znova';

  @override
  String get outlineTell => 'Rozprávam →';

  @override
  String get outlineHero => 'Hrdina';

  @override
  String get beatCastTitle => 'Kto v tom bude';

  @override
  String get beatTaskTitle => 'Čo si hrdina predsavzal';

  @override
  String get beatProblemTitle => 'Čo sa postavilo do cesty';

  @override
  String get beatEndingTitle => 'Ako to dopadlo';

  @override
  String get beatCastCaption =>
      'Predstav postavy. Kde sú, ako vyzerajú, čo je na nich zvláštne.';

  @override
  String get beatTaskCaption =>
      'Povedz, čo hrdina chce a prečo sa vydal na cestu.';

  @override
  String get beatProblemCaption =>
      'Postav mu niečo do cesty. Nech sa chvíľu zdá, že to nepôjde.';

  @override
  String get beatEndingCaption =>
      'Doveď to do konca. Neponáhľaj sa, koniec si dieťa pamätá najviac.';

  @override
  String get narrNoEmbedder => 'model nápovedí nie je v tejto zostave';

  @override
  String get narrGenericFallback =>
      'Z balíčka k tomuto zatiaľ nič, všeobecná nápoveda:';

  @override
  String get narrNotComposed => 'Táto rozprávka už nie je zložená.';

  @override
  String get narrComposeNew => 'Zložiť novú';

  @override
  String narrTitle(int i, int n) {
    return 'Rozprávaš — $i z $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Ako nadviazať: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Čo sa práve deje? (nepovinné, dá sa nadiktovať)';

  @override
  String get narrHintNote =>
      'Nápoveda — nehovor ju nahlas, len sa od nej odraz.';

  @override
  String get narrHintGeneric => 'všeobecná';

  @override
  String get narrHintMotif => 'k motívu';

  @override
  String get narrSoundsNote =>
      'Zvuky — pusti ich, keď sa hodia do rozprávania.';

  @override
  String get narrMoodTense => 'napätie';

  @override
  String get narrMoodCalm => 'pokoj';

  @override
  String get narrSearching => 'Hľadám…';

  @override
  String get narrHint => 'Napovedz';

  @override
  String get narrAnother => 'Ešte jednu';

  @override
  String get back => 'Späť';

  @override
  String get narrEnd => 'Koniec';

  @override
  String get narrNext => 'Ďalej →';

  @override
  String get narrGoodNight => 'Dobrú noc.';

  @override
  String get narrGoodNightBody =>
      'Záverečný obrázok a ukladanie do Knižnice zatiaľ nevieme, táto rozprávka nikam neodchádza, zostala medzi vami.';

  @override
  String get close => 'Zavrieť';

  @override
  String get settingsRate => 'Ohodnotiť appku';

  @override
  String get artExact => 'ilustrácia · k tomuto motívu';

  @override
  String get artSimilar => 'ilustrácia · podobná scéna';

  @override
  String get artCard => 'karta motívu · scénu k tomuto kroku zatiaľ nemáme';

  @override
  String get packDownloadFailed => 'Rozprávky sa nepodarilo stiahnuť.';

  @override
  String get packPartUnavailable => 'Tento diel sa teraz nedá kúpiť.';

  @override
  String get packPurchasePending =>
      'Nákup čaká na schválenie. Diel sa stiahne, keď prejde.';

  @override
  String get packPurchaseFailed => 'Nákup sa nepodaril.';

  @override
  String get packScenesFailed => 'Obrázky sa nepodarilo stiahnuť.';

  @override
  String get packNoDownloads => 'Sťahovanie tu nie je k dispozícii.';

  @override
  String get packOffline => 'Nie sme na internete, skús to, keď bude signál.';

  @override
  String get restoreNone => 'Na tomto účte nie sú žiadne nákupy.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Obnovených $n dielov. Stiahneš ich z planéty.',
      few: 'Obnovené $n diely. Stiahneš ich z planéty.',
      one: 'Obnovený $n diel. Stiahneš ho z planéty.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Nákupy sa nepodarilo obnoviť, skús to, keď bude signál.';

  @override
  String get storageTitle => 'Stiahnuté rozprávky';

  @override
  String get storageEmpty =>
      'Zatiaľ nič, ďalšie rozprávky sa stiahnu z planéty.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n balíčkov',
      few: '$n balíčky',
      one: '$n balíček',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Scény $iso';
  }

  @override
  String get storageFree => 'zadarmo';

  @override
  String get storageBought => 'kúpené';

  @override
  String get storageDelete => 'Zmazať';

  @override
  String storageScenesSubtitle(String size) {
    return 'Obrázok ku každému kroku rozprávania · $size · zadarmo';
  }

  @override
  String get storageDownload => 'Stiahnuť';

  @override
  String get storageNothingFreed => 'Všetko sa používalo za posledných 30 dní.';

  @override
  String storageFreed(String size) {
    return 'Uvoľnené $size.';
  }

  @override
  String get storageFreeUp => 'Uvoľniť miesto (nepoužité 30 dní)';

  @override
  String get storageRestoring => 'Obnovujem nákupy…';

  @override
  String get storageRestore => 'Obnoviť nákupy';

  @override
  String get decimalSeparator => ',';
}
