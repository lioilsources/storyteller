// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Gezegen yüklenemedi.';

  @override
  String get globeLoading => 'Gezegen hazırlanıyor…';

  @override
  String get globeTitle => 'Masal nereden olsun?';

  @override
  String get globeDownloadedTooltip => 'İndirilen masallar';

  @override
  String get globeHintFar =>
      'Gezegeni döndür ya da bir ülkeye dokun. Yeşil ülkelerin koleksiyonumuzdan masalları var, gri ülkelerin henüz yok.';

  @override
  String get globeHintNear =>
      'Bir ülkeye ya da yapıya dokun. Yeşil ülkelerin koleksiyonumuzdan masalları var, gri ülkelerin henüz yok.';

  @override
  String get globeWhole => 'Tüm gezegen';

  @override
  String get globeZoomIn => 'Yakınlaştır';

  @override
  String get globeZoomOut => 'Uzaklaştır';

  @override
  String globeZoomInto(String region) {
    return '$region bölgesine yakınlaştır →';
  }

  @override
  String get globeTellHere => 'Buradan bir masal anlat';

  @override
  String globeTellFrom(String from) {
    return '$from masalı anlat →';
  }

  @override
  String get globeOpenSea => 'Açık deniz';

  @override
  String globeRegionCount(int n) {
    return '$n ülke bir arada. Yakınlaş ve birini seç.';
  }

  @override
  String get globeTurnToCountry => 'Gezegeni bir ülkeye doğru çevir.';

  @override
  String get globeNothingHere => 'Buradan henüz masalımız yok.';

  @override
  String get globeSpin => 'Döndür';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'paketten $n motif',
      one: 'paketten $n motif',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + paketten $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motif',
      one: '$motifs motif',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales masaldan',
      one: '$tales masaldan',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Mağaza bekleniyor…';

  @override
  String offerDownloading(int percent) {
    return 'Masallar indiriliyor… %$percent';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n masal',
      one: '$n masal',
    );
    return '$name satın al: $_temp0, $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n masal',
      one: '$n masal',
    );
    return '$name indir: $_temp0 ücretsiz ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n masal',
      one: '$n masal',
    );
    return '$name indir: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name indir';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n masalı',
      one: '$n masalı',
    );
    return 'Buradan $_temp0 $region paketi için hazırlıyoruz.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n ücretsiz';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range bölümlerinde $n',
      one: '$region $range bölümünde $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n masal',
      one: '$n masal',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n masal',
      one: '$n masal',
    );
    return '$_temp0 ücretsiz';
  }

  @override
  String talesYouHave(int n) {
    return 'sende $n var';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tane daha hazırlanıyor',
      one: '$n tane daha hazırlanıyor',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Masalda kimler olacak?';

  @override
  String get castCaption =>
      'Başka bir karakter için karta dokun. Kartı çarpıyla kaldır. Müzik ve sesler her zaman ülke paketinden hazır gelir, yalnızca karakterin resmi bazen biraz geç çizilir.';

  @override
  String get castAdd => 'Karakter ekle';

  @override
  String get castCount => 'Oyuncular: ';

  @override
  String get castShuffleAll => 'Hepsini karıştır';

  @override
  String get next => 'Devam →';

  @override
  String get shuffle => 'Karıştır';

  @override
  String get motifTaskTitle => 'Hangi görev?';

  @override
  String get motifProblemTitle => 'Hangi sorun?';

  @override
  String get motifEndingTitle => 'Nasıl bir son?';

  @override
  String get motifTaskCaption => 'Kahramanın görevini seçmek için karta dokun.';

  @override
  String get motifProblemCaption =>
      'Bir engel ya da kötü karakter seçmek için karta dokun.';

  @override
  String get motifEndingCaption => 'Mutlu bir son seçmek için karta dokun.';

  @override
  String get outlineTitle => 'Taslak';

  @override
  String get outlineSummary => 'Kısaca masal';

  @override
  String get outlineCharacters => 'Karakterler';

  @override
  String get outlineTask => 'Görev';

  @override
  String get outlineProblem => 'Sorun';

  @override
  String get outlineEnding => 'Son';

  @override
  String get outlineAgain => 'Yeniden';

  @override
  String get outlineTell => 'Anlatıyorum →';

  @override
  String get outlineHero => 'Kahraman';

  @override
  String get beatCastTitle => 'Kimler var';

  @override
  String get beatTaskTitle => 'Kahraman ne yapmaya karar verdi';

  @override
  String get beatProblemTitle => 'Önüne ne çıktı';

  @override
  String get beatEndingTitle => 'Nasıl bitti';

  @override
  String get beatCastCaption =>
      'Karakterleri tanıt: neredeler, neye benziyorlar, nelerinde özel bir şey var.';

  @override
  String get beatTaskCaption =>
      'Kahramanın ne istediğini ve neden yola çıktığını anlat.';

  @override
  String get beatProblemCaption =>
      'Önüne bir şey çıkar. Bir süre olmayacak gibi görünsün.';

  @override
  String get beatEndingCaption =>
      'Sonuna kadar getir. Acele etme, çocuk en çok sonu hatırlar.';

  @override
  String get narrNoEmbedder => 'i̇pucu modeli bu sürümde yok';

  @override
  String get narrGenericFallback =>
      'Pakette bunun için henüz bir şey yok, genel bir ipucu:';

  @override
  String get narrNotComposed => 'Bu masal artık derlenmiş değil.';

  @override
  String get narrComposeNew => 'Yenisini derle';

  @override
  String narrTitle(int i, int n) {
    return 'Anlatıyorsun — $i/$n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Nasıl bağlanır: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Şu anda ne oluyor? (isteğe bağlı, dikte edilebilir)';

  @override
  String get narrHintNote =>
      'İpucu — yüksek sesle okuma, sadece başlangıç noktası yap.';

  @override
  String get narrHintGeneric => 'genel';

  @override
  String get narrHintMotif => 'motife özel';

  @override
  String get narrSoundsNote => 'Sesler — anlatıya uyduğunda çal.';

  @override
  String get narrMoodTense => 'gerilim';

  @override
  String get narrMoodCalm => 'sakinlik';

  @override
  String get narrSearching => 'Aranıyor…';

  @override
  String get narrHint => 'İpucu ver';

  @override
  String get narrAnother => 'Bir tane daha';

  @override
  String get back => 'Geri';

  @override
  String get narrEnd => 'Son';

  @override
  String get narrNext => 'İleri →';

  @override
  String get narrGoodNight => 'İyi geceler.';

  @override
  String get narrGoodNightBody =>
      'Kapanış resmi ve Kitaplığa kaydetme henüz yok. Bu masal hiçbir yere gitmiyor, aranızda kalıyor.';

  @override
  String get close => 'Kapat';

  @override
  String get settingsRate => 'Uygulamayı değerlendir';

  @override
  String get artExact => 'illüstrasyon · bu motif için';

  @override
  String get artSimilar => 'illüstrasyon · benzer sahne';

  @override
  String get artCard => 'motif kartı · bu adım için henüz sahnemiz yok';

  @override
  String get packDownloadFailed => 'Masallar indirilemedi.';

  @override
  String get packPartUnavailable => 'Bu bölüm şu anda satın alınamıyor.';

  @override
  String get packPurchasePending =>
      'Satın alma onay bekliyor. Onaylanınca bölüm indirilecek.';

  @override
  String get packPurchaseFailed => 'Satın alma gerçekleşmedi.';

  @override
  String get packScenesFailed => 'Resimler indirilemedi.';

  @override
  String get packNoDownloads => 'Burada indirme kullanılamıyor.';

  @override
  String get packOffline => 'İnternet yok, sinyal gelince tekrar dene.';

  @override
  String get restoreNone => 'Bu hesapta hiç satın alma yok.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bölüm geri yüklendi. Gezegenden indirebilirsin.',
      one: '$n bölüm geri yüklendi. Gezegenden indirebilirsin.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Satın almalar geri yüklenemedi, sinyal gelince tekrar dene.';

  @override
  String get storageTitle => 'İndirilen masallar';

  @override
  String get storageEmpty =>
      'Henüz hiçbir şey yok, daha fazla masal gezegenden indirilir.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paket',
      one: '$n paket',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso sahneleri';
  }

  @override
  String get storageFree => 'ücretsiz';

  @override
  String get storageBought => 'satın alındı';

  @override
  String get storageDelete => 'Sil';

  @override
  String storageScenesSubtitle(String size) {
    return 'Anlatımın her adımı için bir resim · $size · ücretsiz';
  }

  @override
  String get storageDownload => 'İndir';

  @override
  String get storageNothingFreed => 'Son 30 günde her şey kullanıldı.';

  @override
  String storageFreed(String size) {
    return '$size boşaltıldı.';
  }

  @override
  String get storageFreeUp => 'Yer aç (30 gündür kullanılmayanlar)';

  @override
  String get storageRestoring => 'Satın almalar geri yükleniyor…';

  @override
  String get storageRestore => 'Satın almaları geri yükle';

  @override
  String get decimalSeparator => ',';
}
