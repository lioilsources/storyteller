// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'سیارہ لوڈ نہیں ہو سکا۔';

  @override
  String get globeLoading => 'سیارہ تیار کر رہا ہوں…';

  @override
  String get globeTitle => 'کہانی کہاں کی ہوگی؟';

  @override
  String get globeDownloadedTooltip => 'ڈاؤن لوڈ کی ہوئی کہانیاں';

  @override
  String get globeHintFar =>
      'سیارے کو گھمائیں یا کسی ملک کو چھوئیں۔ سبز ملکوں کی کہانیاں ہمارے ذخیرے میں ہیں، سرمئی ملکوں کی ابھی نہیں۔';

  @override
  String get globeHintNear =>
      'کسی ملک یا عمارت کو چھوئیں۔ سبز ملکوں کی کہانیاں ہمارے ذخیرے میں ہیں، سرمئی ملکوں کی ابھی نہیں۔';

  @override
  String get globeWhole => 'پورا سیارہ';

  @override
  String get globeZoomIn => 'قریب لائیں';

  @override
  String get globeZoomOut => 'دور کریں';

  @override
  String globeZoomInto(String region) {
    return '$region کو قریب لائیں ←';
  }

  @override
  String get globeTellHere => 'یہاں کی کہانی سنائیں';

  @override
  String globeTellFrom(String from) {
    return '$from کی کہانی سنائیں ←';
  }

  @override
  String get globeOpenSea => 'کھلا سمندر';

  @override
  String globeRegionCount(int n) {
    return '$n ملک اکٹھے۔ قریب لا کر ایک چنیں۔';
  }

  @override
  String get globeTurnToCountry => 'سیارے کو کسی ملک کی طرف گھمائیں۔';

  @override
  String get globeNothingHere => 'یہاں کی کوئی کہانی ابھی ہمارے پاس نہیں ہے۔';

  @override
  String get globeSpin => 'گھمائیں';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'پیک سے $n عناصر',
      one: 'پیک سے $n عنصر',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + پیک سے $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs عناصر',
      one: '$motifs عنصر',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales کہانیوں سے',
      one: '$tales کہانی سے',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'اسٹور کا انتظار…';

  @override
  String offerDownloading(int percent) {
    return 'کہانیاں ڈاؤن لوڈ ہو رہی ہیں… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n کہانیاں',
      one: '$n کہانی',
    );
    return '$name خریدیں: $_temp0، $price میں';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n کہانیاں',
      one: '$n کہانی',
    );
    return '$name ڈاؤن لوڈ کریں: $_temp0 مفت ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n کہانیاں',
      one: '$n کہانی',
    );
    return '$name ڈاؤن لوڈ کریں: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name ڈاؤن لوڈ کریں';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n کہانیاں',
      one: '$n کہانی',
    );
    return 'یہاں کی $_temp0 $region پیک کے لیے تیار کر رہے ہیں۔';
  }

  @override
  String talesFreeCount(int n) {
    return '$n مفت';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range حصوں میں $n',
      one: '$region $range حصے میں $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n کہانیاں',
      one: '$n کہانی',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n کہانیاں',
      one: '$n کہانی',
    );
    return '$_temp0 مفت';
  }

  @override
  String talesYouHave(int n) {
    return 'آپ کے پاس $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'مزید $n آ رہی ہیں',
      one: 'مزید $n آ رہی ہے',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'کہانی میں کون کون ہوگا؟';

  @override
  String get castCaption =>
      'دوسرے کردار کے لیے کارڈ کو چھوئیں۔ کارڈ ہٹانے کے لیے کراس دبائیں۔ موسیقی اور آوازیں ہمیشہ ملک کے پیک سے تیار ملتی ہیں، صرف کردار کی تصویر کبھی کبھی ذرا دیر سے بنتی ہے۔';

  @override
  String get castAdd => 'کردار شامل کریں';

  @override
  String get castCount => 'کردار: ';

  @override
  String get castShuffleAll => 'سب کو پھینٹیں';

  @override
  String get next => 'آگے بڑھیں ←';

  @override
  String get shuffle => 'پھینٹیں';

  @override
  String get motifTaskTitle => 'کون سا کام؟';

  @override
  String get motifProblemTitle => 'کون سا مسئلہ؟';

  @override
  String get motifEndingTitle => 'کیسا انجام؟';

  @override
  String get motifTaskCaption => 'ہیرو کا کام چننے کے لیے کارڈ کو چھوئیں۔';

  @override
  String get motifProblemCaption => 'رکاوٹ یا ولن چننے کے لیے کارڈ کو چھوئیں۔';

  @override
  String get motifEndingCaption => 'خوشگوار انجام چننے کے لیے کارڈ کو چھوئیں۔';

  @override
  String get outlineTitle => 'خاکہ';

  @override
  String get outlineSummary => 'مختصراً کہانی';

  @override
  String get outlineCharacters => 'کردار';

  @override
  String get outlineTask => 'کام';

  @override
  String get outlineProblem => 'مسئلہ';

  @override
  String get outlineEnding => 'ختم';

  @override
  String get outlineAgain => 'دوبارہ';

  @override
  String get outlineTell => 'میں سناتا ہوں ←';

  @override
  String get outlineHero => 'ہیرو';

  @override
  String get beatCastTitle => 'کہانی میں کون ہے';

  @override
  String get beatTaskTitle => 'ہیرو نے کیا ٹھانا';

  @override
  String get beatProblemTitle => 'راستے میں کیا رکاوٹ آئی';

  @override
  String get beatEndingTitle => 'انجام کیا ہوا';

  @override
  String get beatCastCaption =>
      'کرداروں کا تعارف کروائیں: وہ کہاں ہیں، کیسے دکھتے ہیں، ان میں خاص بات کیا ہے۔';

  @override
  String get beatTaskCaption => 'بتائیں کہ ہیرو کیا چاہتا ہے اور کیوں نکل پڑا۔';

  @override
  String get beatProblemCaption =>
      'اس کے راستے میں کچھ رکھ دیں۔ کچھ دیر یوں لگے کہ یہ نہیں ہو پائے گا۔';

  @override
  String get beatEndingCaption =>
      'کہانی کو انجام تک پہنچائیں۔ جلدی نہ کریں، بچہ انجام کو سب سے زیادہ یاد رکھتا ہے۔';

  @override
  String get narrNoEmbedder => 'اشارہ ماڈل اس ورژن میں شامل نہیں ہے۔';

  @override
  String get narrGenericFallback =>
      'اس کے لیے پیک میں ابھی کچھ نہیں ہے، ایک عمومی اشارہ:';

  @override
  String get narrNotComposed => 'یہ کہانی اب ترتیب میں نہیں ہے۔';

  @override
  String get narrComposeNew => 'نئی ترتیب دیں';

  @override
  String narrTitle(int i, int n) {
    return 'آپ سنا رہے ہیں — $n میں سے $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'کیسے جوڑیں: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'ابھی کیا ہو رہا ہے؟ (اختیاری، بول کر لکھوا سکتے ہیں)';

  @override
  String get narrHintNote =>
      'اشارہ، اسے بلند آواز سے نہ پڑھیں، بس یہیں سے آغاز کریں۔';

  @override
  String get narrHintGeneric => 'عمومی';

  @override
  String get narrHintMotif => 'عنصر کے لیے';

  @override
  String get narrSoundsNote => 'آوازیں، کہانی سے میل کھائیں تو چلائیں۔';

  @override
  String get narrMoodTense => 'تناؤ';

  @override
  String get narrMoodCalm => 'سکون';

  @override
  String get narrSearching => 'تلاش ہو رہی ہے…';

  @override
  String get narrHint => 'اشارہ دیں';

  @override
  String get narrAnother => 'ایک اور';

  @override
  String get back => 'پیچھے';

  @override
  String get narrEnd => 'ختم';

  @override
  String get narrNext => 'اگلا ←';

  @override
  String get narrGoodNight => 'شب بخیر۔';

  @override
  String get narrGoodNightBody =>
      'آخری تصویر بنانا اور لائبریری میں محفوظ کرنا ہم ابھی نہیں کر سکتے۔ یہ کہانی کہیں نہیں جاتی، آپ دونوں کے درمیان ہی رہتی ہے۔';

  @override
  String get close => 'بند کریں';

  @override
  String get settingsRate => 'ایپ کو ریٹ کریں';

  @override
  String get artExact => 'تصویر · اس عنصر کے لیے';

  @override
  String get artSimilar => 'تصویر · ملتا جلتا منظر';

  @override
  String get artCard => 'عنصر کارڈ · اس مرحلے کے لیے ابھی منظر نہیں ہے';

  @override
  String get packDownloadFailed => 'کہانیاں ڈاؤن لوڈ نہیں ہو سکیں۔';

  @override
  String get packPartUnavailable => 'یہ حصہ ابھی خریدا نہیں جا سکتا۔';

  @override
  String get packPurchasePending =>
      'خریداری منظوری کے انتظار میں ہے۔ منظور ہوتے ہی حصہ ڈاؤن لوڈ ہو جائے گا۔';

  @override
  String get packPurchaseFailed => 'خریداری مکمل نہیں ہوئی۔';

  @override
  String get packScenesFailed => 'تصاویر ڈاؤن لوڈ نہیں ہو سکیں۔';

  @override
  String get packNoDownloads => 'یہاں ڈاؤن لوڈ دستیاب نہیں ہے۔';

  @override
  String get packOffline => 'انٹرنیٹ نہیں ہے، سگنل آنے پر دوبارہ کوشش کریں۔';

  @override
  String get restoreNone => 'اس اکاؤنٹ میں کوئی خریداری نہیں ہے۔';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حصے بحال ہو گئے۔ آپ انہیں سیارے سے ڈاؤن لوڈ کر سکتے ہیں۔',
      one: '$n حصہ بحال ہو گیا۔ آپ اسے سیارے سے ڈاؤن لوڈ کر سکتے ہیں۔',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'خریداریاں بحال نہیں ہو سکیں، سگنل آنے پر دوبارہ کوشش کریں۔';

  @override
  String get storageTitle => 'ڈاؤن لوڈ کی ہوئی کہانیاں';

  @override
  String get storageEmpty =>
      'ابھی کچھ نہیں، مزید کہانیاں سیارے سے ڈاؤن لوڈ ہوں گی۔';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n پیک',
      one: '$n پیک',
    );
    return '$_temp0، $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso کے مناظر';
  }

  @override
  String get storageFree => 'مفت';

  @override
  String get storageBought => 'خریدی ہوئی';

  @override
  String get storageDelete => 'حذف کریں';

  @override
  String storageScenesSubtitle(String size) {
    return 'سنانے کے ہر مرحلے کے لیے ایک تصویر · $size · مفت';
  }

  @override
  String get storageDownload => 'ڈاؤن لوڈ کریں';

  @override
  String get storageNothingFreed => 'پچھلے 30 دنوں میں سب کچھ استعمال ہوا ہے۔';

  @override
  String storageFreed(String size) {
    return '$size خالی ہوئی۔';
  }

  @override
  String get storageFreeUp => 'جگہ خالی کریں (30 دن سے غیر استعمال شدہ)';

  @override
  String get storageRestoring => 'خریداریاں بحال ہو رہی ہیں…';

  @override
  String get storageRestore => 'خریداریاں بحال کریں';

  @override
  String get decimalSeparator => '.';
}
