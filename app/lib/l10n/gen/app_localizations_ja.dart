// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => '惑星を読み込めませんでした。';

  @override
  String get globeLoading => '惑星を準備しています…';

  @override
  String get globeTitle => 'おはなしはどこの国から？';

  @override
  String get globeDownloadedTooltip => 'ダウンロード済みのおはなし';

  @override
  String get globeHintFar =>
      '惑星を回すか、国をタップしてください。緑の国にはコレクションのおはなしがあり、灰色の国はまだです。';

  @override
  String get globeHintNear => '国か建物をタップしてください。緑の国にはコレクションのおはなしがあり、灰色の国はまだです。';

  @override
  String get globeWhole => '惑星全体';

  @override
  String get globeZoomIn => '拡大';

  @override
  String get globeZoomOut => '縮小';

  @override
  String globeZoomInto(String region) {
    return '$regionを拡大 →';
  }

  @override
  String get globeTellHere => 'ここのおはなしを語る';

  @override
  String globeTellFrom(String from) {
    return '$fromのおはなしを語る →';
  }

  @override
  String get globeOpenSea => '大海原';

  @override
  String globeRegionCount(int n) {
    return '$nか国まとめて表示中。拡大して1つ選んでください。';
  }

  @override
  String get globeTurnToCountry => '惑星をどこかの国に向けて回してください。';

  @override
  String get globeNothingHere => 'ここのおはなしはまだありません。';

  @override
  String get globeSpin => '回す';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'パックからモチーフ$n件',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + パックから$n件';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: 'モチーフ$motifs件',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '$tales話から',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'ストアの応答待ち…';

  @override
  String offerDownloading(int percent) {
    return 'おはなしをダウンロード中… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n話');
    return '$nameを購入：$_temp0、$price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n話');
    return '$nameをダウンロード：$_temp0（無料）（$size）';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n話');
    return '$nameをダウンロード：$_temp0（$size）';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$nameをダウンロード';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n話');
    return 'ここのおはなし$_temp0を、$regionパック用に準備中です。';
  }

  @override
  String talesFreeCount(int n) {
    return '無料$n';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $rangeの中に$n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n話');
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n話');
    return '$_temp0（無料）';
  }

  @override
  String talesYouHave(int n) {
    return '所有：$n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'さらに$n話を準備中',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'おはなしに出てくるのはだれ？';

  @override
  String get castCaption =>
      'カードをタップすると別のキャラクターに変わります。×でカードを外せます。音楽と効果音はいつも国のパックから用意済みで、キャラクターの絵だけ少し遅れて描かれることがあります。';

  @override
  String get castAdd => 'キャラクターを追加';

  @override
  String get castCount => 'キャスト：';

  @override
  String get castShuffleAll => 'すべてシャッフル';

  @override
  String get next => '次へ →';

  @override
  String get shuffle => 'シャッフル';

  @override
  String get motifTaskTitle => 'どんな使命？';

  @override
  String get motifProblemTitle => 'どんな問題？';

  @override
  String get motifEndingTitle => 'どんな結末？';

  @override
  String get motifTaskCaption => 'カードをタップして、主人公の使命を選びましょう。';

  @override
  String get motifProblemCaption => 'カードをタップして、障害や悪者を選びましょう。';

  @override
  String get motifEndingCaption => 'カードをタップして、ハッピーエンドを選びましょう。';

  @override
  String get outlineTitle => 'あらすじ';

  @override
  String get outlineSummary => 'おはなしのあらすじ';

  @override
  String get outlineCharacters => '登場人物';

  @override
  String get outlineTask => '使命';

  @override
  String get outlineProblem => '問題';

  @override
  String get outlineEnding => 'おわり';

  @override
  String get outlineAgain => 'やり直す';

  @override
  String get outlineTell => '語る →';

  @override
  String get outlineHero => '主人公';

  @override
  String get beatCastTitle => '登場するのはだれ';

  @override
  String get beatTaskTitle => '主人公が決意したこと';

  @override
  String get beatProblemTitle => '行く手をはばんだもの';

  @override
  String get beatEndingTitle => 'どうなったか';

  @override
  String get beatCastCaption => '登場人物を紹介しましょう。どこにいて、どんな姿で、何が特別なのか。';

  @override
  String get beatTaskCaption => '主人公が何を望み、なぜ旅に出たのかを話しましょう。';

  @override
  String get beatProblemCaption => '主人公の行く手に何かを置きましょう。しばらくは無理そうに見えるように。';

  @override
  String get beatEndingCaption => '最後まで導きましょう。急がないで。子どもは結末をいちばんよく覚えています。';

  @override
  String get narrNoEmbedder => 'このバージョンにはヒントのモデルが含まれていません';

  @override
  String get narrGenericFallback => 'パックにはこれに合うものがまだありません。一般的なヒントです：';

  @override
  String get narrNotComposed => 'このおはなしはもう組み立てられていません。';

  @override
  String get narrComposeNew => '新しく組み立てる';

  @override
  String narrTitle(int i, int n) {
    return '語り中 — $i/$n';
  }

  @override
  String narrBridge(String bridge) {
    return 'つなぎ方：$bridge';
  }

  @override
  String get narrWhatsHappening => 'いま何が起きていますか？（任意・音声入力もできます）';

  @override
  String get narrHintNote => 'ヒント — 声に出して読まず、きっかけにしてください。';

  @override
  String get narrHintGeneric => '一般';

  @override
  String get narrHintMotif => 'モチーフ用';

  @override
  String get narrSoundsNote => '効果音 — 語りに合うときに鳴らしましょう。';

  @override
  String get narrMoodTense => '緊張';

  @override
  String get narrMoodCalm => '静けさ';

  @override
  String get narrSearching => '探しています…';

  @override
  String get narrHint => 'ヒントをください';

  @override
  String get narrAnother => 'もう1つ';

  @override
  String get back => '戻る';

  @override
  String get narrEnd => 'おわり';

  @override
  String get narrNext => '次へ →';

  @override
  String get narrGoodNight => 'おやすみなさい。';

  @override
  String get narrGoodNightBody =>
      '最後の絵やライブラリへの保存はまだできません。このおはなしはどこへも行かず、ふたりのあいだに残ります。';

  @override
  String get close => '閉じる';

  @override
  String get settingsRate => 'アプリを評価する';

  @override
  String get artExact => 'イラスト · このモチーフ用';

  @override
  String get artSimilar => 'イラスト · 似た場面';

  @override
  String get artCard => 'モチーフカード · このステップの場面はまだありません';

  @override
  String get packDownloadFailed => 'おはなしをダウンロードできませんでした。';

  @override
  String get packPartUnavailable => 'この巻は現在購入できません。';

  @override
  String get packPurchasePending => '購入は承認待ちです。承認されるとダウンロードされます。';

  @override
  String get packPurchaseFailed => '購入できませんでした。';

  @override
  String get packScenesFailed => '画像をダウンロードできませんでした。';

  @override
  String get packNoDownloads => 'ここではダウンロードできません。';

  @override
  String get packOffline => 'インターネットに接続されていません。電波のあるところでもう一度お試しください。';

  @override
  String get restoreNone => 'このアカウントには購入履歴がありません。';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n巻を復元しました。惑星からダウンロードできます。',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed => '購入を復元できませんでした。電波のあるところでもう一度お試しください。';

  @override
  String get storageTitle => 'ダウンロード済みのおはなし';

  @override
  String get storageEmpty => 'まだありません。ほかのおはなしは惑星からダウンロードします。';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nパック',
    );
    return '$_temp0、$size';
  }

  @override
  String storageScenes(String iso) {
    return '$isoの場面';
  }

  @override
  String get storageFree => '無料';

  @override
  String get storageBought => '購入済み';

  @override
  String get storageDelete => '削除';

  @override
  String storageScenesSubtitle(String size) {
    return '語りの各ステップに1枚の絵 · $size · 無料';
  }

  @override
  String get storageDownload => 'ダウンロード';

  @override
  String get storageNothingFreed => '過去30日間にすべて使われました。';

  @override
  String storageFreed(String size) {
    return '$sizeを解放しました。';
  }

  @override
  String get storageFreeUp => '空き容量を増やす（30日間未使用）';

  @override
  String get storageRestoring => '購入を復元しています…';

  @override
  String get storageRestore => '購入を復元';

  @override
  String get decimalSeparator => '.';
}
