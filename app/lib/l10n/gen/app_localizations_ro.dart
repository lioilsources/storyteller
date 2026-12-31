// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Planeta nu a putut fi încărcată.';

  @override
  String get globeLoading => 'Pregătesc planeta…';

  @override
  String get globeTitle => 'De unde să fie povestea?';

  @override
  String get globeDownloadedTooltip => 'Povești descărcate';

  @override
  String get globeHintFar =>
      'Rotește planeta sau atinge o țară. Țările verzi au deja povești din colecția noastră, cele gri încă nu.';

  @override
  String get globeHintNear =>
      'Atinge o țară sau o clădire. Țările verzi au deja povești din colecția noastră, cele gri încă nu.';

  @override
  String get globeWhole => 'Toată planeta';

  @override
  String get globeZoomIn => 'Apropie';

  @override
  String get globeZoomOut => 'Depărtează';

  @override
  String globeZoomInto(String region) {
    return 'Apropie: $region →';
  }

  @override
  String get globeTellHere => 'Spune o poveste de aici';

  @override
  String globeTellFrom(String from) {
    return 'Spune o poveste din $from →';
  }

  @override
  String get globeOpenSea => 'Mare deschisă';

  @override
  String globeRegionCount(int n) {
    return '$n țări împreună. Apropie și alege una.';
  }

  @override
  String get globeTurnToCountry => 'Întoarce planeta spre o țară.';

  @override
  String get globeNothingHere => 'De aici nu avem încă nicio poveste.';

  @override
  String get globeSpin => 'Rotește';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de motive din pachet',
      few: '$n motive din pachet',
      one: '$n motiv din pachet',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n din pachet';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs de motive',
      few: '$motifs motive',
      one: '$motifs motiv',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'din $tales de povești',
      few: 'din $tales povești',
      one: 'din $tales poveste',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Aștept magazinul…';

  @override
  String offerDownloading(int percent) {
    return 'Se descarcă poveștile… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de povești',
      few: '$n povești',
      one: '$n poveste',
    );
    return 'Cumpără $name: $_temp0 cu $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de povești',
      few: '$n povești',
      one: '$n poveste',
    );
    return 'Descarcă $name: $_temp0 gratis ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de povești',
      few: '$n povești',
      one: '$n poveste',
    );
    return 'Descarcă $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Descarcă $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de povești',
      few: '$n povești',
      one: '$n poveste',
    );
    return 'Pregătim $_temp0 de aici pentru pachetul $region.';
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
      other: '$n în părțile $region $range',
      one: '$n în partea $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de povești',
      few: '$n povești',
      one: '$n poveste',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de povești',
      few: '$n povești',
      one: '$n poveste',
    );
    return '$_temp0 gratis';
  }

  @override
  String talesYouHave(int n) {
    return 'ai $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'încă $n pe drum',
      few: 'încă $n pe drum',
      one: 'încă $n pe drum',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Cine va fi în poveste?';

  @override
  String get castCaption =>
      'Atinge o carte pentru alt personaj. Șterge cartea cu crucea. Muzica și sunetele sunt mereu gata din pachetul țării; doar imaginea personajului este uneori desenată puțin mai târziu.';

  @override
  String get castAdd => 'Adaugă un personaj';

  @override
  String get castCount => 'Distribuția: ';

  @override
  String get castShuffleAll => 'Amestecă tot';

  @override
  String get next => 'Continuă →';

  @override
  String get shuffle => 'Amestecă';

  @override
  String get motifTaskTitle => 'Ce misiune?';

  @override
  String get motifProblemTitle => 'Ce problemă?';

  @override
  String get motifEndingTitle => 'Ce final?';

  @override
  String get motifTaskCaption => 'Atinge o carte ca să alegi misiunea eroului.';

  @override
  String get motifProblemCaption =>
      'Atinge o carte ca să alegi un obstacol sau un răufăcător.';

  @override
  String get motifEndingCaption =>
      'Atinge o carte ca să alegi un final fericit.';

  @override
  String get outlineTitle => 'Schiță';

  @override
  String get outlineSummary => 'Povestea pe scurt';

  @override
  String get outlineCharacters => 'Personaje';

  @override
  String get outlineTask => 'Misiune';

  @override
  String get outlineProblem => 'Problemă';

  @override
  String get outlineEnding => 'Sfârșit';

  @override
  String get outlineAgain => 'De la capăt';

  @override
  String get outlineTell => 'Povestesc →';

  @override
  String get outlineHero => 'Eroul';

  @override
  String get beatCastTitle => 'Cine este în poveste';

  @override
  String get beatTaskTitle => 'Ce și-a propus eroul';

  @override
  String get beatProblemTitle => 'Ce i s-a pus în cale';

  @override
  String get beatEndingTitle => 'Cum s-a terminat';

  @override
  String get beatCastCaption =>
      'Prezintă personajele: unde sunt, cum arată, ce au deosebit.';

  @override
  String get beatTaskCaption =>
      'Spune ce vrea eroul și de ce a pornit la drum.';

  @override
  String get beatProblemCaption =>
      'Pune ceva în calea lui. Să pară o vreme că nu va reuși.';

  @override
  String get beatEndingCaption =>
      'Du povestea până la capăt. Fără grabă: finalul este ce își amintește cel mai bine un copil.';

  @override
  String get narrNoEmbedder => 'modelul de indicii nu este în această versiune';

  @override
  String get narrGenericFallback =>
      'Din pachet nu e încă nimic pentru asta; un indiciu general:';

  @override
  String get narrNotComposed => 'Povestea aceasta nu mai este alcătuită.';

  @override
  String get narrComposeNew => 'Alcătuiește una nouă';

  @override
  String narrTitle(int i, int n) {
    return 'Povestești — $i din $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Cum legi: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Ce se întâmplă acum? (opțional, poți dicta)';

  @override
  String get narrHintNote =>
      'Indiciu — nu-l citi cu voce tare, folosește-l doar ca punct de plecare.';

  @override
  String get narrHintGeneric => 'general';

  @override
  String get narrHintMotif => 'pentru motiv';

  @override
  String get narrSoundsNote =>
      'Sunete — pune-le când se potrivesc cu povestea.';

  @override
  String get narrMoodTense => 'tensiune';

  @override
  String get narrMoodCalm => 'liniște';

  @override
  String get narrSearching => 'Caut…';

  @override
  String get narrHint => 'Dă-mi un indiciu';

  @override
  String get narrAnother => 'Încă unul';

  @override
  String get back => 'Înapoi';

  @override
  String get narrEnd => 'Sfârșit';

  @override
  String get narrNext => 'Mai departe →';

  @override
  String get narrGoodNight => 'Noapte bună.';

  @override
  String get narrGoodNightBody =>
      'Încă nu știm să facem o imagine de final și nici să salvăm în Bibliotecă — povestea aceasta nu pleacă nicăieri, rămâne între voi.';

  @override
  String get close => 'Închide';

  @override
  String get settingsRate => 'Evaluează aplicația';

  @override
  String get artExact => 'ilustrație · pentru acest motiv';

  @override
  String get artSimilar => 'ilustrație · scenă asemănătoare';

  @override
  String get artCard =>
      'cartea motivului · pentru acest pas nu avem încă o scenă';

  @override
  String get packDownloadFailed => 'Poveștile nu au putut fi descărcate.';

  @override
  String get packPartUnavailable => 'Această parte nu poate fi cumpărată acum.';

  @override
  String get packPurchasePending =>
      'Achiziția așteaptă aprobare. Partea va fi descărcată după ce e aprobată.';

  @override
  String get packPurchaseFailed => 'Achiziția nu s-a încheiat.';

  @override
  String get packScenesFailed => 'Imaginile nu au putut fi descărcate.';

  @override
  String get packNoDownloads => 'Descărcarea nu este disponibilă aici.';

  @override
  String get packOffline =>
      'Nu există conexiune la internet — încearcă din nou când ai semnal.';

  @override
  String get restoreNone => 'Acest cont nu are nicio achiziție.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de părți restaurate. Le poți descărca de pe planetă.',
      few: '$n părți restaurate. Le poți descărca de pe planetă.',
      one: '$n parte restaurată. O poți descărca de pe planetă.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Achizițiile nu au putut fi restaurate — încearcă din nou când ai semnal.';

  @override
  String get storageTitle => 'Povești descărcate';

  @override
  String get storageEmpty =>
      'Încă nimic — mai multe povești se descarcă de pe planetă.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de pachete',
      few: '$n pachete',
      one: '$n pachet',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Scene $iso';
  }

  @override
  String get storageFree => 'gratis';

  @override
  String get storageBought => 'cumpărat';

  @override
  String get storageDelete => 'Șterge';

  @override
  String storageScenesSubtitle(String size) {
    return 'O imagine pentru fiecare pas al povestirii · $size · gratis';
  }

  @override
  String get storageDownload => 'Descarcă';

  @override
  String get storageNothingFreed =>
      'Totul a fost folosit în ultimele 30 de zile.';

  @override
  String storageFreed(String size) {
    return '$size eliberați.';
  }

  @override
  String get storageFreeUp => 'Eliberează spațiu (nefolosit 30 de zile)';

  @override
  String get storageRestoring => 'Se restaurează achizițiile…';

  @override
  String get storageRestore => 'Restaurează achizițiile';

  @override
  String get decimalSeparator => ',';
}
