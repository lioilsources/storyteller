// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => '星球加载失败。';

  @override
  String get globeLoading => '正在准备星球…';

  @override
  String get globeTitle => '童话来自哪里？';

  @override
  String get globeDownloadedTooltip => '已下载的童话';

  @override
  String get globeHintFar => '转动星球或点一下国家。绿色的国家已有我们收集的童话，灰色的还没有。';

  @override
  String get globeHintNear => '点一下国家或建筑。绿色的国家已有我们收集的童话，灰色的还没有。';

  @override
  String get globeWhole => '整个星球';

  @override
  String get globeZoomIn => '放大';

  @override
  String get globeZoomOut => '缩小';

  @override
  String globeZoomInto(String region) {
    return '放大查看$region →';
  }

  @override
  String get globeTellHere => '讲一个这里的童话';

  @override
  String globeTellFrom(String from) {
    return '讲一个来自$from的童话 →';
  }

  @override
  String get globeOpenSea => '茫茫大海';

  @override
  String globeRegionCount(int n) {
    return '$n个国家在一起。放大后选一个。';
  }

  @override
  String get globeTurnToCountry => '把星球转向某个国家。';

  @override
  String get globeNothingHere => '我们还没有来自这里的童话。';

  @override
  String get globeSpin => '转动';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '资源包中的$n个母题',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base，另有资源包中的$n个';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs个母题',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '来自$tales篇童话',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => '正在等待商店…';

  @override
  String offerDownloading(int percent) {
    return '正在下载童话… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童话',
    );
    return '购买$name：$_temp0，$price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童话',
    );
    return '下载$name：$_temp0（免费）（$size）';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童话',
    );
    return '下载$name：$_temp0（$size）';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '下载$name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n篇');
    return '正在为$region资源包准备$_temp0来自这里的童话。';
  }

  @override
  String talesFreeCount(int n) {
    return '免费$n篇';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range中有$n篇',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童话',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童话',
    );
    return '$_temp0（免费）';
  }

  @override
  String talesYouHave(int n) {
    return '你已有$n篇';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '还有$n篇在准备中',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => '童话里会有谁？';

  @override
  String get castCaption =>
      '点一下卡片可换一个角色，点叉号可删除卡片。音乐和音效始终由该国家的资源包准备好，只有角色的图片有时会稍晚一点才画好。';

  @override
  String get castAdd => '添加角色';

  @override
  String get castCount => '角色阵容：';

  @override
  String get castShuffleAll => '全部重新洗牌';

  @override
  String get next => '继续 →';

  @override
  String get shuffle => '洗牌';

  @override
  String get motifTaskTitle => '什么任务？';

  @override
  String get motifProblemTitle => '什么问题？';

  @override
  String get motifEndingTitle => '什么结局？';

  @override
  String get motifTaskCaption => '点一下卡片，为主人公选择任务。';

  @override
  String get motifProblemCaption => '点一下卡片，选择一个障碍或反派。';

  @override
  String get motifEndingCaption => '点一下卡片，选择一个圆满的结局。';

  @override
  String get outlineTitle => '提纲';

  @override
  String get outlineSummary => '童话概要';

  @override
  String get outlineCharacters => '角色';

  @override
  String get outlineTask => '任务';

  @override
  String get outlineProblem => '问题';

  @override
  String get outlineEnding => '完';

  @override
  String get outlineAgain => '重来';

  @override
  String get outlineTell => '我来讲 →';

  @override
  String get outlineHero => '主人公';

  @override
  String get beatCastTitle => '故事里有谁';

  @override
  String get beatTaskTitle => '主人公下定了什么决心';

  @override
  String get beatProblemTitle => '什么挡住了去路';

  @override
  String get beatEndingTitle => '结局如何';

  @override
  String get beatCastCaption => '介绍一下角色：他们在哪里，长什么样，有什么特别之处。';

  @override
  String get beatTaskCaption => '说说主人公想要什么，以及为什么出发。';

  @override
  String get beatProblemCaption => '在主人公的路上放点什么。让它暂时看上去行不通。';

  @override
  String get beatEndingCaption => '把故事讲到结尾。别着急，孩子对结局记得最牢。';

  @override
  String get narrNoEmbedder => '此版本不包含提示模型';

  @override
  String get narrGenericFallback => '资源包里暂时没有相关内容，这里是一条通用提示：';

  @override
  String get narrNotComposed => '这篇童话已经不在拼好的状态了。';

  @override
  String get narrComposeNew => '重新拼一篇';

  @override
  String narrTitle(int i, int n) {
    return '你在讲 — 第$i步，共$n步';
  }

  @override
  String narrBridge(String bridge) {
    return '怎么衔接：$bridge';
  }

  @override
  String get narrWhatsHappening => '现在发生了什么？（可不填，也可语音输入）';

  @override
  String get narrHintNote => '提示：不要大声念出来，只当作开头的灵感。';

  @override
  String get narrHintGeneric => '通用';

  @override
  String get narrHintMotif => '针对母题';

  @override
  String get narrSoundsNote => '音效：合适的时候再播放。';

  @override
  String get narrMoodTense => '紧张';

  @override
  String get narrMoodCalm => '平静';

  @override
  String get narrSearching => '正在查找…';

  @override
  String get narrHint => '给我提示';

  @override
  String get narrAnother => '再来一条';

  @override
  String get back => '返回';

  @override
  String get narrEnd => '完';

  @override
  String get narrNext => '下一步 →';

  @override
  String get narrGoodNight => '晚安。';

  @override
  String get narrGoodNightBody => '我们暂时还做不了结尾插图，也不能保存到资料库。这篇童话哪儿也不去，就留在你们之间。';

  @override
  String get close => '关闭';

  @override
  String get settingsRate => '给应用评分';

  @override
  String get artExact => '插图 · 对应这个母题';

  @override
  String get artSimilar => '插图 · 相似场景';

  @override
  String get artCard => '母题卡片 · 这一步暂时没有场景';

  @override
  String get packDownloadFailed => '童话下载失败。';

  @override
  String get packPartUnavailable => '这一部分暂时无法购买。';

  @override
  String get packPurchasePending => '购买正在等待批准，批准后会自动下载这一部分。';

  @override
  String get packPurchaseFailed => '购买未成功。';

  @override
  String get packScenesFailed => '图片下载失败。';

  @override
  String get packNoDownloads => '这里无法下载。';

  @override
  String get packOffline => '没有网络连接，信号恢复后再试。';

  @override
  String get restoreNone => '此账户没有任何购买记录。';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已恢复$n个部分，可以从星球上下载。',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed => '无法恢复购买，信号恢复后再试。';

  @override
  String get storageTitle => '已下载的童话';

  @override
  String get storageEmpty => '暂时没有，更多童话可从星球上下载。';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n个资源包',
    );
    return '$_temp0，$size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso的场景';
  }

  @override
  String get storageFree => '免费';

  @override
  String get storageBought => '已购买';

  @override
  String get storageDelete => '删除';

  @override
  String storageScenesSubtitle(String size) {
    return '讲述的每一步都配有一张图 · $size · 免费篇';
  }

  @override
  String get storageDownload => '下载';

  @override
  String get storageNothingFreed => '过去30天内的内容都用过。';

  @override
  String storageFreed(String size) {
    return '已释放$size。';
  }

  @override
  String get storageFreeUp => '释放空间（30天未使用）';

  @override
  String get storageRestoring => '正在恢复购买…';

  @override
  String get storageRestore => '恢复购买';

  @override
  String get decimalSeparator => '.';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => '星球載入失敗。';

  @override
  String get globeLoading => '正在準備星球…';

  @override
  String get globeTitle => '童話來自哪裡？';

  @override
  String get globeDownloadedTooltip => '已下載的童話';

  @override
  String get globeHintFar => '轉動星球或點一下國家。綠色的國家已有我們蒐集的童話，灰色的還沒有。';

  @override
  String get globeHintNear => '點一下國家或建築。綠色的國家已有我們蒐集的童話，灰色的還沒有。';

  @override
  String get globeWhole => '整個星球';

  @override
  String get globeZoomIn => '放大';

  @override
  String get globeZoomOut => '縮小';

  @override
  String globeZoomInto(String region) {
    return '放大查看$region →';
  }

  @override
  String get globeTellHere => '講一個這裡的童話';

  @override
  String globeTellFrom(String from) {
    return '講一個來自$from的童話 →';
  }

  @override
  String get globeOpenSea => '茫茫大海';

  @override
  String globeRegionCount(int n) {
    return '$n個國家在一起。放大後選一個。';
  }

  @override
  String get globeTurnToCountry => '把星球轉向某個國家。';

  @override
  String get globeNothingHere => '我們還沒有來自這裡的童話。';

  @override
  String get globeSpin => '轉動';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '資源包中的$n個母題',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base，另有資源包中的$n個';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs個母題',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '來自$tales篇童話',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => '正在等待商店…';

  @override
  String offerDownloading(int percent) {
    return '正在下載童話… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童話',
    );
    return '購買$name：$_temp0，$price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童話',
    );
    return '下載$name：$_temp0（免費）（$size）';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童話',
    );
    return '下載$name：$_temp0（$size）';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '下載$name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n篇');
    return '正在為$region資源包準備$_temp0來自這裡的童話。';
  }

  @override
  String talesFreeCount(int n) {
    return '免費$n篇';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range中有$n篇',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童話',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n篇童話',
    );
    return '$_temp0（免費）';
  }

  @override
  String talesYouHave(int n) {
    return '你已有$n篇';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '還有$n篇準備中',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => '童話裡會有誰？';

  @override
  String get castCaption =>
      '點一下卡片可換一個角色，點叉號可刪除卡片。音樂和音效一律由該國家的資源包準備好，只有角色的圖片有時會晚一點才畫好。';

  @override
  String get castAdd => '新增角色';

  @override
  String get castCount => '角色陣容：';

  @override
  String get castShuffleAll => '全部重新洗牌';

  @override
  String get next => '繼續 →';

  @override
  String get shuffle => '洗牌';

  @override
  String get motifTaskTitle => '什麼任務？';

  @override
  String get motifProblemTitle => '什麼問題？';

  @override
  String get motifEndingTitle => '什麼結局？';

  @override
  String get motifTaskCaption => '點一下卡片，為主角選擇任務。';

  @override
  String get motifProblemCaption => '點一下卡片，選擇一個障礙或反派。';

  @override
  String get motifEndingCaption => '點一下卡片，選擇一個圓滿的結局。';

  @override
  String get outlineTitle => '大綱';

  @override
  String get outlineSummary => '童話概要';

  @override
  String get outlineCharacters => '角色';

  @override
  String get outlineTask => '任務';

  @override
  String get outlineProblem => '問題';

  @override
  String get outlineEnding => '完';

  @override
  String get outlineAgain => '重來';

  @override
  String get outlineTell => '我來講 →';

  @override
  String get outlineHero => '主角';

  @override
  String get beatCastTitle => '故事裡有誰';

  @override
  String get beatTaskTitle => '主角下定了什麼決心';

  @override
  String get beatProblemTitle => '什麼擋住了去路';

  @override
  String get beatEndingTitle => '結局如何';

  @override
  String get beatCastCaption => '介紹一下角色：他們在哪裡，長什麼樣子，有什麼特別之處。';

  @override
  String get beatTaskCaption => '說說主角想要什麼，以及為什麼出發。';

  @override
  String get beatProblemCaption => '在主角的路上放點什麼。讓它暫時看起來行不通。';

  @override
  String get beatEndingCaption => '把故事講到結尾。別急，孩子對結局記得最牢。';

  @override
  String get narrNoEmbedder => '此版本不包含提示模型';

  @override
  String get narrGenericFallback => '資源包裡暫時沒有相關內容，這裡是一則通用提示：';

  @override
  String get narrNotComposed => '這篇童話已經不在拼好的狀態了。';

  @override
  String get narrComposeNew => '重新拼一篇';

  @override
  String narrTitle(int i, int n) {
    return '你在講 — 第$i步，共$n步';
  }

  @override
  String narrBridge(String bridge) {
    return '怎麼銜接：$bridge';
  }

  @override
  String get narrWhatsHappening => '現在發生了什麼？（可不填，也可語音輸入）';

  @override
  String get narrHintNote => '提示：不要大聲唸出來，只當作開頭的靈感。';

  @override
  String get narrHintGeneric => '通用';

  @override
  String get narrHintMotif => '針對母題';

  @override
  String get narrSoundsNote => '音效：合適的時候再播放。';

  @override
  String get narrMoodTense => '緊張';

  @override
  String get narrMoodCalm => '平靜';

  @override
  String get narrSearching => '正在尋找…';

  @override
  String get narrHint => '給我提示';

  @override
  String get narrAnother => '再來一則';

  @override
  String get back => '返回';

  @override
  String get narrEnd => '完';

  @override
  String get narrNext => '下一步 →';

  @override
  String get narrGoodNight => '晚安。';

  @override
  String get narrGoodNightBody => '我們暫時還做不了結尾插圖，也不能儲存到資料庫。這篇童話哪裡也不去，就留在你們之間。';

  @override
  String get close => '關閉';

  @override
  String get settingsRate => '為應用程式評分';

  @override
  String get artExact => '插圖 · 對應這個母題';

  @override
  String get artSimilar => '插圖 · 相似場景';

  @override
  String get artCard => '母題卡片 · 這一步暫時沒有場景';

  @override
  String get packDownloadFailed => '童話下載失敗。';

  @override
  String get packPartUnavailable => '這一部分暫時無法購買。';

  @override
  String get packPurchasePending => '購買正在等待核准，核准後會自動下載這一部分。';

  @override
  String get packPurchaseFailed => '購買未成功。';

  @override
  String get packScenesFailed => '圖片下載失敗。';

  @override
  String get packNoDownloads => '這裡無法下載。';

  @override
  String get packOffline => '沒有網路連線，訊號恢復後再試。';

  @override
  String get restoreNone => '此帳號沒有任何購買紀錄。';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已還原$n個部分，可以從星球上下載。',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed => '無法還原購買，訊號恢復後再試。';

  @override
  String get storageTitle => '已下載的童話';

  @override
  String get storageEmpty => '暫時沒有，更多童話可從星球上下載。';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n個資源包',
    );
    return '$_temp0，$size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso的場景';
  }

  @override
  String get storageFree => '免費';

  @override
  String get storageBought => '已購買';

  @override
  String get storageDelete => '刪除';

  @override
  String storageScenesSubtitle(String size) {
    return '講述的每一步都配有一張圖 · $size · 免費篇';
  }

  @override
  String get storageDownload => '下載';

  @override
  String get storageNothingFreed => '過去30天內的內容都用過。';

  @override
  String storageFreed(String size) {
    return '已釋放$size。';
  }

  @override
  String get storageFreeUp => '釋放空間（30天未使用）';

  @override
  String get storageRestoring => '正在還原購買…';

  @override
  String get storageRestore => '還原購買';

  @override
  String get decimalSeparator => '.';
}
