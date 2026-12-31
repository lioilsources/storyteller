// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Không tải được hành tinh.';

  @override
  String get globeLoading => 'Đang chuẩn bị hành tinh…';

  @override
  String get globeTitle => 'Truyện sẽ đến từ đâu?';

  @override
  String get globeDownloadedTooltip => 'Truyện đã tải';

  @override
  String get globeHintFar =>
      'Xoay hành tinh hoặc chạm vào một quốc gia. Quốc gia màu xanh đã có truyện trong bộ sưu tập của chúng tôi, quốc gia màu xám thì chưa.';

  @override
  String get globeHintNear =>
      'Chạm vào một quốc gia hoặc công trình. Quốc gia màu xanh đã có truyện trong bộ sưu tập của chúng tôi, quốc gia màu xám thì chưa.';

  @override
  String get globeWhole => 'Toàn bộ hành tinh';

  @override
  String get globeZoomIn => 'Phóng to';

  @override
  String get globeZoomOut => 'Thu nhỏ';

  @override
  String globeZoomInto(String region) {
    return 'Phóng to $region →';
  }

  @override
  String get globeTellHere => 'Kể một truyện từ đây';

  @override
  String globeTellFrom(String from) {
    return 'Kể một truyện từ $from →';
  }

  @override
  String get globeOpenSea => 'Biển khơi';

  @override
  String globeRegionCount(int n) {
    return '$n quốc gia cùng nhau. Phóng to và chọn một nước.';
  }

  @override
  String get globeTurnToCountry => 'Xoay hành tinh về phía một quốc gia.';

  @override
  String get globeNothingHere => 'Chúng tôi chưa có truyện nào từ đây.';

  @override
  String get globeSpin => 'Xoay';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n mô-típ từ gói',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n từ gói';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs mô-típ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'từ $tales truyện',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Đang chờ cửa hàng…';

  @override
  String offerDownloading(int percent) {
    return 'Đang tải truyện… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n truyện',
    );
    return 'Mua $name: $_temp0 giá $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n truyện',
    );
    return 'Tải $name: $_temp0 miễn phí ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n truyện',
    );
    return 'Tải $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Tải $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n truyện',
    );
    return 'Chúng tôi đang chuẩn bị $_temp0 từ đây cho gói $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n miễn phí';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n trong phần $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n truyện',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n truyện',
    );
    return '$_temp0 miễn phí';
  }

  @override
  String talesYouHave(int n) {
    return 'bạn có $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'còn $n đang chuẩn bị',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Ai sẽ có trong truyện?';

  @override
  String get castCaption =>
      'Chạm vào thẻ để đổi nhân vật khác. Xóa thẻ bằng dấu x. Nhạc và âm thanh luôn có sẵn từ gói của quốc gia, chỉ có hình nhân vật đôi khi được vẽ muộn một chút.';

  @override
  String get castAdd => 'Thêm nhân vật';

  @override
  String get castCount => 'Dàn nhân vật: ';

  @override
  String get castShuffleAll => 'Xáo trộn tất cả';

  @override
  String get next => 'Tiếp tục →';

  @override
  String get shuffle => 'Xáo trộn';

  @override
  String get motifTaskTitle => 'Nhiệm vụ nào?';

  @override
  String get motifProblemTitle => 'Vấn đề nào?';

  @override
  String get motifEndingTitle => 'Kết thúc thế nào?';

  @override
  String get motifTaskCaption =>
      'Chạm vào thẻ để chọn nhiệm vụ cho nhân vật chính.';

  @override
  String get motifProblemCaption =>
      'Chạm vào thẻ để chọn chướng ngại hoặc kẻ xấu.';

  @override
  String get motifEndingCaption => 'Chạm vào thẻ để chọn một cái kết có hậu.';

  @override
  String get outlineTitle => 'Dàn ý';

  @override
  String get outlineSummary => 'Truyện trong một nốt nhạc';

  @override
  String get outlineCharacters => 'Nhân vật';

  @override
  String get outlineTask => 'Nhiệm vụ';

  @override
  String get outlineProblem => 'Vấn đề';

  @override
  String get outlineEnding => 'Hết';

  @override
  String get outlineAgain => 'Làm lại';

  @override
  String get outlineTell => 'Tôi kể →';

  @override
  String get outlineHero => 'Nhân vật chính';

  @override
  String get beatCastTitle => 'Ai có mặt trong truyện';

  @override
  String get beatTaskTitle => 'Nhân vật chính đã quyết tâm làm gì';

  @override
  String get beatProblemTitle => 'Điều gì cản đường';

  @override
  String get beatEndingTitle => 'Kết thúc ra sao';

  @override
  String get beatCastCaption =>
      'Giới thiệu các nhân vật: họ ở đâu, trông thế nào, có gì đặc biệt.';

  @override
  String get beatTaskCaption =>
      'Kể xem nhân vật chính muốn gì và vì sao lên đường.';

  @override
  String get beatProblemCaption =>
      'Đặt một điều gì đó trên đường đi của nhân vật. Cho có vẻ như một lúc là không thể làm được.';

  @override
  String get beatEndingCaption =>
      'Dẫn câu chuyện đến hồi kết. Đừng vội, trẻ nhớ phần kết nhất.';

  @override
  String get narrNoEmbedder => 'phiên bản này không có mô hình gợi ý';

  @override
  String get narrGenericFallback =>
      'Gói chưa có gì cho phần này, đây là một gợi ý chung:';

  @override
  String get narrNotComposed => 'Truyện này không còn được ghép nữa.';

  @override
  String get narrComposeNew => 'Ghép truyện mới';

  @override
  String narrTitle(int i, int n) {
    return 'Bạn đang kể — $i/$n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Cách nối tiếp: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Đang xảy ra chuyện gì? (không bắt buộc, có thể đọc cho máy chép)';

  @override
  String get narrHintNote =>
      'Gợi ý, đừng đọc to, chỉ lấy đó làm điểm xuất phát.';

  @override
  String get narrHintGeneric => 'chung';

  @override
  String get narrHintMotif => 'cho mô-típ';

  @override
  String get narrSoundsNote => 'Âm thanh, bật khi hợp với câu chuyện.';

  @override
  String get narrMoodTense => 'căng thẳng';

  @override
  String get narrMoodCalm => 'yên bình';

  @override
  String get narrSearching => 'Đang tìm…';

  @override
  String get narrHint => 'Gợi ý cho tôi';

  @override
  String get narrAnother => 'Thêm một cái nữa';

  @override
  String get back => 'Quay lại';

  @override
  String get narrEnd => 'Hết';

  @override
  String get narrNext => 'Tiếp →';

  @override
  String get narrGoodNight => 'Chúc ngủ ngon.';

  @override
  String get narrGoodNightBody =>
      'Chúng tôi chưa làm được hình ảnh kết thúc hay lưu vào Thư viện. Truyện này không đi đâu cả, nó ở lại giữa hai bạn.';

  @override
  String get close => 'Đóng';

  @override
  String get settingsRate => 'Đánh giá ứng dụng';

  @override
  String get artExact => 'minh họa · cho mô-típ này';

  @override
  String get artSimilar => 'minh họa · cảnh tương tự';

  @override
  String get artCard => 'thẻ mô-típ · chúng tôi chưa có cảnh cho bước này';

  @override
  String get packDownloadFailed => 'Không tải được truyện.';

  @override
  String get packPartUnavailable => 'Phần này hiện chưa thể mua.';

  @override
  String get packPurchasePending =>
      'Giao dịch mua đang chờ phê duyệt. Phần này sẽ được tải khi được duyệt.';

  @override
  String get packPurchaseFailed => 'Giao dịch mua không thành công.';

  @override
  String get packScenesFailed => 'Không tải được hình ảnh.';

  @override
  String get packNoDownloads => 'Không thể tải xuống ở đây.';

  @override
  String get packOffline =>
      'Không có kết nối internet, hãy thử lại khi có sóng.';

  @override
  String get restoreNone => 'Tài khoản này không có giao dịch mua nào.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Đã khôi phục $n phần. Bạn có thể tải xuống từ hành tinh.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Không khôi phục được giao dịch mua, hãy thử lại khi có sóng.';

  @override
  String get storageTitle => 'Truyện đã tải';

  @override
  String get storageEmpty =>
      'Chưa có gì, truyện khác sẽ được tải từ hành tinh.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gói',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Cảnh của $iso';
  }

  @override
  String get storageFree => 'miễn phí';

  @override
  String get storageBought => 'đã mua';

  @override
  String get storageDelete => 'Xóa';

  @override
  String storageScenesSubtitle(String size) {
    return 'Một hình cho mỗi bước của câu chuyện · $size · miễn phí';
  }

  @override
  String get storageDownload => 'Tải xuống';

  @override
  String get storageNothingFreed => 'Mọi thứ đều được dùng trong 30 ngày qua.';

  @override
  String storageFreed(String size) {
    return 'Đã giải phóng $size.';
  }

  @override
  String get storageFreeUp => 'Giải phóng dung lượng (30 ngày không dùng)';

  @override
  String get storageRestoring => 'Đang khôi phục giao dịch mua…';

  @override
  String get storageRestore => 'Khôi phục giao dịch mua';

  @override
  String get decimalSeparator => ',';
}
