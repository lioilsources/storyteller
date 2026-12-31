// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'ગ્રહ લોડ થઈ શક્યો નહીં.';

  @override
  String get globeLoading => 'ગ્રહ તૈયાર કરું છું…';

  @override
  String get globeTitle => 'વાર્તા ક્યાંની હશે?';

  @override
  String get globeDownloadedTooltip => 'ડાઉનલોડ કરેલી વાર્તાઓ';

  @override
  String get globeHintFar =>
      'ગ્રહને ફેરવો અથવા કોઈ દેશને સ્પર્શ કરો. લીલા દેશોની વાર્તાઓ આપણા સંગ્રહમાં છે, રાખોડી દેશોની હજી નથી.';

  @override
  String get globeHintNear =>
      'કોઈ દેશ અથવા ઇમારતને સ્પર્શ કરો. લીલા દેશોની વાર્તાઓ આપણા સંગ્રહમાં છે, રાખોડી દેશોની હજી નથી.';

  @override
  String get globeWhole => 'આખો ગ્રહ';

  @override
  String get globeZoomIn => 'નજીક લો';

  @override
  String get globeZoomOut => 'દૂર લો';

  @override
  String globeZoomInto(String region) {
    return '$region નજીક લો →';
  }

  @override
  String get globeTellHere => 'અહીંની વાર્તા કહો';

  @override
  String globeTellFrom(String from) {
    return '$from ની વાર્તા કહો →';
  }

  @override
  String get globeOpenSea => 'ખુલ્લો સમુદ્ર';

  @override
  String globeRegionCount(int n) {
    return '$n દેશો સાથે. નજીક લઈને એક પસંદ કરો.';
  }

  @override
  String get globeTurnToCountry => 'ગ્રહને કોઈ દેશ તરફ ફેરવો.';

  @override
  String get globeNothingHere => 'અહીંની કોઈ વાર્તા હજી આપણી પાસે નથી.';

  @override
  String get globeSpin => 'ફેરવો';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'પેકમાંથી $n મુદ્દા',
      one: 'પેકમાંથી $n મુદ્દો',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + પેકમાંથી $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs મુદ્દા',
      one: '$motifs મુદ્દો',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales વાર્તાઓમાંથી',
      one: '$tales વાર્તામાંથી',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'સ્ટોરની રાહ જોઈ રહ્યા છીએ…';

  @override
  String offerDownloading(int percent) {
    return 'વાર્તાઓ ડાઉનલોડ થઈ રહી છે… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વાર્તાઓ',
      one: '$n વાર્તા',
    );
    return '$name ખરીદો: $_temp0, $price માં';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વાર્તાઓ',
      one: '$n વાર્તા',
    );
    return '$name ડાઉનલોડ કરો: $_temp0 મફત ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વાર્તાઓ',
      one: '$n વાર્તા',
    );
    return '$name ડાઉનલોડ કરો: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name ડાઉનલોડ કરો';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વાર્તાઓ',
      one: '$n વાર્તા',
    );
    return 'અહીંની $_temp0 $region પેક માટે તૈયાર કરી રહ્યા છીએ.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n મફત';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range ભાગોમાં $n',
      one: '$region $range ભાગમાં $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વાર્તાઓ',
      one: '$n વાર્તા',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n વાર્તાઓ',
      one: '$n વાર્તા',
    );
    return '$_temp0 મફત';
  }

  @override
  String talesYouHave(int n) {
    return 'તમારી પાસે $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'વધુ $n આવી રહી છે',
      one: 'વધુ $n આવી રહી છે',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'વાર્તામાં કોણ કોણ હશે?';

  @override
  String get castCaption =>
      'બીજું પાત્ર મેળવવા કાર્ડને સ્પર્શ કરો. કાર્ડ કાઢવા ક્રોસ દબાવો. સંગીત અને અવાજો હંમેશાં દેશના પેકમાંથી તૈયાર હોય છે, ફક્ત પાત્રનું ચિત્ર ક્યારેક થોડી વાર પછી દોરાય છે.';

  @override
  String get castAdd => 'પાત્ર ઉમેરો';

  @override
  String get castCount => 'પાત્રો: ';

  @override
  String get castShuffleAll => 'બધાં ફેરવો';

  @override
  String get next => 'આગળ વધો →';

  @override
  String get shuffle => 'ફેરવો';

  @override
  String get motifTaskTitle => 'કયું કામ?';

  @override
  String get motifProblemTitle => 'કઈ સમસ્યા?';

  @override
  String get motifEndingTitle => 'કેવો અંત?';

  @override
  String get motifTaskCaption => 'નાયકનું કામ પસંદ કરવા કાર્ડને સ્પર્શ કરો.';

  @override
  String get motifProblemCaption =>
      'અવરોધ અથવા ખલનાયક પસંદ કરવા કાર્ડને સ્પર્શ કરો.';

  @override
  String get motifEndingCaption => 'સુખદ અંત પસંદ કરવા કાર્ડને સ્પર્શ કરો.';

  @override
  String get outlineTitle => 'રૂપરેખા';

  @override
  String get outlineSummary => 'ટૂંકમાં વાર્તા';

  @override
  String get outlineCharacters => 'પાત્રો';

  @override
  String get outlineTask => 'કામ';

  @override
  String get outlineProblem => 'સમસ્યા';

  @override
  String get outlineEnding => 'સમાપ્ત';

  @override
  String get outlineAgain => 'ફરીથી';

  @override
  String get outlineTell => 'હું કહું છું →';

  @override
  String get outlineHero => 'નાયક';

  @override
  String get beatCastTitle => 'વાર્તામાં કોણ છે';

  @override
  String get beatTaskTitle => 'નાયકે શું નક્કી કર્યું';

  @override
  String get beatProblemTitle => 'રસ્તામાં શું આડું આવ્યું';

  @override
  String get beatEndingTitle => 'અંતે શું થયું';

  @override
  String get beatCastCaption =>
      'પાત્રોનો પરિચય આપો: તેઓ ક્યાં છે, કેવાં દેખાય છે, તેમનામાં શું ખાસ છે.';

  @override
  String get beatTaskCaption => 'નાયક શું ઇચ્છે છે અને શા માટે નીકળ્યો તે કહો.';

  @override
  String get beatProblemCaption =>
      'તેના રસ્તામાં કંઈક મૂકો. થોડી વાર એવું લાગવા દો કે આ નહીં થાય.';

  @override
  String get beatEndingCaption =>
      'વાર્તાને અંત સુધી લઈ જાઓ. ઉતાવળ ન કરો, બાળકને અંત સૌથી વધુ યાદ રહે છે.';

  @override
  String get narrNoEmbedder => 'સંકેત મોડેલ આ આવૃત્તિમાં નથી';

  @override
  String get narrGenericFallback =>
      'આ માટે પેકમાં હજી કંઈ નથી, એક સામાન્ય સંકેત:';

  @override
  String get narrNotComposed => 'આ વાર્તા હવે ગોઠવેલી નથી.';

  @override
  String get narrComposeNew => 'નવી ગોઠવો';

  @override
  String narrTitle(int i, int n) {
    return 'તમે કહો છો — $n માંથી $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'કેવી રીતે જોડવું: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'હમણાં શું થઈ રહ્યું છે? (વૈકલ્પિક, બોલીને લખાવી શકાય)';

  @override
  String get narrHintNote => 'સંકેત, તેને મોટેથી ન બોલો, ફક્ત શરૂઆત તરીકે લો.';

  @override
  String get narrHintGeneric => 'સામાન્ય';

  @override
  String get narrHintMotif => 'મુદ્દા માટે';

  @override
  String get narrSoundsNote => 'અવાજો, વાર્તામાં બંધબેસતા હોય ત્યારે વગાડો.';

  @override
  String get narrMoodTense => 'તણાવ';

  @override
  String get narrMoodCalm => 'શાંતિ';

  @override
  String get narrSearching => 'શોધું છું…';

  @override
  String get narrHint => 'સંકેત આપો';

  @override
  String get narrAnother => 'બીજો એક';

  @override
  String get back => 'પાછળ';

  @override
  String get narrEnd => 'સમાપ્ત';

  @override
  String get narrNext => 'આગળ →';

  @override
  String get narrGoodNight => 'શુભ રાત્રિ.';

  @override
  String get narrGoodNightBody =>
      'અંતિમ ચિત્ર બનાવવું અને લાઇબ્રેરીમાં સાચવવું અમે હજી શીખ્યા નથી. આ વાર્તા ક્યાંય જતી નથી, તમારી વચ્ચે જ રહે છે.';

  @override
  String get close => 'બંધ કરો';

  @override
  String get settingsRate => 'એપને રેટ કરો';

  @override
  String get artExact => 'ચિત્ર · આ મુદ્દા માટે';

  @override
  String get artSimilar => 'ચિત્ર · સમાન દૃશ્ય';

  @override
  String get artCard => 'મુદ્દાનું કાર્ડ · આ પગલા માટે હજી દૃશ્ય નથી';

  @override
  String get packDownloadFailed => 'વાર્તાઓ ડાઉનલોડ થઈ શકી નહીં.';

  @override
  String get packPartUnavailable => 'આ ભાગ હમણાં ખરીદી શકાતો નથી.';

  @override
  String get packPurchasePending =>
      'ખરીદી મંજૂરીની રાહ જોઈ રહી છે. મંજૂર થતાં ભાગ ડાઉનલોડ થશે.';

  @override
  String get packPurchaseFailed => 'ખરીદી થઈ નહીં.';

  @override
  String get packScenesFailed => 'ચિત્રો ડાઉનલોડ થઈ શક્યાં નહીં.';

  @override
  String get packNoDownloads => 'અહીં ડાઉનલોડ શક્ય નથી.';

  @override
  String get packOffline => 'ઇન્ટરનેટ નથી, સિગ્નલ મળે ત્યારે ફરી પ્રયત્ન કરો.';

  @override
  String get restoreNone => 'આ ખાતામાં કોઈ ખરીદી નથી.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ભાગ પાછા મળ્યા. તમે તેમને ગ્રહ પરથી ડાઉનલોડ કરી શકો છો.',
      one: '$n ભાગ પાછો મળ્યો. તમે તેને ગ્રહ પરથી ડાઉનલોડ કરી શકો છો.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'ખરીદીઓ પાછી મેળવી શકાઈ નહીં, સિગ્નલ મળે ત્યારે ફરી પ્રયત્ન કરો.';

  @override
  String get storageTitle => 'ડાઉનલોડ કરેલી વાર્તાઓ';

  @override
  String get storageEmpty => 'હજી કંઈ નથી, વધુ વાર્તાઓ ગ્રહ પરથી ડાઉનલોડ થશે.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n પેક',
      one: '$n પેક',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso દૃશ્યો';
  }

  @override
  String get storageFree => 'મફત';

  @override
  String get storageBought => 'ખરીદેલ';

  @override
  String get storageDelete => 'કાઢી નાખો';

  @override
  String storageScenesSubtitle(String size) {
    return 'કહેવાના દરેક પગલા માટે એક ચિત્ર · $size · મફત';
  }

  @override
  String get storageDownload => 'ડાઉનલોડ કરો';

  @override
  String get storageNothingFreed => 'છેલ્લા ૩૦ દિવસમાં બધું વપરાયું છે.';

  @override
  String storageFreed(String size) {
    return '$size ખાલી થયું.';
  }

  @override
  String get storageFreeUp => 'જગ્યા ખાલી કરો (૩૦ દિવસથી ન વપરાયેલું)';

  @override
  String get storageRestoring => 'ખરીદીઓ પાછી મેળવી રહ્યા છીએ…';

  @override
  String get storageRestore => 'ખરીદીઓ પાછી મેળવો';

  @override
  String get decimalSeparator => '.';
}
