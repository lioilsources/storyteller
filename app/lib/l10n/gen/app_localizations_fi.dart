// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planeettaa ei voitu ladata.';

  @override
  String get globeLoading => 'Valmistelen planeettaa…';

  @override
  String get globeTitle => 'Mistä sadun pitäisi olla?';

  @override
  String get globeDownloadedTooltip => 'Ladatut sadut';

  @override
  String get globeHintFar =>
      'Pyöritä planeettaa tai napauta maata. Vihreillä mailla on jo satuja kokoelmastamme, harmailla ei vielä.';

  @override
  String get globeHintNear =>
      'Napauta maata tai rakennusta. Vihreillä mailla on jo satuja kokoelmastamme, harmailla ei vielä.';

  @override
  String get globeWhole => 'Koko planeetta';

  @override
  String get globeZoomIn => 'Lähennä';

  @override
  String get globeZoomOut => 'Loitonna';

  @override
  String globeZoomInto(String region) {
    return 'Lähennä: $region →';
  }

  @override
  String get globeTellHere => 'Kerro satu täältä';

  @override
  String globeTellFrom(String from) {
    return 'Kerro satu: $from →';
  }

  @override
  String get globeOpenSea => 'Aava meri';

  @override
  String globeRegionCount(int n) {
    return '$n maata yhdessä. Lähennä ja valitse yksi.';
  }

  @override
  String get globeTurnToCountry => 'Käännä planeetta jonkin maan kohdalle.';

  @override
  String get globeNothingHere => 'Täältä meillä ei vielä ole satuja.';

  @override
  String get globeSpin => 'Pyöritä';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n aihetta paketista',
      one: '$n aihe paketista',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n paketista';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs aihetta',
      one: '$motifs aihe',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales sadusta',
      one: '$tales sadusta',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Odotetaan kauppaa…';

  @override
  String offerDownloading(int percent) {
    return 'Ladataan satuja… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n satua',
      one: '$n satu',
    );
    return 'Osta $name: $_temp0 hintaan $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n satua',
      one: '$n satu',
    );
    return 'Lataa $name: $_temp0 ilmaiseksi ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n satua',
      one: '$n satu',
    );
    return 'Lataa $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Lataa $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n satua',
      one: '$n sadun',
    );
    return 'Valmistelemme täältä $_temp0 pakettiin $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n ilmaiseksi';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n osissa $region $range',
      one: '$n osassa $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n satua',
      one: '$n satu',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n satua',
      one: '$n satu',
    );
    return '$_temp0 ilmaiseksi';
  }

  @override
  String talesYouHave(int n) {
    return 'sinulla on $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lisää tulossa',
      one: '$n lisää tulossa',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Ketkä ovat sadussa mukana?';

  @override
  String get castCaption =>
      'Napauta korttia saadaksesi toisen hahmon. Poista kortti rastilla. Musiikki ja äänet ovat aina valmiina maan paketista – vain hahmon kuva piirtyy joskus hetkeä myöhemmin.';

  @override
  String get castAdd => 'Lisää hahmo';

  @override
  String get castCount => 'Kokoonpano: ';

  @override
  String get castShuffleAll => 'Sekoita kaikki';

  @override
  String get next => 'Jatka →';

  @override
  String get shuffle => 'Sekoita';

  @override
  String get motifTaskTitle => 'Mikä tehtävä?';

  @override
  String get motifProblemTitle => 'Mikä ongelma?';

  @override
  String get motifEndingTitle => 'Mikä loppu?';

  @override
  String get motifTaskCaption => 'Napauta korttia ja valitse sankarin tehtävä.';

  @override
  String get motifProblemCaption =>
      'Napauta korttia ja valitse este tai pahis.';

  @override
  String get motifEndingCaption =>
      'Napauta korttia ja valitse onnellinen loppu.';

  @override
  String get outlineTitle => 'Runko';

  @override
  String get outlineSummary => 'Satu lyhyesti';

  @override
  String get outlineCharacters => 'Hahmot';

  @override
  String get outlineTask => 'Tehtävä';

  @override
  String get outlineProblem => 'Ongelma';

  @override
  String get outlineEnding => 'Loppu';

  @override
  String get outlineAgain => 'Alusta';

  @override
  String get outlineTell => 'Kerron →';

  @override
  String get outlineHero => 'Sankari';

  @override
  String get beatCastTitle => 'Ketkä ovat mukana';

  @override
  String get beatTaskTitle => 'Mitä sankari päätti tehdä';

  @override
  String get beatProblemTitle => 'Mikä tuli tielle';

  @override
  String get beatEndingTitle => 'Miten kävi';

  @override
  String get beatCastCaption =>
      'Esittele hahmot: missä he ovat, miltä he näyttävät ja mikä heissä on erikoista.';

  @override
  String get beatTaskCaption =>
      'Kerro, mitä sankari haluaa ja miksi hän lähti matkaan.';

  @override
  String get beatProblemCaption =>
      'Laita sankarin tielle jotain. Anna näyttää hetken siltä, ettei se onnistu.';

  @override
  String get beatEndingCaption =>
      'Vie tarina loppuun. Älä kiirehdi – lapsi muistaa lopun parhaiten.';

  @override
  String get narrNoEmbedder => 'vihjemalli ei kuulu tähän versioon';

  @override
  String get narrGenericFallback =>
      'Paketissa ei vielä ole tähän mitään – yleinen vihje:';

  @override
  String get narrNotComposed => 'Tätä satua ei ole enää koottuna.';

  @override
  String get narrComposeNew => 'Kokoa uusi';

  @override
  String narrTitle(int i, int n) {
    return 'Kerrot – $i/$n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Näin jatkat: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Mitä tapahtuu juuri nyt? (valinnainen, voit sanella)';

  @override
  String get narrHintNote =>
      'Vihje – älä sano sitä ääneen, ota siitä vain lähtökohta.';

  @override
  String get narrHintGeneric => 'yleinen';

  @override
  String get narrHintMotif => 'aiheesta';

  @override
  String get narrSoundsNote => 'Äänet – soita ne, kun ne sopivat kerrontaan.';

  @override
  String get narrMoodTense => 'jännitys';

  @override
  String get narrMoodCalm => 'rauha';

  @override
  String get narrSearching => 'Haetaan…';

  @override
  String get narrHint => 'Anna vihje';

  @override
  String get narrAnother => 'Vielä yksi';

  @override
  String get back => 'Takaisin';

  @override
  String get narrEnd => 'Loppu';

  @override
  String get narrNext => 'Eteenpäin →';

  @override
  String get narrGoodNight => 'Hyvää yötä.';

  @override
  String get narrGoodNightBody =>
      'Päätöskuvaa ja tallennusta kirjastoon emme vielä osaa – tämä satu ei lähde minnekään, se jää teidän kahden väliin.';

  @override
  String get close => 'Sulje';

  @override
  String get settingsRate => 'Arvioi sovellus';

  @override
  String get artExact => 'kuvitus · tälle aiheelle';

  @override
  String get artSimilar => 'kuvitus · samankaltainen kohtaus';

  @override
  String get artCard => 'aihekortti · tälle vaiheelle ei vielä ole kohtausta';

  @override
  String get packDownloadFailed => 'Satujen lataus epäonnistui.';

  @override
  String get packPartUnavailable => 'Tätä osaa ei voi nyt ostaa.';

  @override
  String get packPurchasePending =>
      'Osto odottaa hyväksyntää. Osa ladataan, kun se on mennyt läpi.';

  @override
  String get packPurchaseFailed => 'Osto ei onnistunut.';

  @override
  String get packScenesFailed => 'Kuvien lataus epäonnistui.';

  @override
  String get packNoDownloads => 'Lataus ei ole täällä käytettävissä.';

  @override
  String get packOffline =>
      'Ei verkkoyhteyttä – yritä uudelleen, kun saat signaalin.';

  @override
  String get restoreNone => 'Tällä tilillä ei ole ostoja.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n osaa palautettu. Voit ladata ne planeetalta.',
      one: '$n osa palautettu. Voit ladata sen planeetalta.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Ostojen palautus epäonnistui – yritä uudelleen, kun saat signaalin.';

  @override
  String get storageTitle => 'Ladatut sadut';

  @override
  String get storageEmpty =>
      'Ei vielä mitään – lisää satuja ladataan planeetalta.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pakettia',
      one: '$n paketti',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Kohtaukset: $iso';
  }

  @override
  String get storageFree => 'ilmainen';

  @override
  String get storageBought => 'ostettu';

  @override
  String get storageDelete => 'Poista';

  @override
  String storageScenesSubtitle(String size) {
    return 'Kuva jokaiseen kerronnan vaiheeseen · $size · ilmaiseksi';
  }

  @override
  String get storageDownload => 'Lataa';

  @override
  String get storageNothingFreed =>
      'Kaikkea on käytetty viimeisten 30 päivän aikana.';

  @override
  String storageFreed(String size) {
    return '$size vapautettu.';
  }

  @override
  String get storageFreeUp => 'Vapauta tilaa (käyttämättä 30 päivää)';

  @override
  String get storageRestoring => 'Palautetaan ostoja…';

  @override
  String get storageRestore => 'Palauta ostot';

  @override
  String get decimalSeparator => ',';
}
