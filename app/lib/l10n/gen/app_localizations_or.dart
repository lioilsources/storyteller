// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class AppLocalizationsOr extends AppLocalizations {
  AppLocalizationsOr([String locale = 'or']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'ଗ୍ରହ ଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ।';

  @override
  String get globeLoading => 'ଗ୍ରହ ପ୍ରସ୍ତୁତ କରୁଛି…';

  @override
  String get globeTitle => 'ଗପ କେଉଁଠାରୁ ଆସିବ?';

  @override
  String get globeDownloadedTooltip => 'ଡାଉନଲୋଡ୍ ହୋଇଥିବା ଗପ';

  @override
  String get globeHintFar =>
      'ଗ୍ରହକୁ ଘୂରାନ୍ତୁ କିମ୍ବା କୌଣସି ଦେଶକୁ ଛୁଅନ୍ତୁ। ସବୁଜ ଦେଶମାନଙ୍କର ଗପ ଆମ ସଂଗ୍ରହରେ ଅଛି, ଧୂସର ଦେଶମାନଙ୍କର ଏପର୍ଯ୍ୟନ୍ତ ନାହିଁ।';

  @override
  String get globeHintNear =>
      'କୌଣସି ଦେଶ କିମ୍ବା ଭବନକୁ ଛୁଅନ୍ତୁ। ସବୁଜ ଦେଶମାନଙ୍କର ଗପ ଆମ ସଂଗ୍ରହରେ ଅଛି, ଧୂସର ଦେଶମାନଙ୍କର ଏପର୍ଯ୍ୟନ୍ତ ନାହିଁ।';

  @override
  String get globeWhole => 'ସମ୍ପୂର୍ଣ୍ଣ ଗ୍ରହ';

  @override
  String get globeZoomIn => 'ପାଖକୁ ଆଣନ୍ତୁ';

  @override
  String get globeZoomOut => 'ଦୂରକୁ ନିଅନ୍ତୁ';

  @override
  String globeZoomInto(String region) {
    return '$region ପାଖକୁ ଆଣନ୍ତୁ →';
  }

  @override
  String get globeTellHere => 'ଏଠାର ଗପ କୁହନ୍ତୁ';

  @override
  String globeTellFrom(String from) {
    return '$from ର ଗପ କୁହନ୍ତୁ →';
  }

  @override
  String get globeOpenSea => 'ଖୋଲା ସମୁଦ୍ର';

  @override
  String globeRegionCount(int n) {
    return '$nଟି ଦେଶ ଏକାଠି। ପାଖକୁ ଆଣି ଗୋଟିଏ ବାଛନ୍ତୁ।';
  }

  @override
  String get globeTurnToCountry => 'ଗ୍ରହକୁ କୌଣସି ଦେଶ ଆଡ଼କୁ ଘୂରାନ୍ତୁ।';

  @override
  String get globeNothingHere => 'ଏଠାରୁ ଆମ ପାଖରେ ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଗପ ନାହିଁ।';

  @override
  String get globeSpin => 'ଘୂରାନ୍ତୁ';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ପ୍ୟାକ୍‌ରୁ $nଟି ଉପାଦାନ',
      one: 'ପ୍ୟାକ୍‌ରୁ $nଟି ଉପାଦାନ',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + ପ୍ୟାକ୍‌ରୁ $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifsଟି ଉପାଦାନ',
      one: '$motifsଟି ଉପାଦାନ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$talesଟି ଗପରୁ',
      one: '$talesଟି ଗପରୁ',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'ଷ୍ଟୋର୍ ପାଇଁ ଅପେକ୍ଷା…';

  @override
  String offerDownloading(int percent) {
    return 'ଗପ ଡାଉନଲୋଡ୍ ହେଉଛି… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ଗପ',
      one: '$nଟି ଗପ',
    );
    return '$name କିଣନ୍ତୁ: $_temp0, $price ରେ';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ଗପ',
      one: '$nଟି ଗପ',
    );
    return '$name ଡାଉନଲୋଡ୍ କରନ୍ତୁ: $_temp0 ମାଗଣା ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ଗପ',
      one: '$nଟି ଗପ',
    );
    return '$name ଡାଉନଲୋଡ୍ କରନ୍ତୁ: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name ଡାଉନଲୋଡ୍ କରନ୍ତୁ';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ଗପ',
      one: '$nଟି ଗପ',
    );
    return 'ଏଠାର $_temp0 $region ପ୍ୟାକ୍ ପାଇଁ ପ୍ରସ୍ତୁତ କରୁଛୁ।';
  }

  @override
  String talesFreeCount(int n) {
    return '$nଟି ମାଗଣା';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range ଭାଗମାନଙ୍କରେ $nଟି',
      one: '$region $range ଭାଗରେ $nଟି',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ଗପ',
      one: '$nଟି ଗପ',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ଗପ',
      one: '$nଟି ଗପ',
    );
    return '$_temp0 ମାଗଣା';
  }

  @override
  String talesYouHave(int n) {
    return 'ଆପଣଙ୍କ ପାଖରେ $nଟି';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ଆଉ $nଟି ଆସୁଛି',
      one: 'ଆଉ $nଟି ଆସୁଛି',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'ଗପରେ କେଉଁମାନେ ରହିବେ?';

  @override
  String get castCaption =>
      'ଅନ୍ୟ ଚରିତ୍ର ପାଇବାକୁ କାର୍ଡକୁ ଛୁଅନ୍ତୁ। କାର୍ଡ ହଟାଇବାକୁ କ୍ରସ୍ ଦାବନ୍ତୁ। ସଙ୍ଗୀତ ଓ ଶବ୍ଦ ସବୁବେଳେ ଦେଶର ପ୍ୟାକ୍‌ରୁ ପ୍ରସ୍ତୁତ ଥାଏ, କେବଳ ଚରିତ୍ରର ଚିତ୍ର କେତେବେଳେ ଟିକେ ଡେରିରେ ଅଙ୍କା ହୁଏ।';

  @override
  String get castAdd => 'ଚରିତ୍ର ଯୋଡ଼ନ୍ତୁ';

  @override
  String get castCount => 'ଚରିତ୍ର: ';

  @override
  String get castShuffleAll => 'ସବୁ ଫେଣ୍ଟନ୍ତୁ';

  @override
  String get next => 'ଆଗକୁ ଚାଲନ୍ତୁ →';

  @override
  String get shuffle => 'ଫେଣ୍ଟନ୍ତୁ';

  @override
  String get motifTaskTitle => 'କେଉଁ କାମ?';

  @override
  String get motifProblemTitle => 'କେଉଁ ସମସ୍ୟା?';

  @override
  String get motifEndingTitle => 'କେମିତି ଶେଷ?';

  @override
  String get motifTaskCaption => 'ନାୟକର କାମ ବାଛିବାକୁ କାର୍ଡକୁ ଛୁଅନ୍ତୁ।';

  @override
  String get motifProblemCaption =>
      'ବାଧା କିମ୍ବା ଖଳନାୟକ ବାଛିବାକୁ କାର୍ଡକୁ ଛୁଅନ୍ତୁ।';

  @override
  String get motifEndingCaption => 'ସୁଖଦ ଶେଷ ବାଛିବାକୁ କାର୍ଡକୁ ଛୁଅନ୍ତୁ।';

  @override
  String get outlineTitle => 'ରୂପରେଖ';

  @override
  String get outlineSummary => 'ସଂକ୍ଷେପରେ ଗପ';

  @override
  String get outlineCharacters => 'ଚରିତ୍ର';

  @override
  String get outlineTask => 'କାମ';

  @override
  String get outlineProblem => 'ସମସ୍ୟା';

  @override
  String get outlineEnding => 'ସମାପ୍ତ';

  @override
  String get outlineAgain => 'ପୁଣି';

  @override
  String get outlineTell => 'ମୁଁ କହୁଛି →';

  @override
  String get outlineHero => 'ନାୟକ';

  @override
  String get beatCastTitle => 'ଗପରେ କିଏ କିଏ ଅଛନ୍ତି';

  @override
  String get beatTaskTitle => 'ନାୟକ କ\'ଣ ସ୍ଥିର କଲା';

  @override
  String get beatProblemTitle => 'ବାଟରେ କ\'ଣ ବାଧା ଆସିଲା';

  @override
  String get beatEndingTitle => 'ଶେଷରେ କ\'ଣ ହେଲା';

  @override
  String get beatCastCaption =>
      'ଚରିତ୍ରମାନଙ୍କ ପରିଚୟ ଦିଅନ୍ତୁ: ସେମାନେ କେଉଁଠି, କେମିତି ଦେଖାଯାଆନ୍ତି, ସେମାନଙ୍କ ବିଶେଷତ୍ୱ କ\'ଣ।';

  @override
  String get beatTaskCaption =>
      'ନାୟକ କ\'ଣ ଚାହେଁ ଓ କାହିଁକି ବାହାରିଲା ତାହା କୁହନ୍ତୁ।';

  @override
  String get beatProblemCaption =>
      'ତା\' ବାଟରେ କିଛି ରଖନ୍ତୁ। କିଛି ସମୟ ଲାଗୁ ଯେ ଏହା ହେବ ନାହିଁ।';

  @override
  String get beatEndingCaption =>
      'ଗପକୁ ଶେଷ ପର୍ଯ୍ୟନ୍ତ ନିଅନ୍ତୁ। ଦ୍ରୁତ କରନ୍ତୁ ନାହିଁ, ପିଲା ଶେଷକୁ ସବୁଠାରୁ ବେଶି ମନେ ରଖେ।';

  @override
  String get narrNoEmbedder => 'ସୂଚନା ମଡେଲ୍ ଏହି ସଂସ୍କରଣରେ ନାହିଁ।';

  @override
  String get narrGenericFallback =>
      'ଏହା ପାଇଁ ପ୍ୟାକ୍‌ରେ ଏପର୍ଯ୍ୟନ୍ତ କିଛି ନାହିଁ, ଏକ ସାଧାରଣ ସୂଚନା:';

  @override
  String get narrNotComposed => 'ଏହି ଗପ ଆଉ ସଜାଡ଼ା ହୋଇନାହିଁ।';

  @override
  String get narrComposeNew => 'ନୂଆ ସଜାଡ଼ନ୍ତୁ';

  @override
  String narrTitle(int i, int n) {
    return 'ଆପଣ କହୁଛନ୍ତି — $n ମଧ୍ୟରୁ $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'କେମିତି ଯୋଡ଼ିବେ: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'ବର୍ତ୍ତମାନ କ\'ଣ ଘଟୁଛି? (ଇଚ୍ଛାଧୀନ, କହି ଲେଖାଇପାରିବେ)';

  @override
  String get narrHintNote =>
      'ସୂଚନା, ଏହାକୁ ଜୋରରେ କୁହନ୍ତୁ ନାହିଁ, କେବଳ ଏଠାରୁ ଆରମ୍ଭ କରନ୍ତୁ।';

  @override
  String get narrHintGeneric => 'ସାଧାରଣ';

  @override
  String get narrHintMotif => 'ଉପାଦାନ ପାଇଁ';

  @override
  String get narrSoundsNote => 'ଶବ୍ଦ, ଗପ ସହ ମେଳ ଖାଇଲେ ବଜାନ୍ତୁ।';

  @override
  String get narrMoodTense => 'ଉତ୍କଣ୍ଠା';

  @override
  String get narrMoodCalm => 'ଶାନ୍ତି';

  @override
  String get narrSearching => 'ଖୋଜୁଛି…';

  @override
  String get narrHint => 'ସୂଚନା ଦିଅନ୍ତୁ';

  @override
  String get narrAnother => 'ଆଉ ଗୋଟିଏ';

  @override
  String get back => 'ପଛକୁ';

  @override
  String get narrEnd => 'ସମାପ୍ତ';

  @override
  String get narrNext => 'ପରବର୍ତ୍ତୀ →';

  @override
  String get narrGoodNight => 'ଶୁଭ ରାତ୍ରି।';

  @override
  String get narrGoodNightBody =>
      'ଶେଷ ଚିତ୍ର ଓ ଲାଇବ୍ରେରୀରେ ସଞ୍ଚୟ ଆମେ ଏପର୍ଯ୍ୟନ୍ତ କରିପାରୁନାହୁଁ। ଏହି ଗପ କୁଆଡ଼େ ଯାଏ ନାହିଁ, ଆପଣଙ୍କ ମଧ୍ୟରେ ହିଁ ରହେ।';

  @override
  String get close => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get settingsRate => 'ଆପ୍ ଟିକୁ ରେଟ୍ କରନ୍ତୁ';

  @override
  String get artExact => 'ଚିତ୍ର · ଏହି ଉପାଦାନ ପାଇଁ';

  @override
  String get artSimilar => 'ଚିତ୍ର · ସମାନ ଦୃଶ୍ୟ';

  @override
  String get artCard =>
      'ଉପାଦାନ କାର୍ଡ · ଏହି ପଦକ୍ଷେପ ପାଇଁ ଏପର୍ଯ୍ୟନ୍ତ ଦୃଶ୍ୟ ନାହିଁ';

  @override
  String get packDownloadFailed => 'ଗପ ଡାଉନଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ।';

  @override
  String get packPartUnavailable => 'ଏହି ଭାଗ ବର୍ତ୍ତମାନ କିଣାଯାଇପାରିବ ନାହିଁ।';

  @override
  String get packPurchasePending =>
      'କ୍ରୟ ଅନୁମୋଦନ ପାଇଁ ଅପେକ୍ଷା କରୁଛି। ଅନୁମୋଦିତ ହେଲେ ଭାଗ ଡାଉନଲୋଡ୍ ହେବ।';

  @override
  String get packPurchaseFailed => 'କ୍ରୟ ସଫଳ ହେଲା ନାହିଁ।';

  @override
  String get packScenesFailed => 'ଚିତ୍ର ଡାଉନଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ।';

  @override
  String get packNoDownloads => 'ଏଠାରେ ଡାଉନଲୋଡ୍ ଉପଲବ୍ଧ ନାହିଁ।';

  @override
  String get packOffline =>
      'ଇଣ୍ଟରନେଟ୍ ନାହିଁ, ସିଗନାଲ୍ ଆସିଲେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get restoreNone => 'ଏହି ଖାତାରେ କୌଣସି କ୍ରୟ ନାହିଁ।';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ଭାଗ ଫେରି ପାଇଲେ। ଆପଣ ସେଗୁଡ଼ିକୁ ଗ୍ରହରୁ ଡାଉନଲୋଡ୍ କରିପାରିବେ।',
      one: '$nଟି ଭାଗ ଫେରି ପାଇଲେ। ଆପଣ ଏହାକୁ ଗ୍ରହରୁ ଡାଉନଲୋଡ୍ କରିପାରିବେ।',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'କ୍ରୟ ଫେରାଇ ଆଣିହେଲା ନାହିଁ, ସିଗନାଲ୍ ଆସିଲେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get storageTitle => 'ଡାଉନଲୋଡ୍ ହୋଇଥିବା ଗପ';

  @override
  String get storageEmpty =>
      'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ନାହିଁ, ଆହୁରି ଗପ ଗ୍ରହରୁ ଡାଉନଲୋଡ୍ ହେବ।';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nଟି ପ୍ୟାକ୍',
      one: '$nଟି ପ୍ୟାକ୍',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso ଦୃଶ୍ୟ';
  }

  @override
  String get storageFree => 'ମାଗଣା';

  @override
  String get storageBought => 'କିଣା ହୋଇଥିବା';

  @override
  String get storageDelete => 'ଲିଭାନ୍ତୁ';

  @override
  String storageScenesSubtitle(String size) {
    return 'କହିବାର ପ୍ରତ୍ୟେକ ପଦକ୍ଷେପ ପାଇଁ ଗୋଟିଏ ଚିତ୍ର · $size · ଟି ମାଗଣା';
  }

  @override
  String get storageDownload => 'ଡାଉନଲୋଡ୍ କରନ୍ତୁ';

  @override
  String get storageNothingFreed => 'ଗତ ୩୦ ଦିନରେ ସବୁକିଛି ବ୍ୟବହୃତ ହୋଇଛି।';

  @override
  String storageFreed(String size) {
    return '$size ଖାଲି ହେଲା।';
  }

  @override
  String get storageFreeUp => 'ସ୍ଥାନ ଖାଲି କରନ୍ତୁ (୩୦ ଦିନ ଅବ୍ୟବହୃତ)';

  @override
  String get storageRestoring => 'କ୍ରୟ ଫେରାଇ ଆଣୁଛି…';

  @override
  String get storageRestore => 'କ୍ରୟ ଫେରାଇ ଆଣନ୍ତୁ';

  @override
  String get decimalSeparator => '.';
}
