// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planet tidak dapat dimuatkan.';

  @override
  String get globeLoading => 'Menyediakan planet…';

  @override
  String get globeTitle => 'Dongeng ini dari mana?';

  @override
  String get globeDownloadedTooltip => 'Dongeng yang dimuat turun';

  @override
  String get globeHintFar =>
      'Putar planet atau ketik sebuah negara. Negara hijau sudah ada dongeng daripada koleksi kami, yang kelabu belum.';

  @override
  String get globeHintNear =>
      'Ketik sebuah negara atau bangunan. Negara hijau sudah ada dongeng daripada koleksi kami, yang kelabu belum.';

  @override
  String get globeWhole => 'Seluruh planet';

  @override
  String get globeZoomIn => 'Zum masuk';

  @override
  String get globeZoomOut => 'Zum keluar';

  @override
  String globeZoomInto(String region) {
    return 'Zum ke $region →';
  }

  @override
  String get globeTellHere => 'Ceritakan dongeng dari sini';

  @override
  String globeTellFrom(String from) {
    return 'Ceritakan dongeng dari $from →';
  }

  @override
  String get globeOpenSea => 'Laut lepas';

  @override
  String globeRegionCount(int n) {
    return '$n negara bersama. Zum masuk dan pilih satu.';
  }

  @override
  String get globeTurnToCountry => 'Putar planet ke arah sesebuah negara.';

  @override
  String get globeNothingHere => 'Kami belum ada dongeng dari sini.';

  @override
  String get globeSpin => 'Putar';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motif daripada pek',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n daripada pek';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs motif',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'daripada $tales dongeng',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Menunggu kedai…';

  @override
  String offerDownloading(int percent) {
    return 'Memuat turun dongeng… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Beli $name: $_temp0 dengan harga $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Muat turun $name: $_temp0 percuma ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Muat turun $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Muat turun $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Kami sedang menyediakan $_temp0 dari sini untuk pek $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n percuma';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n dalam bahagian $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return '$_temp0 percuma';
  }

  @override
  String talesYouHave(int n) {
    return 'anda ada $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lagi sedang disediakan',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Siapa yang ada dalam dongeng?';

  @override
  String get castCaption =>
      'Ketik kad untuk mendapat watak lain. Buang kad dengan tanda silang. Muzik dan bunyi sentiasa siap daripada pek negara; hanya gambar watak kadangkala dilukis sedikit lewat.';

  @override
  String get castAdd => 'Tambah watak';

  @override
  String get castCount => 'Pelakon: ';

  @override
  String get castShuffleAll => 'Kocok semua';

  @override
  String get next => 'Teruskan →';

  @override
  String get shuffle => 'Kocok';

  @override
  String get motifTaskTitle => 'Tugasan apa?';

  @override
  String get motifProblemTitle => 'Masalah apa?';

  @override
  String get motifEndingTitle => 'Pengakhiran apa?';

  @override
  String get motifTaskCaption => 'Ketik kad untuk memilih tugasan wira.';

  @override
  String get motifProblemCaption =>
      'Ketik kad untuk memilih halangan atau penjahat.';

  @override
  String get motifEndingCaption =>
      'Ketik kad untuk memilih pengakhiran yang bahagia.';

  @override
  String get outlineTitle => 'Rangka';

  @override
  String get outlineSummary => 'Dongeng secara ringkas';

  @override
  String get outlineCharacters => 'Watak';

  @override
  String get outlineTask => 'Tugasan';

  @override
  String get outlineProblem => 'Masalah';

  @override
  String get outlineEnding => 'Tamat';

  @override
  String get outlineAgain => 'Sekali lagi';

  @override
  String get outlineTell => 'Saya bercerita →';

  @override
  String get outlineHero => 'Wira';

  @override
  String get beatCastTitle => 'Siapa yang ada';

  @override
  String get beatTaskTitle => 'Apa yang wira tekadkan';

  @override
  String get beatProblemTitle => 'Apa yang menghalang jalannya';

  @override
  String get beatEndingTitle => 'Bagaimana pengakhirannya';

  @override
  String get beatCastCaption =>
      'Perkenalkan watak-watak: di mana mereka, bagaimana rupa mereka, apa yang istimewa tentang mereka.';

  @override
  String get beatTaskCaption =>
      'Ceritakan apa yang wira inginkan dan mengapa dia berangkat.';

  @override
  String get beatProblemCaption =>
      'Letakkan sesuatu di jalannya. Biarkan seketika nampak seolah-olah tidak akan berjaya.';

  @override
  String get beatEndingCaption =>
      'Bawa cerita sampai ke penghujung. Jangan tergesa-gesa, kanak-kanak paling ingat pengakhiran.';

  @override
  String get narrNoEmbedder => 'model petunjuk tidak termasuk dalam versi ini';

  @override
  String get narrGenericFallback =>
      'Pek belum ada apa-apa untuk ini, ini petunjuk umum:';

  @override
  String get narrNotComposed => 'Dongeng ini sudah tidak tersusun lagi.';

  @override
  String get narrComposeNew => 'Susun yang baharu';

  @override
  String narrTitle(int i, int n) {
    return 'Anda bercerita — $i daripada $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Cara menyambung: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Apa yang sedang berlaku? (pilihan, boleh didiktekan)';

  @override
  String get narrHintNote =>
      'Petunjuk, jangan disebut kuat-kuat, jadikan sahaja titik tolak.';

  @override
  String get narrHintGeneric => 'umum';

  @override
  String get narrHintMotif => 'untuk motif';

  @override
  String get narrSoundsNote => 'Bunyi, mainkan apabila sesuai dengan cerita.';

  @override
  String get narrMoodTense => 'tegang';

  @override
  String get narrMoodCalm => 'tenang';

  @override
  String get narrSearching => 'Mencari…';

  @override
  String get narrHint => 'Beri petunjuk';

  @override
  String get narrAnother => 'Satu lagi';

  @override
  String get back => 'Kembali';

  @override
  String get narrEnd => 'Tamat';

  @override
  String get narrNext => 'Seterusnya →';

  @override
  String get narrGoodNight => 'Selamat malam.';

  @override
  String get narrGoodNightBody =>
      'Gambar penutup dan simpanan ke Perpustakaan belum dapat kami buat. Dongeng ini tidak ke mana-mana, kekal antara kamu berdua.';

  @override
  String get close => 'Tutup';

  @override
  String get settingsRate => 'Nilaikan apl';

  @override
  String get artExact => 'ilustrasi · untuk motif ini';

  @override
  String get artSimilar => 'ilustrasi · babak serupa';

  @override
  String get artCard => 'kad motif · kami belum ada babak untuk langkah ini';

  @override
  String get packDownloadFailed => 'Dongeng tidak dapat dimuat turun.';

  @override
  String get packPartUnavailable => 'Bahagian ini tidak boleh dibeli sekarang.';

  @override
  String get packPurchasePending =>
      'Pembelian menunggu kelulusan. Bahagian akan dimuat turun selepas diluluskan.';

  @override
  String get packPurchaseFailed => 'Pembelian tidak berjaya.';

  @override
  String get packScenesFailed => 'Gambar tidak dapat dimuat turun.';

  @override
  String get packNoDownloads => 'Muat turun tidak tersedia di sini.';

  @override
  String get packOffline =>
      'Tiada sambungan internet, cuba lagi apabila ada isyarat.';

  @override
  String get restoreNone => 'Tiada pembelian pada akaun ini.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bahagian dipulihkan. Anda boleh memuat turunnya dari planet.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Pembelian tidak dapat dipulihkan, cuba lagi apabila ada isyarat.';

  @override
  String get storageTitle => 'Dongeng yang dimuat turun';

  @override
  String get storageEmpty =>
      'Belum ada, dongeng lain dimuat turun dari planet.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pek',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Babak $iso';
  }

  @override
  String get storageFree => 'percuma';

  @override
  String get storageBought => 'dibeli';

  @override
  String get storageDelete => 'Padam';

  @override
  String storageScenesSubtitle(String size) {
    return 'Satu gambar untuk setiap langkah bercerita · $size · percuma';
  }

  @override
  String get storageDownload => 'Muat turun';

  @override
  String get storageNothingFreed => 'Semuanya digunakan dalam 30 hari lepas.';

  @override
  String storageFreed(String size) {
    return '$size dibebaskan.';
  }

  @override
  String get storageFreeUp => 'Bebaskan ruang (tidak digunakan 30 hari)';

  @override
  String get storageRestoring => 'Memulihkan pembelian…';

  @override
  String get storageRestore => 'Pulihkan pembelian';

  @override
  String get decimalSeparator => '.';
}
