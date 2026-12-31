// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'تعذّر تحميل الكوكب.';

  @override
  String get globeLoading => 'أجهّز الكوكب…';

  @override
  String get globeTitle => 'من أين ستأتي الحكاية؟';

  @override
  String get globeDownloadedTooltip => 'الحكايات المنزَّلة';

  @override
  String get globeHintFar =>
      'أدِر الكوكب أو المس بلدًا. البلدان الخضراء لديها حكايات من مجموعتنا، والرمادية ليس بعد.';

  @override
  String get globeHintNear =>
      'المس بلدًا أو معلمًا. البلدان الخضراء لديها حكايات من مجموعتنا، والرمادية ليس بعد.';

  @override
  String get globeWhole => 'الكوكب كله';

  @override
  String get globeZoomIn => 'تقريب';

  @override
  String get globeZoomOut => 'تبعيد';

  @override
  String globeZoomInto(String region) {
    return 'قرّب على $region ←';
  }

  @override
  String get globeTellHere => 'احكِ حكاية من هنا';

  @override
  String globeTellFrom(String from) {
    return 'احكِ حكاية من $from ←';
  }

  @override
  String get globeOpenSea => 'البحر المفتوح';

  @override
  String globeRegionCount(int n) {
    return '$n بلدًا معًا. قرّب واختر واحدًا منها.';
  }

  @override
  String get globeTurnToCountry => 'أدِر الكوكب نحو بلد ما.';

  @override
  String get globeNothingHere => 'ليست لدينا حكايات من هنا بعد.';

  @override
  String get globeSpin => 'أدِر';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n فكرة من الحزمة',
      many: '$n فكرة من الحزمة',
      few: '$n أفكار من الحزمة',
      two: 'فكرتان من الحزمة',
      one: 'فكرة واحدة من الحزمة',
      zero: 'لا أفكار من الحزمة',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n من الحزمة';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs فكرة',
      many: '$motifs فكرة',
      few: '$motifs أفكار',
      two: 'فكرتان',
      one: 'فكرة واحدة',
      zero: 'لا أفكار',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'من $tales حكاية',
      many: 'من $tales حكاية',
      few: 'من $tales حكايات',
      two: 'من حكايتين',
      one: 'من حكاية واحدة',
      zero: 'من لا حكايات',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'بانتظار المتجر…';

  @override
  String offerDownloading(int percent) {
    return 'جارٍ تنزيل الحكايات… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حكاية',
      many: '$n حكاية',
      few: '$n حكايات',
      two: 'حكايتان',
      one: 'حكاية واحدة',
      zero: 'لا حكايات',
    );
    return 'اشترِ $name: $_temp0 بسعر $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حكاية',
      many: '$n حكاية',
      few: '$n حكايات',
      two: 'حكايتان',
      one: 'حكاية واحدة',
      zero: 'لا حكايات',
    );
    return 'نزّل $name: $_temp0 مجانًا ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حكاية',
      many: '$n حكاية',
      few: '$n حكايات',
      two: 'حكايتان',
      one: 'حكاية واحدة',
      zero: 'لا حكايات',
    );
    return 'نزّل $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'نزّل $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حكاية',
      many: '$n حكاية',
      few: '$n حكايات',
      two: 'حكايتين',
      one: 'حكاية واحدة',
      zero: 'لا حكايات',
    );
    return 'نجهّز من هنا $_temp0 لحزمة $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n مجانًا';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n في الأجزاء $region $range',
      one: '$n في الجزء $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حكاية',
      many: '$n حكاية',
      few: '$n حكايات',
      two: 'حكايتان',
      one: 'حكاية واحدة',
      zero: 'لا حكايات',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حكاية',
      many: '$n حكاية',
      few: '$n حكايات',
      two: 'حكايتان',
      one: 'حكاية واحدة',
      zero: 'لا حكايات',
    );
    return '$_temp0 مجانًا';
  }

  @override
  String talesYouHave(int n) {
    return 'لديك $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'نجهّز $n حكاية أخرى',
      many: 'نجهّز $n حكاية أخرى',
      few: 'نجهّز $n حكايات أخرى',
      two: 'نجهّز حكايتين أخريين',
      one: 'نجهّز حكاية أخرى',
      zero: 'لا شيء آخر قادم',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'من سيكون في الحكاية؟';

  @override
  String get castCaption =>
      'المس بطاقة لتحصل على شخصية أخرى، واحذف البطاقة بالعلامة ×. الموسيقى والأصوات جاهزة دائمًا من حزمة البلد، أما صورة الشخصية فقد تُرسم بعد لحظة.';

  @override
  String get castAdd => 'أضف شخصية';

  @override
  String get castCount => 'الشخصيات: ';

  @override
  String get castShuffleAll => 'اخلط الكل';

  @override
  String get next => 'متابعة ←';

  @override
  String get shuffle => 'اخلط';

  @override
  String get motifTaskTitle => 'أي مهمة؟';

  @override
  String get motifProblemTitle => 'أي مشكلة؟';

  @override
  String get motifEndingTitle => 'أي خاتمة؟';

  @override
  String get motifTaskCaption => 'المس بطاقة لتختار مهمة البطل.';

  @override
  String get motifProblemCaption => 'المس بطاقة لتختار عقبة أو شريرًا.';

  @override
  String get motifEndingCaption => 'المس بطاقة لتختار نهاية سعيدة.';

  @override
  String get outlineTitle => 'المخطط';

  @override
  String get outlineSummary => 'الحكاية باختصار';

  @override
  String get outlineCharacters => 'الشخصيات';

  @override
  String get outlineTask => 'المهمة';

  @override
  String get outlineProblem => 'المشكلة';

  @override
  String get outlineEnding => 'النهاية';

  @override
  String get outlineAgain => 'من جديد';

  @override
  String get outlineTell => 'سأحكي ←';

  @override
  String get outlineHero => 'البطل';

  @override
  String get beatCastTitle => 'من في الحكاية';

  @override
  String get beatTaskTitle => 'ما الذي عزم عليه البطل';

  @override
  String get beatProblemTitle => 'ما الذي وقف في طريقه';

  @override
  String get beatEndingTitle => 'كيف انتهت';

  @override
  String get beatCastCaption =>
      'عرّف بالشخصيات: أين هم، وكيف يبدون، وما الذي يميّزهم.';

  @override
  String get beatTaskCaption => 'قل ما يريده البطل ولماذا انطلق من أجله.';

  @override
  String get beatProblemCaption =>
      'ضع شيئًا في طريقه، وليبدُ لبعض الوقت أن الأمر لن ينجح.';

  @override
  String get beatEndingCaption =>
      'وصِل الحكاية إلى نهايتها ولا تستعجل، فالطفل يتذكّر النهاية أكثر من أي شيء.';

  @override
  String get narrNoEmbedder => 'نموذج التلميحات غير موجود في هذا الإصدار';

  @override
  String get narrGenericFallback =>
      'لا شيء من الحزمة لهذا بعد، إليك تلميحًا عامًا:';

  @override
  String get narrNotComposed => 'لم تعد هذه الحكاية مركّبة.';

  @override
  String get narrComposeNew => 'ركّب حكاية جديدة';

  @override
  String narrTitle(int i, int n) {
    return 'أنت تحكي — $i من $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'كيف تتابع: $bridge';
  }

  @override
  String get narrWhatsHappening => 'ماذا يحدث الآن؟ (اختياري، ويمكنك الإملاء)';

  @override
  String get narrHintNote => 'تلميح، لا تقله بصوت عالٍ، بل انطلق منه.';

  @override
  String get narrHintGeneric => 'عام';

  @override
  String get narrHintMotif => 'للفكرة';

  @override
  String get narrSoundsNote => 'الأصوات، شغّلها عندما تناسب الحكاية.';

  @override
  String get narrMoodTense => 'توتر';

  @override
  String get narrMoodCalm => 'هدوء';

  @override
  String get narrSearching => 'أبحث…';

  @override
  String get narrHint => 'ساعدني';

  @override
  String get narrAnother => 'واحد آخر';

  @override
  String get back => 'رجوع';

  @override
  String get narrEnd => 'النهاية';

  @override
  String get narrNext => 'التالي ←';

  @override
  String get narrGoodNight => 'تصبح على خير.';

  @override
  String get narrGoodNightBody =>
      'لا نستطيع بعد رسم صورة ختامية أو الحفظ في المكتبة، فهذه الحكاية لا تذهب إلى أي مكان، بل تبقى بينكما.';

  @override
  String get close => 'إغلاق';

  @override
  String get settingsRate => 'قيّم التطبيق';

  @override
  String get artExact => 'رسم توضيحي · لهذه الفكرة';

  @override
  String get artSimilar => 'رسم توضيحي · مشهد مشابه';

  @override
  String get artCard => 'بطاقة الفكرة · لا يوجد لدينا مشهد لهذه الخطوة بعد';

  @override
  String get packDownloadFailed => 'تعذّر تنزيل الحكايات.';

  @override
  String get packPartUnavailable => 'لا يمكن شراء هذا الجزء الآن.';

  @override
  String get packPurchasePending =>
      'عملية الشراء بانتظار الموافقة. سيُنزَّل الجزء بعد اكتمالها.';

  @override
  String get packPurchaseFailed => 'لم تتم عملية الشراء.';

  @override
  String get packScenesFailed => 'تعذّر تنزيل الصور.';

  @override
  String get packNoDownloads => 'التنزيل غير متاح هنا.';

  @override
  String get packOffline =>
      'لا يوجد اتصال بالإنترنت، جرّب مرة أخرى عندما تكون الإشارة متاحة.';

  @override
  String get restoreNone => 'لا توجد مشتريات في هذا الحساب.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'استُعيد $n جزء. يمكنك تنزيلها من الكوكب.',
      many: 'استُعيد $n جزءًا. يمكنك تنزيلها من الكوكب.',
      few: 'استُعيدت $n أجزاء. يمكنك تنزيلها من الكوكب.',
      two: 'استُعيد جزءان. يمكنك تنزيلهما من الكوكب.',
      one: 'استُعيد جزء واحد. يمكنك تنزيله من الكوكب.',
      zero: 'لم تُستعد أجزاء.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'تعذّرت استعادة المشتريات، جرّب مرة أخرى عندما تكون الإشارة متاحة.';

  @override
  String get storageTitle => 'الحكايات المنزَّلة';

  @override
  String get storageEmpty => 'لا شيء بعد، ستُنزَّل مزيد من الحكايات من الكوكب.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حزمة',
      many: '$n حزمة',
      few: '$n حزم',
      two: 'حزمتان',
      one: 'حزمة واحدة',
      zero: 'لا حزم',
    );
    return '$_temp0، $size';
  }

  @override
  String storageScenes(String iso) {
    return 'مشاهد $iso';
  }

  @override
  String get storageFree => 'مجانًا';

  @override
  String get storageBought => 'مشتراة';

  @override
  String get storageDelete => 'حذف';

  @override
  String storageScenesSubtitle(String size) {
    return 'صورة لكل خطوة من خطوات الحكاية · $size · مجانًا';
  }

  @override
  String get storageDownload => 'تنزيل';

  @override
  String get storageNothingFreed => 'استُخدم كل شيء خلال آخر 30 يومًا.';

  @override
  String storageFreed(String size) {
    return 'تم تحرير $size.';
  }

  @override
  String get storageFreeUp => 'تحرير مساحة (غير مستخدم منذ 30 يومًا)';

  @override
  String get storageRestoring => 'جارٍ استعادة المشتريات…';

  @override
  String get storageRestore => 'استعادة المشتريات';

  @override
  String get decimalSeparator => '.';
}
