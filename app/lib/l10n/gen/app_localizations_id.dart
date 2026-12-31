// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planet tidak dapat dimuat.';

  @override
  String get globeLoading => 'Menyiapkan planet…';

  @override
  String get globeTitle => 'Dongengnya dari mana?';

  @override
  String get globeDownloadedTooltip => 'Dongeng yang diunduh';

  @override
  String get globeHintFar =>
      'Putar planet atau ketuk sebuah negara. Negara hijau sudah punya dongeng dari koleksi kami, yang abu-abu belum.';

  @override
  String get globeHintNear =>
      'Ketuk sebuah negara atau bangunan. Negara hijau sudah punya dongeng dari koleksi kami, yang abu-abu belum.';

  @override
  String get globeWhole => 'Seluruh planet';

  @override
  String get globeZoomIn => 'Perbesar';

  @override
  String get globeZoomOut => 'Perkecil';

  @override
  String globeZoomInto(String region) {
    return 'Perbesar $region →';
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
    return '$n negara bersama. Perbesar dan pilih salah satu.';
  }

  @override
  String get globeTurnToCountry => 'Putar planet ke suatu negara.';

  @override
  String get globeNothingHere => 'Dari sini kami belum punya dongeng.';

  @override
  String get globeSpin => 'Putar';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n motif dari paket',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n dari paket';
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
      other: 'dari $tales dongeng',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Menunggu toko…';

  @override
  String offerDownloading(int percent) {
    return 'Mengunduh dongeng… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Beli $name: $_temp0 seharga $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Unduh $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Unduh $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Unduh $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dongeng',
    );
    return 'Kami menyiapkan $_temp0 dari sini untuk paket $region.';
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
      other: '$n di bagian $region $range',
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
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'kamu punya $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lagi sedang disiapkan',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Siapa saja yang ada dalam dongeng?';

  @override
  String get castCaption =>
      'Ketuk kartu untuk mendapat tokoh lain. Hapus kartu dengan tanda silang. Musik dan suara selalu sudah siap dari paket negara; hanya gambar tokoh yang kadang digambar sedikit lebih lambat.';

  @override
  String get castAdd => 'Tambah tokoh';

  @override
  String get castCount => 'Pemeran: ';

  @override
  String get castShuffleAll => 'Acak semua';

  @override
  String get next => 'Lanjut →';

  @override
  String get shuffle => 'Acak';

  @override
  String get motifTaskTitle => 'Tugas apa?';

  @override
  String get motifProblemTitle => 'Masalah apa?';

  @override
  String get motifEndingTitle => 'Akhir seperti apa?';

  @override
  String get motifTaskCaption =>
      'Ketuk kartu untuk memilih tugas sang pahlawan.';

  @override
  String get motifProblemCaption =>
      'Ketuk kartu untuk memilih rintangan atau tokoh jahat.';

  @override
  String get motifEndingCaption =>
      'Ketuk kartu untuk memilih akhir yang bahagia.';

  @override
  String get outlineTitle => 'Kerangka';

  @override
  String get outlineSummary => 'Dongeng secara singkat';

  @override
  String get outlineCharacters => 'Tokoh';

  @override
  String get outlineTask => 'Tugas';

  @override
  String get outlineProblem => 'Masalah';

  @override
  String get outlineEnding => 'Tamat';

  @override
  String get outlineAgain => 'Ulangi';

  @override
  String get outlineTell => 'Aku bercerita →';

  @override
  String get outlineHero => 'Sang pahlawan';

  @override
  String get beatCastTitle => 'Siapa yang ada';

  @override
  String get beatTaskTitle => 'Apa yang dicita-citakan sang pahlawan';

  @override
  String get beatProblemTitle => 'Apa yang menghalangi jalannya';

  @override
  String get beatEndingTitle => 'Bagaimana akhirnya';

  @override
  String get beatCastCaption =>
      'Perkenalkan para tokoh: di mana mereka, seperti apa rupanya, apa yang istimewa dari mereka.';

  @override
  String get beatTaskCaption =>
      'Ceritakan apa yang diinginkan sang pahlawan dan mengapa ia berangkat.';

  @override
  String get beatProblemCaption =>
      'Letakkan sesuatu di jalannya. Biarkan sesaat tampak seolah tak akan berhasil.';

  @override
  String get beatEndingCaption =>
      'Antarkan cerita sampai akhir. Jangan terburu-buru, akhir cerita paling diingat anak.';

  @override
  String get narrNoEmbedder => 'model petunjuk tidak termasuk dalam versi ini';

  @override
  String get narrGenericFallback =>
      'Paket belum punya apa pun untuk ini, ini petunjuk umum:';

  @override
  String get narrNotComposed => 'Dongeng ini sudah tidak tersusun lagi.';

  @override
  String get narrComposeNew => 'Susun yang baru';

  @override
  String narrTitle(int i, int n) {
    return 'Kamu bercerita — $i dari $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Cara menyambung: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Apa yang sedang terjadi? (opsional, bisa didiktekan)';

  @override
  String get narrHintNote =>
      'Petunjuk, jangan diucapkan keras-keras, jadikan saja pijakan.';

  @override
  String get narrHintGeneric => 'umum';

  @override
  String get narrHintMotif => 'untuk motif';

  @override
  String get narrSoundsNote => 'Suara, putar saat cocok dengan ceritanya.';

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
  String get narrNext => 'Lanjut →';

  @override
  String get narrGoodNight => 'Selamat malam.';

  @override
  String get narrGoodNightBody =>
      'Gambar penutup dan penyimpanan ke Perpustakaan belum bisa kami buat. Dongeng ini tidak ke mana-mana, tetap di antara kalian.';

  @override
  String get close => 'Tutup';

  @override
  String get settingsRate => 'Beri nilai aplikasi';

  @override
  String get artExact => 'ilustrasi · untuk motif ini';

  @override
  String get artSimilar => 'ilustrasi · adegan serupa';

  @override
  String get artCard =>
      'kartu motif · kami belum punya adegan untuk langkah ini';

  @override
  String get packDownloadFailed => 'Dongeng tidak dapat diunduh.';

  @override
  String get packPartUnavailable => 'Bagian ini tidak dapat dibeli sekarang.';

  @override
  String get packPurchasePending =>
      'Pembelian menunggu persetujuan. Bagian akan diunduh setelah disetujui.';

  @override
  String get packPurchaseFailed => 'Pembelian tidak berhasil.';

  @override
  String get packScenesFailed => 'Gambar tidak dapat diunduh.';

  @override
  String get packNoDownloads => 'Unduhan tidak tersedia di sini.';

  @override
  String get packOffline =>
      'Tidak ada koneksi internet, coba lagi saat sinyal tersedia.';

  @override
  String get restoreNone => 'Tidak ada pembelian di akun ini.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bagian dipulihkan. Kamu bisa mengunduhnya dari planet.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Pembelian tidak dapat dipulihkan, coba lagi saat sinyal tersedia.';

  @override
  String get storageTitle => 'Dongeng yang diunduh';

  @override
  String get storageEmpty => 'Belum ada, dongeng lain diunduh dari planet.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n paket',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Adegan $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'dibeli';

  @override
  String get storageDelete => 'Hapus';

  @override
  String storageScenesSubtitle(String size) {
    return 'Satu gambar untuk setiap langkah bercerita · $size · gratis';
  }

  @override
  String get storageDownload => 'Unduh';

  @override
  String get storageNothingFreed => 'Semuanya dipakai dalam 30 hari terakhir.';

  @override
  String storageFreed(String size) {
    return '$size dibebaskan.';
  }

  @override
  String get storageFreeUp => 'Bebaskan ruang (tidak dipakai 30 hari)';

  @override
  String get storageRestoring => 'Memulihkan pembelian…';

  @override
  String get storageRestore => 'Pulihkan pembelian';

  @override
  String get decimalSeparator => ',';
}
