// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'โหลดดาวเคราะห์ไม่สำเร็จ';

  @override
  String get globeLoading => 'กำลังเตรียมดาวเคราะห์…';

  @override
  String get globeTitle => 'นิทานจะมาจากที่ไหน';

  @override
  String get globeDownloadedTooltip => 'นิทานที่ดาวน์โหลดแล้ว';

  @override
  String get globeHintFar =>
      'หมุนดาวเคราะห์หรือแตะประเทศ ประเทศสีเขียวมีนิทานจากคลังของเราแล้ว ส่วนประเทศสีเทายังไม่มี';

  @override
  String get globeHintNear =>
      'แตะประเทศหรือสิ่งก่อสร้าง ประเทศสีเขียวมีนิทานจากคลังของเราแล้ว ส่วนประเทศสีเทายังไม่มี';

  @override
  String get globeWhole => 'ทั้งดาวเคราะห์';

  @override
  String get globeZoomIn => 'ซูมเข้า';

  @override
  String get globeZoomOut => 'ซูมออก';

  @override
  String globeZoomInto(String region) {
    return 'ซูมเข้า $region →';
  }

  @override
  String get globeTellHere => 'เล่านิทานจากที่นี่';

  @override
  String globeTellFrom(String from) {
    return 'เล่านิทานจาก $from →';
  }

  @override
  String get globeOpenSea => 'ทะเลหลวง';

  @override
  String globeRegionCount(int n) {
    return '$n ประเทศรวมกัน ซูมเข้าไปแล้วเลือกหนึ่งประเทศ';
  }

  @override
  String get globeTurnToCountry => 'หมุนดาวเคราะห์ไปที่ประเทศใดประเทศหนึ่ง';

  @override
  String get globeNothingHere => 'เรายังไม่มีนิทานจากที่นี่';

  @override
  String get globeSpin => 'หมุน';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n องค์ประกอบจากแพ็ก',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + จากแพ็ก $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs องค์ประกอบ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'จากนิทาน $tales เรื่อง',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'กำลังรอร้านค้า…';

  @override
  String offerDownloading(int percent) {
    return 'กำลังดาวน์โหลดนิทาน… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'นิทาน $n เรื่อง',
    );
    return 'ซื้อ $name: $_temp0 ราคา $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'นิทาน $n เรื่อง',
    );
    return 'ดาวน์โหลด $name: $_temp0 ฟรี ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'นิทาน $n เรื่อง',
    );
    return 'ดาวน์โหลด $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'ดาวน์โหลด $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n เรื่อง',
    );
    return 'เรากำลังเตรียมนิทาน $_temp0 จากที่นี่สำหรับแพ็ก $region';
  }

  @override
  String talesFreeCount(int n) {
    return 'ฟรี $n';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n ใน$region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'นิทาน $n เรื่อง',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'นิทาน $n เรื่อง',
    );
    return '$_temp0 ฟรี';
  }

  @override
  String talesYouHave(int n) {
    return 'คุณมี $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'อีก $n กำลังจะมา',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'ใครจะอยู่ในนิทานบ้าง?';

  @override
  String get castCaption =>
      'แตะการ์ดเพื่อเปลี่ยนตัวละคร ลบการ์ดด้วยเครื่องหมายกากบาท ดนตรีและเสียงพร้อมใช้จากแพ็กของประเทศเสมอ มีเพียงภาพตัวละครที่บางครั้งจะวาดเสร็จช้าไปเล็กน้อย';

  @override
  String get castAdd => 'เพิ่มตัวละคร';

  @override
  String get castCount => 'นักแสดง: ';

  @override
  String get castShuffleAll => 'สลับทั้งหมด';

  @override
  String get next => 'ต่อไป →';

  @override
  String get shuffle => 'สลับ';

  @override
  String get motifTaskTitle => 'ภารกิจอะไร';

  @override
  String get motifProblemTitle => 'ปัญหาอะไร';

  @override
  String get motifEndingTitle => 'ตอนจบแบบไหน';

  @override
  String get motifTaskCaption => 'แตะการ์ดเพื่อเลือกภารกิจของวีรบุรุษ';

  @override
  String get motifProblemCaption => 'แตะการ์ดเพื่อเลือกอุปสรรคหรือตัวร้าย';

  @override
  String get motifEndingCaption => 'แตะการ์ดเพื่อเลือกตอนจบที่มีความสุข';

  @override
  String get outlineTitle => 'โครงเรื่อง';

  @override
  String get outlineSummary => 'นิทานโดยสังเขป';

  @override
  String get outlineCharacters => 'ตัวละคร';

  @override
  String get outlineTask => 'ภารกิจ';

  @override
  String get outlineProblem => 'ปัญหา';

  @override
  String get outlineEnding => 'จบ';

  @override
  String get outlineAgain => 'เริ่มใหม่';

  @override
  String get outlineTell => 'ฉันจะเล่า →';

  @override
  String get outlineHero => 'วีรบุรุษ';

  @override
  String get beatCastTitle => 'ใครอยู่ในเรื่อง';

  @override
  String get beatTaskTitle => 'วีรบุรุษตั้งใจจะทำอะไร';

  @override
  String get beatProblemTitle => 'อะไรมาขวางทาง';

  @override
  String get beatEndingTitle => 'จบลงอย่างไร';

  @override
  String get beatCastCaption =>
      'แนะนำตัวละคร พวกเขาอยู่ที่ไหน หน้าตาเป็นอย่างไร มีอะไรพิเศษ';

  @override
  String get beatTaskCaption =>
      'เล่าว่าวีรบุรุษต้องการอะไรและทำไมถึงออกเดินทาง';

  @override
  String get beatProblemCaption =>
      'วางอะไรบางอย่างขวางทางเขา ให้ดูเหมือนว่าจะไม่สำเร็จอยู่พักหนึ่ง';

  @override
  String get beatEndingCaption =>
      'พาเรื่องไปจนถึงตอนจบ ไม่ต้องรีบ เด็กจะจำตอนจบได้มากที่สุด';

  @override
  String get narrNoEmbedder => 'เวอร์ชันนี้ไม่มีโมเดลคำใบ้';

  @override
  String get narrGenericFallback =>
      'ในแพ็กยังไม่มีอะไรสำหรับเรื่องนี้ นี่คือคำใบ้ทั่วไป:';

  @override
  String get narrNotComposed => 'นิทานเรื่องนี้ไม่ได้ประกอบไว้แล้ว';

  @override
  String get narrComposeNew => 'ประกอบเรื่องใหม่';

  @override
  String narrTitle(int i, int n) {
    return 'คุณกำลังเล่า — $i จาก $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'ต่อเรื่องอย่างไร: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'ตอนนี้เกิดอะไรขึ้น (ไม่บังคับ พูดแล้วให้พิมพ์ให้ได้)';

  @override
  String get narrHintNote =>
      'คำใบ้ อย่าอ่านออกเสียง ใช้เป็นจุดเริ่มต้นเท่านั้น';

  @override
  String get narrHintGeneric => 'ทั่วไป';

  @override
  String get narrHintMotif => 'สำหรับองค์ประกอบ';

  @override
  String get narrSoundsNote => 'เสียง เปิดเมื่อเข้ากับเรื่องที่เล่า';

  @override
  String get narrMoodTense => 'ตึงเครียด';

  @override
  String get narrMoodCalm => 'สงบ';

  @override
  String get narrSearching => 'กำลังค้นหา…';

  @override
  String get narrHint => 'ขอคำใบ้';

  @override
  String get narrAnother => 'อีกอัน';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get narrEnd => 'จบ';

  @override
  String get narrNext => 'ถัดไป →';

  @override
  String get narrGoodNight => 'ราตรีสวัสดิ์';

  @override
  String get narrGoodNightBody =>
      'เรายังทำภาพปิดท้ายและบันทึกลงคลังไม่ได้ นิทานเรื่องนี้ไม่ไปไหน อยู่ระหว่างพวกคุณสองคน';

  @override
  String get close => 'ปิด';

  @override
  String get settingsRate => 'ให้คะแนนแอป';

  @override
  String get artExact => 'ภาพประกอบ · สำหรับองค์ประกอบนี้';

  @override
  String get artSimilar => 'ภาพประกอบ · ฉากที่คล้ายกัน';

  @override
  String get artCard => 'การ์ดองค์ประกอบ · ยังไม่มีฉากสำหรับขั้นตอนนี้';

  @override
  String get packDownloadFailed => 'ดาวน์โหลดนิทานไม่สำเร็จ';

  @override
  String get packPartUnavailable => 'ตอนนี้ยังซื้อส่วนนี้ไม่ได้';

  @override
  String get packPurchasePending =>
      'การซื้อรออนุมัติ ส่วนนี้จะดาวน์โหลดเมื่อผ่านการอนุมัติ';

  @override
  String get packPurchaseFailed => 'การซื้อไม่สำเร็จ';

  @override
  String get packScenesFailed => 'ดาวน์โหลดภาพไม่สำเร็จ';

  @override
  String get packNoDownloads => 'ที่นี่ไม่สามารถดาวน์โหลดได้';

  @override
  String get packOffline => 'ไม่มีอินเทอร์เน็ต ลองใหม่เมื่อมีสัญญาณ';

  @override
  String get restoreNone => 'บัญชีนี้ไม่มีรายการซื้อ';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'กู้คืน $n ส่วนแล้ว ดาวน์โหลดได้จากดาวเคราะห์',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed => 'กู้คืนรายการซื้อไม่สำเร็จ ลองใหม่เมื่อมีสัญญาณ';

  @override
  String get storageTitle => 'นิทานที่ดาวน์โหลดแล้ว';

  @override
  String get storageEmpty => 'ยังไม่มี นิทานเพิ่มเติมจะดาวน์โหลดจากดาวเคราะห์';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n แพ็ก',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'ฉากของ $iso';
  }

  @override
  String get storageFree => 'ฟรี';

  @override
  String get storageBought => 'ซื้อแล้ว';

  @override
  String get storageDelete => 'ลบ';

  @override
  String storageScenesSubtitle(String size) {
    return 'ภาพหนึ่งภาพสำหรับทุกขั้นตอนการเล่า · $size · ฟรี';
  }

  @override
  String get storageDownload => 'ดาวน์โหลด';

  @override
  String get storageNothingFreed => 'ทุกอย่างถูกใช้ใน 30 วันที่ผ่านมา';

  @override
  String storageFreed(String size) {
    return 'เพิ่มพื้นที่ว่าง $size';
  }

  @override
  String get storageFreeUp => 'เพิ่มพื้นที่ว่าง (ไม่ได้ใช้ 30 วัน)';

  @override
  String get storageRestoring => 'กำลังกู้คืนรายการซื้อ…';

  @override
  String get storageRestore => 'กู้คืนรายการซื้อ';

  @override
  String get decimalSeparator => '.';
}
