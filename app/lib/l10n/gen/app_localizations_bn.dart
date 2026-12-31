// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'গ্রহটা লোড করা গেল না।';

  @override
  String get globeLoading => 'গ্রহটা তৈরি করছি…';

  @override
  String get globeTitle => 'গল্পটা কোথা থেকে আসবে?';

  @override
  String get globeDownloadedTooltip => 'নামানো গল্প';

  @override
  String get globeHintFar =>
      'গ্রহটা ঘোরাও বা কোনো দেশে চাপ দাও। সবুজ দেশগুলোর গল্প আমাদের সংগ্রহে আছে, ধূসরগুলোর এখনো নেই।';

  @override
  String get globeHintNear =>
      'কোনো দেশ বা স্থাপনায় চাপ দাও। সবুজ দেশগুলোর গল্প আমাদের সংগ্রহে আছে, ধূসরগুলোর এখনো নেই।';

  @override
  String get globeWhole => 'পুরো গ্রহ';

  @override
  String get globeZoomIn => 'কাছে আনো';

  @override
  String get globeZoomOut => 'দূরে সরাও';

  @override
  String globeZoomInto(String region) {
    return '$region কাছে আনো →';
  }

  @override
  String get globeTellHere => 'এখান থেকে গল্প বলো';

  @override
  String globeTellFrom(String from) {
    return '$from থেকে গল্প বলো →';
  }

  @override
  String get globeOpenSea => 'খোলা সমুদ্র';

  @override
  String globeRegionCount(int n) {
    return 'একসঙ্গে $nটি দেশ। কাছে এনে একটি বেছে নাও।';
  }

  @override
  String get globeTurnToCountry => 'গ্রহটা কোনো একটা দেশের দিকে ঘোরাও।';

  @override
  String get globeNothingHere => 'এখান থেকে আমাদের এখনো কোনো গল্প নেই।';

  @override
  String get globeSpin => 'ঘোরাও';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'প্যাক থেকে $nটি উপাদান',
      one: 'প্যাক থেকে $nটি উপাদান',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + প্যাক থেকে $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifsটি উপাদান',
      one: '$motifsটি উপাদান',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$talesটি গল্প থেকে',
      one: '$talesটি গল্প থেকে',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'স্টোরের অপেক্ষায়…';

  @override
  String offerDownloading(int percent) {
    return 'গল্প নামানো হচ্ছে… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি গল্প',
      one: '$nটি গল্প',
    );
    return '$name কেনো: $_temp0, দাম $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি গল্প',
      one: '$nটি গল্প',
    );
    return '$name নামাও: $_temp0 বিনামূল্যে ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি গল্প',
      one: '$nটি গল্প',
    );
    return '$name নামাও: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name নামাও';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি গল্প',
      one: '$nটি গল্প',
    );
    return 'এখান থেকে $region প্যাকের জন্য $_temp0 তৈরি করছি।';
  }

  @override
  String talesFreeCount(int n) {
    return '$nটি বিনামূল্যে';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range অংশগুলোতে $nটি',
      one: '$region $range অংশে $nটি',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি গল্প',
      one: '$nটি গল্প',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি গল্প',
      one: '$nটি গল্প',
    );
    return '$_temp0 বিনামূল্যে';
  }

  @override
  String talesYouHave(int n) {
    return 'তোমার কাছে $nটি';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'আরও $nটি আসছে',
      one: 'আরও $nটি আসছে',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'গল্পে কে কে থাকবে?';

  @override
  String get castCaption =>
      'কার্ডে চাপ দিলে অন্য চরিত্র আসবে। কার্ড মুছতে ক্রস চাপো। সুর ও শব্দ সবসময় দেশের প্যাক থেকে তৈরি থাকে, শুধু চরিত্রের ছবি মাঝে মাঝে একটু পরে আঁকা হয়।';

  @override
  String get castAdd => 'চরিত্র যোগ করো';

  @override
  String get castCount => 'চরিত্র: ';

  @override
  String get castShuffleAll => 'সব মেশাও';

  @override
  String get next => 'এগিয়ে চলো →';

  @override
  String get shuffle => 'মেশাও';

  @override
  String get motifTaskTitle => 'কোন কাজ?';

  @override
  String get motifProblemTitle => 'কোন সমস্যা?';

  @override
  String get motifEndingTitle => 'কেমন সমাপ্তি?';

  @override
  String get motifTaskCaption => 'কার্ডে চাপ দিয়ে নায়কের কাজ বেছে নাও।';

  @override
  String get motifProblemCaption =>
      'কার্ডে চাপ দিয়ে একটি বাধা বা খলনায়ক বেছে নাও।';

  @override
  String get motifEndingCaption =>
      'কার্ডে চাপ দিয়ে একটি সুখের সমাপ্তি বেছে নাও।';

  @override
  String get outlineTitle => 'রূপরেখা';

  @override
  String get outlineSummary => 'সংক্ষেপে গল্প';

  @override
  String get outlineCharacters => 'চরিত্র';

  @override
  String get outlineTask => 'কাজ';

  @override
  String get outlineProblem => 'সমস্যা';

  @override
  String get outlineEnding => 'শেষ';

  @override
  String get outlineAgain => 'আবার';

  @override
  String get outlineTell => 'আমি বলছি →';

  @override
  String get outlineHero => 'নায়ক';

  @override
  String get beatCastTitle => 'গল্পে কারা আছে';

  @override
  String get beatTaskTitle => 'নায়ক কী করার সংকল্প করল';

  @override
  String get beatProblemTitle => 'পথে কী বাধা এল';

  @override
  String get beatEndingTitle => 'শেষে কী হল';

  @override
  String get beatCastCaption =>
      'চরিত্রদের পরিচয় দাও: তারা কোথায়, দেখতে কেমন, তাদের বিশেষত্ব কী।';

  @override
  String get beatTaskCaption => 'বলো নায়ক কী চায় এবং কেন সে বেরিয়ে পড়ল।';

  @override
  String get beatProblemCaption =>
      'তার পথে কিছু একটা দাঁড় করাও। কিছুক্ষণ মনে হোক যে কাজটা হবে না।';

  @override
  String get beatEndingCaption =>
      'গল্পটা শেষ পর্যন্ত নিয়ে যাও। তাড়াহুড়ো কোরো না, শিশুরা সমাপ্তিটাই সবচেয়ে বেশি মনে রাখে।';

  @override
  String get narrNoEmbedder => 'এই সংস্করণে ইঙ্গিতের মডেল নেই।';

  @override
  String get narrGenericFallback =>
      'এর জন্য প্যাকে এখনো কিছু নেই, একটি সাধারণ ইঙ্গিত:';

  @override
  String get narrNotComposed => 'এই গল্পটা আর সাজানো নেই।';

  @override
  String get narrComposeNew => 'নতুন সাজাও';

  @override
  String narrTitle(int i, int n) {
    return 'তুমি বলছ — $n-এর মধ্যে $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'কীভাবে এগোবে: $bridge';
  }

  @override
  String get narrWhatsHappening => 'এখন কী ঘটছে? (ঐচ্ছিক, বলে লেখানো যায়)';

  @override
  String get narrHintNote =>
      'ইঙ্গিত, এটা জোরে বোলো না, শুধু এখান থেকে শুরু করো।';

  @override
  String get narrHintGeneric => 'সাধারণ';

  @override
  String get narrHintMotif => 'উপাদানের জন্য';

  @override
  String get narrSoundsNote => 'শব্দ, গল্পে মানালে চালাও।';

  @override
  String get narrMoodTense => 'উত্তেজনা';

  @override
  String get narrMoodCalm => 'শান্ত';

  @override
  String get narrSearching => 'খুঁজছি…';

  @override
  String get narrHint => 'ইঙ্গিত দাও';

  @override
  String get narrAnother => 'আরেকটা';

  @override
  String get back => 'পিছনে';

  @override
  String get narrEnd => 'শেষ';

  @override
  String get narrNext => 'পরের →';

  @override
  String get narrGoodNight => 'শুভরাত্রি।';

  @override
  String get narrGoodNightBody =>
      'শেষের ছবি আঁকা বা লাইব্রেরিতে রাখা আমরা এখনো পারি না, এই গল্প কোথাও যায় না, শুধু তোমাদের মধ্যেই থাকে।';

  @override
  String get close => 'বন্ধ করো';

  @override
  String get settingsRate => 'অ্যাপটি রেট করুন';

  @override
  String get artExact => 'চিত্র · এই উপাদানের জন্য';

  @override
  String get artSimilar => 'চিত্র · অনুরূপ দৃশ্য';

  @override
  String get artCard => 'উপাদানের কার্ড · এই ধাপের জন্য এখনো দৃশ্য নেই';

  @override
  String get packDownloadFailed => 'গল্পগুলো নামানো গেল না।';

  @override
  String get packPartUnavailable => 'এই অংশটি এখন কেনা যাচ্ছে না।';

  @override
  String get packPurchasePending =>
      'কেনাকাটা অনুমোদনের অপেক্ষায় আছে। অনুমোদন হলে অংশটি নামবে।';

  @override
  String get packPurchaseFailed => 'কেনাকাটা হয়নি।';

  @override
  String get packScenesFailed => 'ছবিগুলো নামানো গেল না।';

  @override
  String get packNoDownloads => 'এখানে নামানো সম্ভব নয়।';

  @override
  String get packOffline => 'ইন্টারনেট নেই, সিগন্যাল এলে আবার চেষ্টা করো।';

  @override
  String get restoreNone => 'এই অ্যাকাউন্টে কোনো কেনাকাটা নেই।';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি অংশ ফিরে পাওয়া গেছে। গ্রহ থেকে নামিয়ে নাও।',
      one: '$nটি অংশ ফিরে পাওয়া গেছে। গ্রহ থেকে নামিয়ে নাও।',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'কেনাকাটা ফিরে পাওয়া গেল না, সিগন্যাল এলে আবার চেষ্টা করো।';

  @override
  String get storageTitle => 'নামানো গল্প';

  @override
  String get storageEmpty => 'এখনো কিছু নেই, আরও গল্প গ্রহ থেকে নামানো হবে।';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি প্যাক',
      one: '$nটি প্যাক',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso দৃশ্য';
  }

  @override
  String get storageFree => 'বিনামূল্যে';

  @override
  String get storageBought => 'কেনা';

  @override
  String get storageDelete => 'মুছো';

  @override
  String storageScenesSubtitle(String size) {
    return 'বলার প্রতিটি ধাপের জন্য একটি ছবি · $size · টি বিনামূল্যে';
  }

  @override
  String get storageDownload => 'নামাও';

  @override
  String get storageNothingFreed => 'শেষ ৩০ দিনে সবকিছুই ব্যবহার হয়েছে।';

  @override
  String storageFreed(String size) {
    return '$size খালি হয়েছে।';
  }

  @override
  String get storageFreeUp => 'জায়গা খালি করো (৩০ দিন ব্যবহার হয়নি)';

  @override
  String get storageRestoring => 'কেনাকাটা ফিরিয়ে আনা হচ্ছে…';

  @override
  String get storageRestore => 'কেনাকাটা ফিরিয়ে আনো';

  @override
  String get decimalSeparator => '.';
}
