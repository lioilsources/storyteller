// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Pohádkomat';

  @override
  String get globeLoadFailed => 'Не удалось загрузить планету.';

  @override
  String get globeLoading => 'Готовлю планету…';

  @override
  String get globeTitle => 'Откуда будет сказка?';

  @override
  String get globeDownloadedTooltip => 'Загруженные сказки';

  @override
  String get globeHintFar =>
      'Покрути планету или коснись страны. У зелёных стран уже есть сказки из нашей коллекции, у серых пока нет.';

  @override
  String get globeHintNear =>
      'Коснись страны или здания. У зелёных стран уже есть сказки из нашей коллекции, у серых пока нет.';

  @override
  String get globeWhole => 'Вся планета';

  @override
  String get globeZoomIn => 'Приблизить';

  @override
  String get globeZoomOut => 'Отдалить';

  @override
  String globeZoomInto(String region) {
    return 'Приблизить: $region →';
  }

  @override
  String get globeTellHere => 'Рассказать сказку отсюда';

  @override
  String globeTellFrom(String from) {
    return 'Рассказать сказку: $from →';
  }

  @override
  String get globeOpenSea => 'Открытое море';

  @override
  String globeRegionCount(int n) {
    return 'Стран вместе: $n. Приблизь и выбери одну.';
  }

  @override
  String get globeTurnToCountry => 'Поверни планету к какой-нибудь стране.';

  @override
  String get globeNothingHere => 'Отсюда у нас пока нет сказок.';

  @override
  String get globeSpin => 'Крутить';

  @override
  String motifsFromPack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n мотива из пакета',
      many: '$n мотивов из пакета',
      few: '$n мотива из пакета',
      one: '$n мотив из пакета',
    );
    return '$_temp0';
  }

  @override
  String plusFromPack(String base, int n) {
    return '$base + $n из пакета';
  }

  @override
  String motifsFromTales(int motifs, int tales) {
    String _temp0 = intl.Intl.pluralLogic(
      motifs,
      locale: localeName,
      other: '$motifs мотива',
      many: '$motifs мотивов',
      few: '$motifs мотива',
      one: '$motifs мотив',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tales,
      locale: localeName,
      other: 'из $tales сказки',
      many: 'из $tales сказок',
      few: 'из $tales сказок',
      one: 'из $tales сказки',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get offerWaitingStore => 'Жду магазин…';

  @override
  String offerDownloading(int percent) {
    return 'Загружаю сказки… $percent %';
  }

  @override
  String offerBuy(String name, int n, String price) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сказки',
      many: '$n сказок',
      few: '$n сказки',
      one: '$n сказка',
    );
    return 'Купить $name: $_temp0 за $price';
  }

  @override
  String offerDownloadFree(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сказки',
      many: '$n сказок',
      few: '$n сказки',
      one: '$n сказка',
    );
    return 'Загрузить $name: $_temp0 бесплатно ($size)';
  }

  @override
  String offerDownloadOwned(String name, int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сказки',
      many: '$n сказок',
      few: '$n сказки',
      one: '$n сказка',
    );
    return 'Загрузить $name: $_temp0 ($size)';
  }

  @override
  String offerDownloadTooltip(String name) {
    return 'Загрузить $name';
  }

  @override
  String talesComing(int n, String region) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сказки',
      many: '$n сказок',
      few: '$n сказки',
      one: '$n сказку',
    );
    return 'Готовим $_temp0 отсюда для пакета $region.';
  }

  @override
  String talesFreeCount(int n) {
    return 'бесплатно: $n';
  }

  @override
  String talesInParts(int n, int parts, String region, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      parts,
      locale: localeName,
      other: '$n в частях $region $range',
      one: '$n в части $region $range',
    );
    return '$_temp0';
  }

  @override
  String talesTotal(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сказки',
      many: '$n сказок',
      few: '$n сказки',
      one: '$n сказка',
    );
    return '$_temp0';
  }

  @override
  String talesTotalFree(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n сказки',
      many: '$n сказок',
      few: '$n сказки',
      one: '$n сказка',
    );
    return '$_temp0 бесплатно';
  }

  @override
  String talesYouHave(int n) {
    return 'у тебя $n';
  }

  @override
  String talesMoreComing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ещё $n готовится',
      many: 'ещё $n готовятся',
      few: 'ещё $n готовятся',
      one: 'ещё $n готовится',
    );
    return '$_temp0';
  }

  @override
  String get castTitle => 'Кто будет в сказке?';

  @override
  String get castCaption =>
      'Коснись карточки, чтобы получить другого героя. Убрать карточку можно крестиком. Музыка и звуки всегда готовы из пакета страны, только картинка героя иногда дорисовывается чуть позже.';

  @override
  String get castAdd => 'Добавить героя';

  @override
  String get castCount => 'Состав: ';

  @override
  String get castShuffleAll => 'Перемешать всех';

  @override
  String get next => 'Дальше →';

  @override
  String get shuffle => 'Перемешать';

  @override
  String get motifTaskTitle => 'Какое задание?';

  @override
  String get motifProblemTitle => 'Какая проблема?';

  @override
  String get motifEndingTitle => 'Какой конец?';

  @override
  String get motifTaskCaption =>
      'Коснись карточки, чтобы выбрать задание для героя.';

  @override
  String get motifProblemCaption =>
      'Коснись карточки, чтобы выбрать препятствие или злодея.';

  @override
  String get motifEndingCaption =>
      'Коснись карточки, чтобы выбрать счастливый конец.';

  @override
  String get outlineTitle => 'План';

  @override
  String get outlineSummary => 'Сказка в двух словах';

  @override
  String get outlineCharacters => 'Герои';

  @override
  String get outlineTask => 'Задание';

  @override
  String get outlineProblem => 'Проблема';

  @override
  String get outlineEnding => 'Конец';

  @override
  String get outlineAgain => 'Заново';

  @override
  String get outlineTell => 'Рассказываю →';

  @override
  String get outlineHero => 'Герой';

  @override
  String get beatCastTitle => 'Кто в ней участвует';

  @override
  String get beatTaskTitle => 'Что задумал герой';

  @override
  String get beatProblemTitle => 'Что встало на пути';

  @override
  String get beatEndingTitle => 'Чем всё закончилось';

  @override
  String get beatCastCaption =>
      'Представь героев: где они, как выглядят, что в них особенного.';

  @override
  String get beatTaskCaption =>
      'Скажи, чего хочет герой и почему он отправился в путь.';

  @override
  String get beatProblemCaption =>
      'Поставь что-нибудь у него на пути. Пусть на время покажется, что ничего не выйдет.';

  @override
  String get beatEndingCaption =>
      'Доведи сказку до конца. Не спеши: конец ребёнок запоминает лучше всего.';

  @override
  String get narrNoEmbedder => 'модели подсказок нет в этой сборке';

  @override
  String get narrGenericFallback =>
      'В пакете пока ничего нет на эту тему — общая подсказка:';

  @override
  String get narrNotComposed => 'Эта сказка больше не собрана.';

  @override
  String get narrComposeNew => 'Собрать новую';

  @override
  String narrTitle(int i, int n) {
    return 'Ты рассказываешь — $i из $n';
  }

  @override
  String narrBridge(String bridge) {
    return 'Как перейти: $bridge';
  }

  @override
  String get narrWhatsHappening =>
      'Что происходит прямо сейчас? (необязательно, можно надиктовать)';

  @override
  String get narrHintNote =>
      'Подсказка — не зачитывай её вслух, просто оттолкнись от неё.';

  @override
  String get narrHintGeneric => 'общая';

  @override
  String get narrHintMotif => 'к мотиву';

  @override
  String get narrSoundsNote =>
      'Звуки — включай, когда они подходят к рассказу.';

  @override
  String get narrMoodTense => 'напряжение';

  @override
  String get narrMoodCalm => 'покой';

  @override
  String get narrSearching => 'Ищу…';

  @override
  String get narrHint => 'Подскажи';

  @override
  String get narrAnother => 'Ещё одну';

  @override
  String get back => 'Назад';

  @override
  String get narrEnd => 'Конец';

  @override
  String get narrNext => 'Дальше →';

  @override
  String get narrGoodNight => 'Спокойной ночи.';

  @override
  String get narrGoodNightBody =>
      'Заключительную картинку и сохранение в Библиотеку мы пока не умеем — эта сказка никуда не уходит, она остаётся между вами.';

  @override
  String get close => 'Закрыть';

  @override
  String get settingsRate => 'Оценить приложение';

  @override
  String get artExact => 'иллюстрация · к этому мотиву';

  @override
  String get artSimilar => 'иллюстрация · похожая сцена';

  @override
  String get artCard => 'карточка мотива · сцены для этого шага у нас пока нет';

  @override
  String get packDownloadFailed => 'Не удалось загрузить сказки.';

  @override
  String get packPartUnavailable => 'Эту часть сейчас нельзя купить.';

  @override
  String get packPurchasePending =>
      'Покупка ждёт подтверждения. Часть загрузится, когда оно придёт.';

  @override
  String get packPurchaseFailed => 'Покупка не удалась.';

  @override
  String get packScenesFailed => 'Не удалось загрузить картинки.';

  @override
  String get packNoDownloads => 'Загрузка здесь недоступна.';

  @override
  String get packOffline =>
      'Нет подключения к интернету — попробуй ещё раз, когда появится сигнал.';

  @override
  String get restoreNone => 'На этом аккаунте нет покупок.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Восстановлено $n части. Загрузи их с планеты.',
      many: 'Восстановлено $n частей. Загрузи их с планеты.',
      few: 'Восстановлено $n части. Загрузи их с планеты.',
      one: 'Восстановлена $n часть. Загрузи её с планеты.',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Не удалось восстановить покупки — попробуй ещё раз, когда появится сигнал.';

  @override
  String get storageTitle => 'Загруженные сказки';

  @override
  String get storageEmpty =>
      'Пока ничего — новые сказки загружаются с планеты.';

  @override
  String storageSummary(int n, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n пакета',
      many: '$n пакетов',
      few: '$n пакета',
      one: '$n пакет',
    );
    return '$_temp0, $size';
  }

  @override
  String storageScenes(String iso) {
    return 'Сцены: $iso';
  }

  @override
  String get storageFree => 'бесплатно';

  @override
  String get storageBought => 'куплено';

  @override
  String get storageDelete => 'Удалить';

  @override
  String storageScenesSubtitle(String size) {
    return 'Картинка к каждому шагу рассказа · $size · бесплатно';
  }

  @override
  String get storageDownload => 'Загрузить';

  @override
  String get storageNothingFreed => 'Всё использовалось за последние 30 дней.';

  @override
  String storageFreed(String size) {
    return 'Освобождено: $size.';
  }

  @override
  String get storageFreeUp => 'Освободить место (не использовалось 30 дней)';

  @override
  String get storageRestoring => 'Восстанавливаю покупки…';

  @override
  String get storageRestore => 'Восстановить покупки';

  @override
  String get decimalSeparator => ',';
}
