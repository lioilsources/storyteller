// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => '행성을 불러오지 못했습니다.';

  @override
  String get globeLoading => '행성을 준비하는 중…';

  @override
  String get globeTitle => '동화는 어느 나라 이야기일까요?';

  @override
  String get globeDownloadedTooltip => '내려받은 동화';

  @override
  String get globeHintFar =>
      '행성을 돌리거나 나라를 눌러 보세요. 초록색 나라는 우리 컬렉션의 동화가 있고, 회색 나라는 아직 없습니다.';

  @override
  String get globeHintNear =>
      '나라나 건물을 눌러 보세요. 초록색 나라는 우리 컬렉션의 동화가 있고, 회색 나라는 아직 없습니다.';

  @override
  String get globeWhole => '행성 전체';

  @override
  String get globeZoomIn => '확대';

  @override
  String get globeZoomOut => '축소';

  @override
  String globeZoomInto(String region) {
    return '$region 확대 →';
  }

  @override
  String get globeTellHere => '여기 이야기 들려주기';

  @override
  String globeTellFrom(String from) {
    return '$from 이야기 들려주기 →';
  }

  @override
  String get globeOpenSea => '넓은 바다';

  @override
  String globeRegionCount(int n) {
    return '$n개 나라가 함께 있습니다. 확대해서 하나를 고르세요.';
  }

  @override
  String get globeTurnToCountry => '행성을 어느 나라 쪽으로 돌려 보세요.';

  @override
  String get globeNothingHere => '아직 이곳의 동화가 없습니다.';

  @override
  String get globeSpin => '돌리기';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '팩에서 모티프 $n개',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + 팩에서 $n개';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '모티프 $motifs개',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: '동화 $tales편에서',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => '스토어를 기다리는 중…';

  @override
  String offerDownloading(int percent) {
    return '동화 내려받는 중… $percent%';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '동화 $n편',
    );
    return '$name 구매: $_temp0, $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '동화 $n편',
    );
    return '$name 내려받기: $_temp0 무료 ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '동화 $n편',
    );
    return '$name 내려받기: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return '$name 내려받기';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n편');
    return '이곳의 동화 $_temp0을 $region 팩에 담기 위해 준비 중입니다.';
  }

  @override
  String talesFreeCount(int n) {
    return '무료 $n';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$region $range에 $n',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '동화 $n편',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '동화 $n편',
    );
    return '$_temp0 무료';
  }

  @override
  String talesYouHave(int n) {
    return '보유 $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n편 더 준비 중',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => '동화에 누가 나올까요?';

  @override
  String get castCaption =>
      '카드를 누르면 다른 캐릭터로 바뀝니다. 카드는 X로 지울 수 있습니다. 음악과 소리는 항상 나라 팩에서 준비되어 있고, 캐릭터 그림만 가끔 조금 늦게 그려집니다.';

  @override
  String get castAdd => '캐릭터 추가';

  @override
  String get castCount => '등장인물: ';

  @override
  String get castShuffleAll => '모두 섞기';

  @override
  String get next => '계속 →';

  @override
  String get shuffle => '섞기';

  @override
  String get motifTaskTitle => '어떤 임무?';

  @override
  String get motifProblemTitle => '어떤 문제?';

  @override
  String get motifEndingTitle => '어떤 결말?';

  @override
  String get motifTaskCaption => '카드를 눌러 주인공의 임무를 고르세요.';

  @override
  String get motifProblemCaption => '카드를 눌러 장애물이나 악당을 고르세요.';

  @override
  String get motifEndingCaption => '카드를 눌러 행복한 결말을 고르세요.';

  @override
  String get outlineTitle => '줄거리';

  @override
  String get outlineSummary => '동화 한눈에 보기';

  @override
  String get outlineCharacters => '등장인물';

  @override
  String get outlineTask => '임무';

  @override
  String get outlineProblem => '문제';

  @override
  String get outlineEnding => '끝';

  @override
  String get outlineAgain => '다시';

  @override
  String get outlineTell => '들려줄게요 →';

  @override
  String get outlineHero => '주인공';

  @override
  String get beatCastTitle => '누가 나오는지';

  @override
  String get beatTaskTitle => '주인공이 마음먹은 것';

  @override
  String get beatProblemTitle => '앞을 가로막은 것';

  @override
  String get beatEndingTitle => '어떻게 끝났는지';

  @override
  String get beatCastCaption => '등장인물을 소개해 주세요. 어디에 있고, 어떻게 생겼고, 무엇이 특별한지.';

  @override
  String get beatTaskCaption => '주인공이 무엇을 원하고 왜 길을 떠났는지 말해 주세요.';

  @override
  String get beatProblemCaption => '주인공의 길에 무언가를 놓아 주세요. 한동안은 안 될 것처럼 보이게요.';

  @override
  String get beatEndingCaption => '끝까지 이끌어 주세요. 서두르지 마세요. 아이는 결말을 가장 오래 기억합니다.';

  @override
  String get narrNoEmbedder => '이 빌드에는 힌트 모델이 포함되어 있지 않습니다';

  @override
  String get narrGenericFallback => '팩에는 아직 이에 맞는 것이 없습니다. 일반적인 힌트입니다:';

  @override
  String get narrNotComposed => '이 동화는 더 이상 구성되어 있지 않습니다.';

  @override
  String get narrComposeNew => '새로 구성하기';

  @override
  String narrTitle(int i, int n) {
    return '들려주는 중 — $i/$n';
  }

  @override
  String narrBridge(String bridge) {
    return '이어 가는 법: $bridge';
  }

  @override
  String get narrWhatsHappening => '지금 무슨 일이 일어나고 있나요? (선택 사항, 말로 입력 가능)';

  @override
  String get narrHintNote => '힌트 — 소리 내어 읽지 말고 실마리로만 쓰세요.';

  @override
  String get narrHintGeneric => '일반';

  @override
  String get narrHintMotif => '모티프용';

  @override
  String get narrSoundsNote => '소리 — 이야기에 어울릴 때 재생하세요.';

  @override
  String get narrMoodTense => '긴장';

  @override
  String get narrMoodCalm => '평온';

  @override
  String get narrSearching => '찾는 중…';

  @override
  String get narrHint => '힌트 주세요';

  @override
  String get narrAnother => '하나 더';

  @override
  String get back => '이전';

  @override
  String get narrEnd => '끝';

  @override
  String get narrNext => '다음 →';

  @override
  String get narrGoodNight => '잘 자요.';

  @override
  String get narrGoodNightBody =>
      '마지막 그림과 라이브러리 저장은 아직 지원하지 않습니다. 이 동화는 어디로도 가지 않고 두 사람 사이에 남습니다.';

  @override
  String get close => '닫기';

  @override
  String get settingsRate => '앱 평가하기';

  @override
  String get artExact => '일러스트 · 이 모티프용';

  @override
  String get artSimilar => '일러스트 · 비슷한 장면';

  @override
  String get artCard => '모티프 카드 · 이 단계의 장면은 아직 없습니다';

  @override
  String get packDownloadFailed => '동화를 내려받지 못했습니다.';

  @override
  String get packPartUnavailable => '이 파트는 지금 구매할 수 없습니다.';

  @override
  String get packPurchasePending => '구매 승인을 기다리는 중입니다. 승인되면 파트가 내려받아집니다.';

  @override
  String get packPurchaseFailed => '구매가 완료되지 않았습니다.';

  @override
  String get packScenesFailed => '그림을 내려받지 못했습니다.';

  @override
  String get packNoDownloads => '여기서는 내려받을 수 없습니다.';

  @override
  String get packOffline => '인터넷에 연결되어 있지 않습니다. 신호가 잡히면 다시 시도하세요.';

  @override
  String get restoreNone => '이 계정에는 구매 내역이 없습니다.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n개 파트를 복원했습니다. 행성에서 내려받을 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed => '구매를 복원하지 못했습니다. 신호가 잡히면 다시 시도하세요.';

  @override
  String get storageTitle => '내려받은 동화';

  @override
  String get storageEmpty => '아직 없습니다. 더 많은 동화는 행성에서 내려받습니다.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '팩 $n개',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return '$iso 장면';
  }

  @override
  String get storageFree => '무료';

  @override
  String get storageBought => '구매함';

  @override
  String get storageDelete => '삭제';

  @override
  String storageScenesSubtitle(String size) {
    return '이야기의 각 단계마다 그림 한 장 · $size · 무료';
  }

  @override
  String get storageDownload => '내려받기';

  @override
  String get storageNothingFreed => '최근 30일 안에 모두 사용했습니다.';

  @override
  String storageFreed(String size) {
    return '$size를 확보했습니다.';
  }

  @override
  String get storageFreeUp => '공간 확보 (30일간 미사용)';

  @override
  String get storageRestoring => '구매 복원 중…';

  @override
  String get storageRestore => '구매 복원';

  @override
  String get decimalSeparator => '.';
}
