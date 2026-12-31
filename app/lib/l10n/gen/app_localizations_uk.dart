// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Не вдалося завантажити планету.';

  @override
  String get globeLoading => 'Готую планету…';

  @override
  String get globeTitle => 'Звідки буде казка?';

  @override
  String get globeDownloadedTooltip => 'Завантажені казки';

  @override
  String get globeHintFar =>
      'Покрути планету або торкнися країни. У зелених країн уже є казки з нашої колекції, у сірих поки немає.';

  @override
  String get globeHintNear =>
      'Торкнися країни або споруди. У зелених країн уже є казки з нашої колекції, у сірих поки немає.';

  @override
  String get globeWhole => 'Вся планета';

  @override
  String get globeZoomIn => 'Наблизити';

  @override
  String get globeZoomOut => 'Віддалити';

  @override
  String globeZoomInto(String region) {
    return 'Наблизити: $region →';
  }

  @override
  String get globeTellHere => 'Розповісти казку звідси';

  @override
  String globeTellFrom(String from) {
    return 'Розповісти казку: $from →';
  }

  @override
  String get globeOpenSea => 'Відкрите море';

  @override
  String globeRegionCount(int n) {
    return 'Країн разом: $n. Наблизь і вибери одну.';
  }

  @override
  String get globeTurnToCountry => 'Поверни планету до якоїсь країни.';

  @override
  String get globeNothingHere => 'Звідси в нас поки немає казок.';

  @override
  String get globeSpin => 'Крутити';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n мотиву з пакета',
      many: '$n мотивів із пакета',
      few: '$n мотиви з пакета',
      one: '$n мотив із пакета',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n з пакета';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs мотиву',
      many: '$motifs мотивів',
      few: '$motifs мотиви',
      one: '$motifs мотив',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'з $tales казки',
      many: 'з $tales казок',
      few: 'з $tales казок',
      one: 'з $tales казки',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Чекаю на магазин…';

  @override
  String offerDownloading(int percent) {
    return 'Завантажую казки… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n казки',
      many: '$n казок',
      few: '$n казки',
      one: '$n казка',
    );
    return 'Купити $name: $_temp0 за $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n казки',
      many: '$n казок',
      few: '$n казки',
      one: '$n казка',
    );
    return 'Завантажити $name: $_temp0 безкоштовно ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n казки',
      many: '$n казок',
      few: '$n казки',
      one: '$n казка',
    );
    return 'Завантажити $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Завантажити $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n казки',
      many: '$n казок',
      few: '$n казки',
      one: '$n казку',
    );
    return 'Готуємо $_temp0 звідси для пакета $region.';
  }

  @override
  String talesFreeCount(int n) {
    return 'безкоштовно: $n';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n у частинах $region $range',
      one: '$n у частині $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n казки',
      many: '$n казок',
      few: '$n казки',
      one: '$n казка',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n казки',
      many: '$n казок',
      few: '$n казки',
      one: '$n казка',
    );
    return '$_temp0 безкоштовно';
  }

  @override
  String talesYouHave(int n) {
    return 'у тебе $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ще $n готується',
      many: 'ще $n готуються',
      few: 'ще $n готуються',
      one: 'ще $n готується',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Хто буде в казці?';

  @override
  String get castCaption =>
      'Торкнися картки, щоб отримати іншого героя. Прибрати картку можна хрестиком. Музика й звуки завжди готові з пакета країни, лише малюнок героя іноді домальовується трохи згодом.';

  @override
  String get castAdd => 'Додати героя';

  @override
  String get castCount => 'Склад: ';

  @override
  String get castShuffleAll => 'Перемішати всіх';

  @override
  String get next => 'Далі →';

  @override
  String get shuffle => 'Перемішати';

  @override
  String get motifTaskTitle => 'Яке завдання?';

  @override
  String get motifProblemTitle => 'Яка проблема?';

  @override
  String get motifEndingTitle => 'Який кінець?';

  @override
  String get motifTaskCaption =>
      'Торкнися картки, щоб вибрати завдання для героя.';

  @override
  String get motifProblemCaption =>
      'Торкнися картки, щоб вибрати перешкоду або лиходія.';

  @override
  String get motifEndingCaption =>
      'Торкнися картки, щоб вибрати щасливий кінець.';

  @override
  String get outlineTitle => 'План';

  @override
  String get outlineSummary => 'Казка в двох словах';

  @override
  String get outlineCharacters => 'Герої';

  @override
  String get outlineTask => 'Завдання';

  @override
  String get outlineProblem => 'Проблема';

  @override
  String get outlineEnding => 'Кінець';

  @override
  String get outlineAgain => 'Наново';

  @override
  String get outlineTell => 'Розповідаю →';

  @override
  String get outlineHero => 'Герой';

  @override
  String get beatCastTitle => 'Хто в ній бере участь';

  @override
  String get beatTaskTitle => 'Що задумав герой';

  @override
  String get beatProblemTitle => 'Що стало на шляху';

  @override
  String get beatEndingTitle => 'Чим усе закінчилося';

  @override
  String get beatCastCaption =>
      'Представ героїв: де вони, як виглядають, що в них особливого.';

  @override
  String get beatTaskCaption =>
      'Скажи, чого хоче герой і чому він вирушив у дорогу.';

  @override
  String get beatProblemCaption =>
      'Постав щось у нього на шляху. Нехай на мить здасться, що нічого не вийде.';

  @override
  String get beatEndingCaption =>
      'Доведи казку до кінця. Не поспішай: кінець дитина запам’ятовує найкраще.';

  @override
  String get narrNoEmbedder => 'моделі підказок немає в цій збірці';

  @override
  String get narrGenericFallback =>
      'У пакеті поки нічого на цю тему — загальна підказка:';

  @override
  String get narrNotComposed => 'Ця казка вже не зібрана.';

  @override
  String get narrComposeNew => 'Зібрати нову';

  @override
  String narrTitle(int i, int n) {
    return 'Ти розповідаєш — $i із $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Як перейти: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Що відбувається просто зараз? (необов’язково, можна надиктувати)';

  @override
  String get narrHintNote =>
      'Підказка — не читай її вголос, просто відштовхнися від неї.';

  @override
  String get narrHintGeneric => 'загальна';

  @override
  String get narrHintMotif => 'до мотиву';

  @override
  String get narrSoundsNote =>
      'Звуки — вмикай, коли вони пасують до розповіді.';

  @override
  String get narrMoodTense => 'напруга';

  @override
  String get narrMoodCalm => 'спокій';

  @override
  String get narrSearching => 'Шукаю…';

  @override
  String get narrHint => 'Підкажи';

  @override
  String get narrAnother => 'Ще одну';

  @override
  String get back => 'Назад';

  @override
  String get narrEnd => 'Кінець';

  @override
  String get narrNext => 'Далі →';

  @override
  String get narrGoodNight => 'На добраніч.';

  @override
  String get narrGoodNightBody =>
      'Завершальну картинку й збереження в Бібліотеку ми поки не вміємо — ця казка нікуди не йде, вона залишається між вами.';

  @override
  String get close => 'Закрити';

  @override
  String get settingsRate => 'Оцінити застосунок';

  @override
  String get artExact => 'ілюстрація · до цього мотиву';

  @override
  String get artSimilar => 'ілюстрація · схожа сцена';

  @override
  String get artCard =>
      'картка мотиву · сцени для цього кроку в нас поки немає';

  @override
  String get packDownloadFailed => 'Не вдалося завантажити казки.';

  @override
  String get packPartUnavailable => 'Цю частину зараз не можна купити.';

  @override
  String get packPurchasePending =>
      'Покупка чекає на підтвердження. Частина завантажиться, коли воно надійде.';

  @override
  String get packPurchaseFailed => 'Покупка не вдалася.';

  @override
  String get packScenesFailed => 'Не вдалося завантажити малюнки.';

  @override
  String get packNoDownloads => 'Завантаження тут недоступне.';

  @override
  String get packOffline =>
      'Немає підключення до інтернету — спробуй ще раз, коли з’явиться сигнал.';

  @override
  String get restoreNone => 'На цьому акаунті немає покупок.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Відновлено $n частини. Завантаж їх з планети.',
      many: 'Відновлено $n частин. Завантаж їх з планети.',
      few: 'Відновлено $n частини. Завантаж їх з планети.',
      one: 'Відновлено $n частину. Завантаж її з планети.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Не вдалося відновити покупки — спробуй ще раз, коли з’явиться сигнал.';

  @override
  String get storageTitle => 'Завантажені казки';

  @override
  String get storageEmpty =>
      'Поки нічого — нові казки завантажуються з планети.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n пакета',
      many: '$n пакетів',
      few: '$n пакети',
      one: '$n пакет',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Сцени: $iso';
  }

  @override
  String get storageFree => 'безкоштовно';

  @override
  String get storageBought => 'куплено';

  @override
  String get storageDelete => 'Видалити';

  @override
  String storageScenesSubtitle(String size) {
    return 'Малюнок до кожного кроку розповіді · $size · безкоштовно';
  }

  @override
  String get storageDownload => 'Завантажити';

  @override
  String get storageNothingFreed => 'Усе використовувалося за останні 30 днів.';

  @override
  String storageFreed(String size) {
    return 'Звільнено: $size.';
  }

  @override
  String get storageFreeUp => 'Звільнити місце (не використовувалося 30 днів)';

  @override
  String get storageRestoring => 'Відновлюю покупки…';

  @override
  String get storageRestore => 'Відновити покупки';

  @override
  String get decimalSeparator => ',';
}
