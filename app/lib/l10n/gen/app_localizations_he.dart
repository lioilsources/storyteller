// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'לא ניתן היה לטעון את הכוכב.';

  @override
  String get globeLoading => 'מכין את כדור הארץ…';

  @override
  String get globeTitle => 'מאיפה תהיה האגדה?';

  @override
  String get globeDownloadedTooltip => 'אגדות שהורדו';

  @override
  String get globeHintFar =>
      'סובב את הכוכב או הקש על מדינה. למדינות הירוקות כבר יש אגדות מהאוסף שלנו, לאפורות עוד לא.';

  @override
  String get globeHintNear =>
      'הקש על מדינה או על מבנה. למדינות הירוקות כבר יש אגדות מהאוסף שלנו, לאפורות עוד לא.';

  @override
  String get globeWhole => 'כל הכוכב';

  @override
  String get globeZoomIn => 'התקרב';

  @override
  String get globeZoomOut => 'התרחק';

  @override
  String globeZoomInto(String region) {
    return 'התקרב אל $region ←';
  }

  @override
  String get globeTellHere => 'ספר אגדה מכאן';

  @override
  String globeTellFrom(String from) {
    return 'ספר אגדה מ־$from ←';
  }

  @override
  String get globeOpenSea => 'ים פתוח';

  @override
  String globeRegionCount(int n) {
    return '$n מדינות יחד. התקרב ובחר אחת.';
  }

  @override
  String get globeTurnToCountry => 'סובב את הכוכב אל איזו מדינה.';

  @override
  String get globeNothingHere => 'עדיין אין לנו אגדות מכאן.';

  @override
  String get globeSpin => 'סובב';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n מוטיבים מהחבילה',
      two: 'שני מוטיבים מהחבילה',
      one: 'מוטיב אחד מהחבילה',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n מהחבילה';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs מוטיבים',
      two: 'שני מוטיבים',
      one: 'מוטיב אחד',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'מ־$tales אגדות',
      two: 'משתי אגדות',
      one: 'מאגדה אחת',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'ממתין לחנות…';

  @override
  String offerDownloading(int percent) {
    return 'מוריד אגדות… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n אגדות',
      two: 'שתי אגדות',
      one: 'אגדה אחת',
    );
    return 'קנה את $name: $_temp0 ב־$price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n אגדות',
      two: 'שתי אגדות',
      one: 'אגדה אחת',
    );
    return 'הורד את $name: $_temp0 בחינם ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n אגדות',
      two: 'שתי אגדות',
      one: 'אגדה אחת',
    );
    return 'הורד את $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'הורד את $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n אגדות',
      two: 'שתי אגדות',
      one: 'אגדה אחת',
    );
    return 'מכינים $_temp0 מכאן לחבילת $region.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n בחינם';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n בחלקים $region $range',
      one: '$n בחלק $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n אגדות',
      two: 'שתי אגדות',
      one: 'אגדה אחת',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n אגדות',
      two: 'שתי אגדות',
      one: 'אגדה אחת',
    );
    return '$_temp0 בחינם';
  }

  @override
  String talesYouHave(int n) {
    return 'יש לך $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'עוד $n בדרך',
      two: 'עוד שתיים בדרך',
      one: 'עוד אחת בדרך',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'מי יהיו באגדה?';

  @override
  String get castCaption =>
      'הקש על קלף כדי לקבל דמות אחרת. מחק קלף באמצעות ה־X. המוזיקה והצלילים תמיד מוכנים מחבילת המדינה, ורק תמונת הדמות לפעמים מצטיירת רגע אחר כך.';

  @override
  String get castAdd => 'הוסף דמות';

  @override
  String get castCount => 'ההרכב: ';

  @override
  String get castShuffleAll => 'ערבב הכול';

  @override
  String get next => 'המשך ←';

  @override
  String get shuffle => 'ערבב';

  @override
  String get motifTaskTitle => 'איזו משימה?';

  @override
  String get motifProblemTitle => 'איזו בעיה?';

  @override
  String get motifEndingTitle => 'איזה סוף?';

  @override
  String get motifTaskCaption => 'הקש על קלף כדי לבחור את משימת הגיבור.';

  @override
  String get motifProblemCaption => 'הקש על קלף כדי לבחור מכשול או נבל.';

  @override
  String get motifEndingCaption => 'הקש על קלף כדי לבחור סוף טוב.';

  @override
  String get outlineTitle => 'מתווה';

  @override
  String get outlineSummary => 'האגדה בקצרה';

  @override
  String get outlineCharacters => 'דמויות';

  @override
  String get outlineTask => 'משימה';

  @override
  String get outlineProblem => 'בעיה';

  @override
  String get outlineEnding => 'סוף';

  @override
  String get outlineAgain => 'מההתחלה';

  @override
  String get outlineTell => 'אני מספר ←';

  @override
  String get outlineHero => 'הגיבור';

  @override
  String get beatCastTitle => 'מי נמצא בסיפור';

  @override
  String get beatTaskTitle => 'מה הגיבור התכוון לעשות';

  @override
  String get beatProblemTitle => 'מה עמד בדרכו';

  @override
  String get beatEndingTitle => 'איך זה נגמר';

  @override
  String get beatCastCaption =>
      'הצג את הדמויות: איפה הן, איך הן נראות, מה מיוחד בהן.';

  @override
  String get beatTaskCaption => 'ספר מה הגיבור רוצה ולמה יצא לדרך.';

  @override
  String get beatProblemCaption => 'הצב משהו בדרכו. שייראה לרגע שזה לא יצליח.';

  @override
  String get beatEndingCaption =>
      'הבא את הסיפור אל סופו. אל תמהר, ילד זוכר את הסוף יותר מכול.';

  @override
  String get narrNoEmbedder => 'מודל הרמזים אינו כלול בגרסה הזו';

  @override
  String get narrGenericFallback => 'בחבילה עוד אין כלום לזה, רמז כללי:';

  @override
  String get narrNotComposed => 'האגדה הזו כבר לא מורכבת.';

  @override
  String get narrComposeNew => 'הרכב חדשה';

  @override
  String narrTitle(int i, int n) {
    return 'אתה מספר — $i מתוך $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'איך להמשיך: $bridge';
  }

  @override
  String get narrWhatsHappening => 'מה קורה עכשיו? (לא חובה, אפשר להכתיב)';

  @override
  String get narrHintNote => 'רמז, אל תגיד אותו בקול, רק צא ממנו.';

  @override
  String get narrHintGeneric => 'כללי';

  @override
  String get narrHintMotif => 'למוטיב';

  @override
  String get narrSoundsNote => 'צלילים, הפעל אותם כשהם מתאימים לסיפור.';

  @override
  String get narrMoodTense => 'מתח';

  @override
  String get narrMoodCalm => 'שלווה';

  @override
  String get narrSearching => 'מחפש…';

  @override
  String get narrHint => 'תן רמז';

  @override
  String get narrAnother => 'עוד אחד';

  @override
  String get back => 'חזרה';

  @override
  String get narrEnd => 'סוף';

  @override
  String get narrNext => 'הבא ←';

  @override
  String get narrGoodNight => 'לילה טוב.';

  @override
  String get narrGoodNightBody =>
      'עדיין אין לנו תמונת סיום ושמירה בספרייה. האגדה הזו לא הולכת לשום מקום, היא נשארת ביניכם.';

  @override
  String get close => 'סגור';

  @override
  String get settingsRate => 'דרגו את האפליקציה';

  @override
  String get artExact => 'איור · למוטיב הזה';

  @override
  String get artSimilar => 'איור · סצנה דומה';

  @override
  String get artCard => 'קלף מוטיב · עוד אין לנו סצנה לשלב הזה';

  @override
  String get packDownloadFailed => 'לא ניתן היה להוריד את האגדות.';

  @override
  String get packPartUnavailable => 'אי אפשר לקנות את החלק הזה כרגע.';

  @override
  String get packPurchasePending =>
      'הרכישה ממתינה לאישור. החלק יורד ברגע שתאושר.';

  @override
  String get packPurchaseFailed => 'הרכישה לא הושלמה.';

  @override
  String get packScenesFailed => 'לא ניתן היה להוריד את התמונות.';

  @override
  String get packNoDownloads => 'הורדה אינה זמינה כאן.';

  @override
  String get packOffline => 'אין חיבור לאינטרנט, נסה שוב כשיהיה קליטה.';

  @override
  String get restoreNone => 'בחשבון הזה אין רכישות.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n חלקים שוחזרו. אפשר להוריד אותם מהכוכב.',
      two: 'שני חלקים שוחזרו. אפשר להוריד אותם מהכוכב.',
      one: 'חלק אחד שוחזר. אפשר להוריד אותו מהכוכב.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'לא ניתן היה לשחזר את הרכישות, נסה שוב כשיהיה קליטה.';

  @override
  String get storageTitle => 'אגדות שהורדו';

  @override
  String get storageEmpty => 'עדיין כלום, אגדות נוספות יורדות מהכוכב.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n חבילות',
      two: 'שתי חבילות',
      one: 'חבילה אחת',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'סצנות $iso';
  }

  @override
  String get storageFree => 'בחינם';

  @override
  String get storageBought => 'נרכש';

  @override
  String get storageDelete => 'מחק';

  @override
  String storageScenesSubtitle(String size) {
    return 'תמונה לכל שלב בסיפור · $size · בחינם';
  }

  @override
  String get storageDownload => 'הורד';

  @override
  String get storageNothingFreed => 'הכול היה בשימוש ב־30 הימים האחרונים.';

  @override
  String storageFreed(String size) {
    return '$size פונו.';
  }

  @override
  String get storageFreeUp => 'פנה מקום (לא בשימוש 30 יום)';

  @override
  String get storageRestoring => 'משחזר רכישות…';

  @override
  String get storageRestore => 'שחזר רכישות';

  @override
  String get decimalSeparator => '.';
}
