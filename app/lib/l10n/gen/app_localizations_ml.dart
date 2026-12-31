// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'ഗ്രഹം ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get globeLoading => 'ഗ്രഹം ഒരുക്കുകയാണ്…';

  @override
  String get globeTitle => 'കഥ എവിടെ നിന്നായിരിക്കണം?';

  @override
  String get globeDownloadedTooltip => 'ഡൗൺലോഡ് ചെയ്ത കഥകൾ';

  @override
  String get globeHintFar =>
      'ഗ്രഹം തിരിക്കുക അല്ലെങ്കിൽ ഒരു രാജ്യത്തിൽ തൊടുക. പച്ച രാജ്യങ്ങൾക്ക് നമ്മുടെ ശേഖരത്തിലെ കഥകളുണ്ട്, ചാരനിറമുള്ളവയ്ക്ക് ഇതുവരെ ഇല്ല.';

  @override
  String get globeHintNear =>
      'ഒരു രാജ്യത്തിലോ കെട്ടിടത്തിലോ തൊടുക. പച്ച രാജ്യങ്ങൾക്ക് നമ്മുടെ ശേഖരത്തിലെ കഥകളുണ്ട്, ചാരനിറമുള്ളവയ്ക്ക് ഇതുവരെ ഇല്ല.';

  @override
  String get globeWhole => 'മുഴുവൻ ഗ്രഹം';

  @override
  String get globeZoomIn => 'അടുത്തേക്ക്';

  @override
  String get globeZoomOut => 'അകലേക്ക്';

  @override
  String globeZoomInto(String region) {
    return '$region അടുത്തേക്ക് →';
  }

  @override
  String get globeTellHere => 'ഇവിടത്തെ കഥ പറയുക';

  @override
  String globeTellFrom(String from) {
    return '$from കഥ പറയുക →';
  }

  @override
  String get globeOpenSea => 'തുറന്ന കടൽ';

  @override
  String globeRegionCount(int n) {
    return '$n രാജ്യങ്ങൾ ഒരുമിച്ച്. അടുത്തേക്ക് ചെന്ന് ഒന്ന് തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String get globeTurnToCountry =>
      'ഗ്രഹം ഏതെങ്കിലും രാജ്യത്തിന് നേരെ തിരിക്കുക.';

  @override
  String get globeNothingHere =>
      'ഇവിടത്തെ കഥകളൊന്നും ഇതുവരെ ഞങ്ങളുടെ പക്കലില്ല.';

  @override
  String get globeSpin => 'തിരിക്കുക';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'പാക്കിൽ നിന്ന് $n ഘടകങ്ങൾ',
      one: 'പാക്കിൽ നിന്ന് $n ഘടകം',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + പാക്കിൽ നിന്ന് $n';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs ഘടകങ്ങൾ',
      one: '$motifs ഘടകം',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales കഥകളിൽ നിന്ന്',
      one: '$tales കഥയിൽ നിന്ന്',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'സ്റ്റോറിനായി കാത്തിരിക്കുന്നു…';

  @override
  String offerDownloading(int percent) {
    return 'കഥകൾ ഡൗൺലോഡ് ചെയ്യുന്നു… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n കഥകൾ',
      one: '$n കഥ',
    );
    return '$name വാങ്ങുക: $_temp0, $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n കഥകൾ',
      one: '$n കഥ',
    );
    return '$name ഡൗൺലോഡ് ചെയ്യുക: $_temp0 സൗജന്യം ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n കഥകൾ',
      one: '$n കഥ',
    );
    return '$name ഡൗൺലോഡ് ചെയ്യുക: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name ഡൗൺലോഡ് ചെയ്യുക';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n കഥകൾ',
      one: '$n കഥ',
    );
    return 'ഇവിടത്തെ $_temp0 $region പാക്കിനായി ഒരുക്കുകയാണ്.';
  }

  @override
  String talesFreeCount(int n) {
    return '$n സൗജന്യം';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range ഭാഗങ്ങളിൽ $n',
      one: '$region $range ഭാഗത്തിൽ $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n കഥകൾ',
      one: '$n കഥ',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n കഥകൾ',
      one: '$n കഥ',
    );
    return '$_temp0 സൗജന്യം';
  }

  @override
  String talesYouHave(int n) {
    return 'നിങ്ങളുടെ പക്കൽ $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ഇനിയും $n വരുന്നു',
      one: 'ഇനിയും $n വരുന്നു',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'കഥയിൽ ആരൊക്കെ ഉണ്ടാകും?';

  @override
  String get castCaption =>
      'മറ്റൊരു കഥാപാത്രത്തിനായി കാർഡിൽ തൊടുക. കാർഡ് നീക്കാൻ ക്രോസ് അമർത്തുക. സംഗീതവും ശബ്ദങ്ങളും എപ്പോഴും രാജ്യത്തിന്റെ പാക്കിൽ നിന്ന് തയ്യാറായിരിക്കും, കഥാപാത്രത്തിന്റെ ചിത്രം മാത്രം ചിലപ്പോൾ അൽപ്പം വൈകി വരയ്ക്കപ്പെടും.';

  @override
  String get castAdd => 'കഥാപാത്രം ചേർക്കുക';

  @override
  String get castCount => 'അഭിനേതാക്കൾ: ';

  @override
  String get castShuffleAll => 'എല്ലാം കലർത്തുക';

  @override
  String get next => 'തുടരുക →';

  @override
  String get shuffle => 'കലർത്തുക';

  @override
  String get motifTaskTitle => 'ഏത് ദൗത്യം?';

  @override
  String get motifProblemTitle => 'ഏത് പ്രശ്നം?';

  @override
  String get motifEndingTitle => 'ഏത് അവസാനം?';

  @override
  String get motifTaskCaption => 'നായകന്റെ ദൗത്യം തിരഞ്ഞെടുക്കാൻ കാർഡിൽ തൊടുക.';

  @override
  String get motifProblemCaption =>
      'തടസ്സമോ വില്ലനെയോ തിരഞ്ഞെടുക്കാൻ കാർഡിൽ തൊടുക.';

  @override
  String get motifEndingCaption =>
      'സന്തോഷകരമായ അവസാനം തിരഞ്ഞെടുക്കാൻ കാർഡിൽ തൊടുക.';

  @override
  String get outlineTitle => 'രൂപരേഖ';

  @override
  String get outlineSummary => 'കഥ ചുരുക്കത്തിൽ';

  @override
  String get outlineCharacters => 'കഥാപാത്രങ്ങൾ';

  @override
  String get outlineTask => 'ദൗത്യം';

  @override
  String get outlineProblem => 'പ്രശ്നം';

  @override
  String get outlineEnding => 'അവസാനം';

  @override
  String get outlineAgain => 'വീണ്ടും';

  @override
  String get outlineTell => 'ഞാൻ പറയാം →';

  @override
  String get outlineHero => 'നായകൻ';

  @override
  String get beatCastTitle => 'കഥയിൽ ആരൊക്കെ';

  @override
  String get beatTaskTitle => 'നായകൻ എന്ത് തീരുമാനിച്ചു';

  @override
  String get beatProblemTitle => 'വഴിയിൽ എന്ത് തടസ്സമായി';

  @override
  String get beatEndingTitle => 'അവസാനം എന്ത് സംഭവിച്ചു';

  @override
  String get beatCastCaption =>
      'കഥാപാത്രങ്ങളെ പരിചയപ്പെടുത്തുക: അവർ എവിടെയാണ്, എങ്ങനെയിരിക്കും, അവരിൽ പ്രത്യേകത എന്താണ്.';

  @override
  String get beatTaskCaption =>
      'നായകൻ എന്ത് ആഗ്രഹിക്കുന്നു, എന്തിന് പുറപ്പെട്ടു എന്ന് പറയുക.';

  @override
  String get beatProblemCaption =>
      'അവന്റെ വഴിയിൽ എന്തെങ്കിലും വയ്ക്കുക. കുറച്ചുനേരം ഇത് നടക്കില്ല എന്ന് തോന്നട്ടെ.';

  @override
  String get beatEndingCaption =>
      'കഥയെ അവസാനത്തിലേക്ക് എത്തിക്കുക. തിടുക്കം വേണ്ട, കുട്ടി അവസാനമാണ് ഏറ്റവും നന്നായി ഓർക്കുന്നത്.';

  @override
  String get narrNoEmbedder => 'സൂചന മോഡൽ ഈ പതിപ്പിൽ ഇല്ല';

  @override
  String get narrGenericFallback =>
      'ഇതിന് പാക്കിൽ ഇതുവരെ ഒന്നുമില്ല, ഒരു പൊതു സൂചന:';

  @override
  String get narrNotComposed => 'ഈ കഥ ഇപ്പോൾ ഒരുക്കിയിട്ടില്ല.';

  @override
  String get narrComposeNew => 'പുതിയത് ഒരുക്കുക';

  @override
  String narrTitle(int i, int n) {
    return 'നിങ്ങൾ പറയുന്നു — $nൽ $i';
  }

  @override
  String narrBridge(String bridge) {
    return 'എങ്ങനെ തുടരാം: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'ഇപ്പോൾ എന്താണ് നടക്കുന്നത്? (ഐച്ഛികം, പറഞ്ഞ് എഴുതിക്കാം)';

  @override
  String get narrHintNote =>
      'സൂചന, ഇത് ഉറക്കെ പറയരുത്, ഇവിടെ നിന്ന് തുടങ്ങിയാൽ മതി.';

  @override
  String get narrHintGeneric => 'പൊതുവായ';

  @override
  String get narrHintMotif => 'ഘടകത്തിനായി';

  @override
  String get narrSoundsNote => 'ശബ്ദങ്ങൾ, കഥയ്ക്ക് ചേരുമ്പോൾ പ്ലേ ചെയ്യുക.';

  @override
  String get narrMoodTense => 'ഉദ്വേഗം';

  @override
  String get narrMoodCalm => 'ശാന്തത';

  @override
  String get narrSearching => 'തിരയുന്നു…';

  @override
  String get narrHint => 'സൂചന തരൂ';

  @override
  String get narrAnother => 'ഒന്നുകൂടി';

  @override
  String get back => 'പിന്നോട്ട്';

  @override
  String get narrEnd => 'അവസാനം';

  @override
  String get narrNext => 'അടുത്തത് →';

  @override
  String get narrGoodNight => 'ശുഭരാത്രി.';

  @override
  String get narrGoodNightBody =>
      'അവസാന ചിത്രവും ലൈബ്രറിയിൽ സൂക്ഷിക്കലും ഞങ്ങൾക്ക് ഇതുവരെ സാധ്യമല്ല. ഈ കഥ എങ്ങും പോകുന്നില്ല, നിങ്ങൾക്കിടയിൽ തന്നെ നിൽക്കുന്നു.';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get settingsRate => 'ആപ്പിന് റേറ്റ് ചെയ്യുക';

  @override
  String get artExact => 'ചിത്രീകരണം · ഈ ഘടകത്തിനായി';

  @override
  String get artSimilar => 'ചിത്രീകരണം · സമാനമായ രംഗം';

  @override
  String get artCard => 'ഘടക കാർഡ് · ഈ ഘട്ടത്തിന് ഇതുവരെ രംഗമില്ല';

  @override
  String get packDownloadFailed => 'കഥകൾ ഡൗൺലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get packPartUnavailable => 'ഈ ഭാഗം ഇപ്പോൾ വാങ്ങാൻ കഴിയില്ല.';

  @override
  String get packPurchasePending =>
      'വാങ്ങൽ അംഗീകാരത്തിനായി കാത്തിരിക്കുന്നു. അംഗീകരിച്ചാലുടൻ ഭാഗം ഡൗൺലോഡ് ആകും.';

  @override
  String get packPurchaseFailed => 'വാങ്ങൽ പൂർത്തിയായില്ല.';

  @override
  String get packScenesFailed => 'ചിത്രങ്ങൾ ഡൗൺലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get packNoDownloads => 'ഇവിടെ ഡൗൺലോഡ് ലഭ്യമല്ല.';

  @override
  String get packOffline =>
      'ഇന്റർനെറ്റ് ഇല്ല, സിഗ്നൽ കിട്ടുമ്പോൾ വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get restoreNone => 'ഈ അക്കൗണ്ടിൽ വാങ്ങലുകളൊന്നുമില്ല.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ഭാഗങ്ങൾ പുനഃസ്ഥാപിച്ചു. ഗ്രഹത്തിൽ നിന്ന് ഡൗൺലോഡ് ചെയ്യാം.',
      one: '$n ഭാഗം പുനഃസ്ഥാപിച്ചു. ഗ്രഹത്തിൽ നിന്ന് ഡൗൺലോഡ് ചെയ്യാം.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കാനായില്ല, സിഗ്നൽ കിട്ടുമ്പോൾ വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get storageTitle => 'ഡൗൺലോഡ് ചെയ്ത കഥകൾ';

  @override
  String get storageEmpty =>
      'ഇതുവരെ ഒന്നുമില്ല, കൂടുതൽ കഥകൾ ഗ്രഹത്തിൽ നിന്ന് ഡൗൺലോഡ് ചെയ്യപ്പെടും.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n പാക്കുകൾ',
      one: '$n പാക്ക്',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso രംഗങ്ങൾ';
  }

  @override
  String get storageFree => 'സൗജന്യം';

  @override
  String get storageBought => 'വാങ്ങിയത്';

  @override
  String get storageDelete => 'ഇല്ലാതാക്കുക';

  @override
  String storageScenesSubtitle(String size) {
    return 'പറച്ചിലിന്റെ ഓരോ ഘട്ടത്തിനും ഒരു ചിത്രം · $size · സൗജന്യം';
  }

  @override
  String get storageDownload => 'ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get storageNothingFreed =>
      'കഴിഞ്ഞ 30 ദിവസത്തിനുള്ളിൽ എല്ലാം ഉപയോഗിച്ചു.';

  @override
  String storageFreed(String size) {
    return '$size ഒഴിവാക്കി.';
  }

  @override
  String get storageFreeUp => 'സ്ഥലം ഒഴിവാക്കുക (30 ദിവസം ഉപയോഗിക്കാത്തത്)';

  @override
  String get storageRestoring => 'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കുന്നു…';

  @override
  String get storageRestore => 'വാങ്ങലുകൾ പുനഃസ്ഥാപിക്കുക';

  @override
  String get decimalSeparator => '.';
}
