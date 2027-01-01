// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get a11yMirrorAddRepository => 'Добавить репозиторий';

  @override
  String get a11yMirrorActions => 'Действия с репозиторием';

  @override
  String get a11yMirrorCopyDiagnostic => 'Копировать сообщение об ошибке';

  @override
  String get a11yMirrorConfirm => 'Подтвердить';

  @override
  String get a11yMirrorCancel => 'Отмена';

  @override
  String get a11yMirrorRepositories => 'Список настроек зеркал репозиториев';

  @override
  String get mirrorRegionTitle => 'Регион зеркала';

  @override
  String get mirrorRegionAuto => 'Автоматически';

  @override
  String get mirrorRegionChina => 'Китай (CN)';

  @override
  String get mirrorRegionUnitedStates => 'США (US)';

  @override
  String get mirrorRegionEurope => 'Европа (EU)';

  @override
  String get mirrorRegionCustom => 'Другой регион';

  @override
  String get mirrorRegionCode => 'Код региона';

  @override
  String get mirrorRegionInvalid =>
      'Используйте буквы, цифры, дефисы и подчёркивания; начните с буквы или цифры.';

  @override
  String get mirrorConfigurationUnconfirmed =>
      'Настройки отправлены; состояние ещё не подтверждено';

  @override
  String get mirrorStatusUnknown => 'Состояние зеркала неизвестно';

  @override
  String get mirrorCustomRegionTitle => 'Выбрать регион зеркала';

  @override
  String a11yMirrorToggle(String repository) {
    return 'Переключатель зеркала для $repository';
  }

  @override
  String a11yMirrorRegion(String repository) {
    return 'Регион зеркала для $repository';
  }

  @override
  String get a11yMirrorDiagnostic => 'Диагностика настроек зеркала';

  @override
  String get a11yAnalysisRefresh => 'Обновить';

  @override
  String get a11yAnalysisRetry => 'Повторить попытку';

  @override
  String get a11yAnalysisCopy => 'Копировать';

  @override
  String get a11yAnalysisSort => 'Сортировка модулей';

  @override
  String get a11yAnalysisVersion => 'Установленная версия';

  @override
  String get analysisSpace => 'Анализ места';

  @override
  String get analysisApp => 'Место и зависимости';

  @override
  String get analysisRepository => 'Размер репозитория';

  @override
  String get analysisModulesTotal => 'Всего установленных модулей';

  @override
  String get analysisActual => 'Распределённая оценка';

  @override
  String get analysisExclusive => 'Исключительное';

  @override
  String get analysisShared => 'Общее';

  @override
  String get analysisLogical => 'Логическое';

  @override
  String get analysisDependencies => 'Окружение';

  @override
  String get analysisEmpty => 'Нет данных анализа';

  @override
  String get analysisSearch => 'Поиск модулей';

  @override
  String get analysisSort => 'Сортировка модулей';

  @override
  String get analysisAllocationNotice =>
      'Общие блоки распределяются между модулями. Эти значения не показывают место, освобождаемое при удалении.';

  @override
  String get analysisInstalledVersion => 'Установленная версия';

  @override
  String get analysisNoMatches => 'Нет подходящих модулей';

  @override
  String get analysisDescending => 'Сначала большие';

  @override
  String get a11yAnalysisArea => 'Анализ места';

  @override
  String get a11yAnalysisApp => 'Место и зависимости';

  @override
  String get appTitle => 'Магазин Linyaps — версия сообщества';

  @override
  String get linuxDesktopNameNightly =>
      'Магазин Linyaps — ночная версия сообщества';

  @override
  String get linuxDesktopGenericName => 'Магазин приложений';

  @override
  String get linuxDesktopComment =>
      'Просматривайте, устанавливайте и управляйте приложениями Linyaps';

  @override
  String get linuxDesktopCommentNightly =>
      'Ночная сборка для поиска, установки и управления приложениями Linyaps';

  @override
  String get linuxDesktopKeywords => 'linyaps;магазин;приложение;пакет;';

  @override
  String get linuxAppStreamDescription =>
      'Магазин для поиска, установки и управления приложениями Linyaps.';

  @override
  String get recommend => 'Рекомендации';

  @override
  String get allApps => 'Все приложения';

  @override
  String get ranking => 'Рейтинг';

  @override
  String get myApps => 'Мои приложения';

  @override
  String get update => 'Обновления';

  @override
  String get settings => 'Настройки';

  @override
  String get category => 'Категория';

  @override
  String get office => 'Офис';

  @override
  String get system => 'Система';

  @override
  String get develop => 'Разработка';

  @override
  String get entertainment => 'Развлечение';

  @override
  String get searchPlaceholder => 'Ищите приложения здесь';

  @override
  String get search => 'Поиск';

  @override
  String get refresh => 'Обновить';

  @override
  String get linglongRecommend => 'Рекомендации Linyaps';

  @override
  String get loading => 'Загрузка...';

  @override
  String get installing => 'Установка...';

  @override
  String get success => 'Успех';

  @override
  String get failed => 'Ошибка';

  @override
  String get cancel => 'Отмена';

  @override
  String get noMoreData => 'Больше нет данных';

  @override
  String get install => 'Установить';

  @override
  String get uninstall => 'Удалить';

  @override
  String get open => 'Открыть';

  @override
  String get update_action => 'Обновить';

  @override
  String get run => 'Запустить';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get viewDetail => 'Посмотреть детали';

  @override
  String get screenShots => 'Скриншоты';

  @override
  String get versionSelect => 'Выбор версии';

  @override
  String get versionNumber => 'Версия';

  @override
  String get appType => 'Тип приложения';

  @override
  String get channel => 'Канал';

  @override
  String get mode => 'Режим';

  @override
  String get repoSource => 'Источник репо';

  @override
  String get fileSize => 'Размер файла';

  @override
  String get downloadCount => 'Загрузки';

  @override
  String get operation => 'Операция';

  @override
  String get linglongProcess => 'Процессы Linyaps';

  @override
  String get baseSetting => 'Настройки';

  @override
  String get about => 'О приложении';

  @override
  String get envMissing => 'Отсутствует среда Linyaps';

  @override
  String get envMissingDetail =>
      'Компоненты Linyaps отсутствуют или устарели. Пожалуйста, сначала установите их.';

  @override
  String get autoInstall => 'Автоматическая установка';

  @override
  String get manualInstall => 'Ручная установка';

  @override
  String get recheck => 'Перепроверить';

  @override
  String get exitStore => 'Выход';

  @override
  String get errorNetwork => 'Ошибка сети';

  @override
  String get errorNetworkDetail =>
      'Пожалуйста, проверьте сетевое соединение и повторите попытку.';

  @override
  String get errorInstallFailed => 'Установка не удалась';

  @override
  String get errorUninstallFailed => 'Удаление не удалось';

  @override
  String get errorUpdateFailed => 'Обновление не удалось';

  @override
  String get errorUnknown => 'Неизвестная ошибка';

  @override
  String get retry => 'Повторить попытку';

  @override
  String get downloading => 'Загрузка...';

  @override
  String get downloadComplete => 'Загрузка завершена';

  @override
  String get installComplete => 'Установка завершена';

  @override
  String get uninstallComplete => 'Удаление завершено';

  @override
  String get updateComplete => 'Обновление завершено';

  @override
  String get noApps => 'Нет доступных приложений';

  @override
  String get noInstalledApps => 'Нет установленных приложений';

  @override
  String get noInstalledAppsHint =>
      'Вы еще не установили ни одно приложение Linyaps, ознакомьтесь с рекомендациями.';

  @override
  String get noUpdateApps => 'Нет доступных обновлений';

  @override
  String get version => 'Версия';

  @override
  String get size => 'Размер';

  @override
  String get description => 'Описание';

  @override
  String get developer => 'Разработчик';

  @override
  String get confirmDelete => 'Подтвердить удаление';

  @override
  String get confirmDeleteMessage =>
      'Вы уверены, что хотите удалить этот элемент? Это действие невозможно отменить.';

  @override
  String get confirmUninstall => 'Подтвердить удаление';

  @override
  String get confirmUninstallMessage =>
      'Вы уверены, что хотите удалить это приложение?';

  @override
  String get noData => 'Нет данных';

  @override
  String get noDataDescription => 'Здесь пока нет контента';

  @override
  String get pageNotFound => 'Страница не найдена';

  @override
  String get pageNotFoundDescription => 'К сожалению, эта страница не найдена';

  @override
  String get backToHome => 'На главную';

  @override
  String get searchApps => 'Поиск приложений...';

  @override
  String get languageSettings => 'Языковые настройки';

  @override
  String get themeSettings => 'Настройки темы';

  @override
  String get fontSettings => 'Настройки шрифта';

  @override
  String get cacheManagement => 'Управление кэшем';

  @override
  String get storeOptions => 'Параметры магазина';

  @override
  String get fontSettingsHint =>
      'Настройки системного шрифта остаются базовыми значениями, а приведенные ниже настройки накладываются сверху.';

  @override
  String get fontSizeAdjustment => 'Размер шрифта';

  @override
  String get fontWeightAdjustmentLabel => 'Вес шрифта';

  @override
  String get fontWeightLighter => 'Тоньше';

  @override
  String get fontWeightNormal => 'Стандартный';

  @override
  String get fontWeightBolder => 'Жирнее';

  @override
  String fontScalePercent(int percent) {
    return '$percent%';
  }

  @override
  String get checkUpdate => 'Проверьте наличие обновлений';

  @override
  String currentVersion(String version) {
    return 'Текущая версия: $version.';
  }

  @override
  String newVersionFound(String tagName, String currentVersion) {
    return 'Найдена новая версия $tagName, текущая версия $currentVersion';
  }

  @override
  String alreadyLatest(String version) {
    return 'Уже последняя версия $version';
  }

  @override
  String get checkingUpdate => 'Проверяем наличие обновлений...';

  @override
  String get goDownload => 'Перейти к загрузке';

  @override
  String get updateNow => 'Обновить сейчас';

  @override
  String get updateDetectingInstallation => 'Определяем способ установки...';

  @override
  String get updateResolvingAsset => 'Выбираем пакет обновления...';

  @override
  String get updateDownloading => 'Загружаем обновление...';

  @override
  String get updateVerifying => 'Проверяем обновление...';

  @override
  String get updateInstalling => 'Устанавливаем обновление...';

  @override
  String get updateSucceeded =>
      'Обновление установлено. Закройте приложение и откройте его снова, чтобы использовать новую версию.';

  @override
  String get updateFailed => 'Ошибка обновления';

  @override
  String get updateCancelled => 'Обновление отменено';

  @override
  String get updateRetry => 'Повторить';

  @override
  String get updateManualInstallHint =>
      'Автоматическое обновление недоступно. Установите новую версию вручную со страницы загрузки.';

  @override
  String get updateUnsupportedArch =>
      'Автоматическая установка не поддерживается для текущей архитектуры.';

  @override
  String get updateChecksumMissing =>
      'Отсутствует контрольная информация обновления. Установка отменена.';

  @override
  String get updateChecksumFailed =>
      'Проверка контрольной суммы обновления не удалась. Установка отменена.';

  @override
  String get cacheSize => 'Размер кэша';

  @override
  String get startupCheckUpdate => 'Проверяйте обновления магазина при запуске';

  @override
  String get startupCheckUpdateDesc =>
      'Проверяйте, доступна ли новая версия при каждом запуске';

  @override
  String get systemNotifications => 'Системные уведомления';

  @override
  String get systemNotificationsDescription =>
      'Показывать результат обновления в уведомлении на рабочем столе после завершения обновления всех.';

  @override
  String get userExperienceProgram =>
      'Программа улучшения пользовательского опыта';

  @override
  String get userExperienceProgramDesc =>
      'Отправлять анонимную статистику использования, чтобы помочь нам улучшать магазин';

  @override
  String get userExperienceProgramDialogIntro =>
      'Присоединяясь к программе улучшения пользовательского опыта, вы помогаете делать магазин Linglong лучше. Мы собираем лишь небольшой объём анонимной информации, чтобы улучшать рекомендации приложений и опыт загрузки:';

  @override
  String get userExperienceProgramDialogItemIdentity =>
      'Анонимный идентификатор устройства (случайная строка, которая не может вас идентифицировать)';

  @override
  String get userExperienceProgramDialogItemSystem =>
      'Архитектура системы, версия ОС и сведения о ядре, имя хоста и версия окружения Linglong';

  @override
  String get userExperienceProgramDialogItemApps =>
      'Список установленных приложений Linglong, а также сведения об установке, обновлении и удалении';

  @override
  String get userExperienceProgramDialogItemNetwork =>
      'Сетевой адрес (только для региональной статистики)';

  @override
  String get userExperienceProgramDialogFooter =>
      'Эти сведения не связаны с вашей реальной личностью и не используются для вашей идентификации. Вы можете в любой момент выключить переключатель — после этого никакие данные отправляться не будут.';

  @override
  String get a11yUserExperienceProgramInfo =>
      'Посмотреть, какую информацию собирает программа улучшения пользовательского опыта';

  @override
  String updateBatchAllSucceededTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Обновлено $count приложения',
      many: 'Обновлено $count приложений',
      few: 'Обновлено $count приложения',
      one: 'Обновлено $count приложение',
    );
    return '$_temp0';
  }

  @override
  String get updateBatchFinishedTitle => 'Пакетное обновление завершено';

  @override
  String get updateBatchNoSuccessTitle => 'Не удалось обновить приложения';

  @override
  String updateBatchResultSummary(String summary) {
    return 'Результат: $summary';
  }

  @override
  String get updateBatchResultSeparator => ',';

  @override
  String updateBatchSucceededCount(int count) {
    return 'Успешно: $count';
  }

  @override
  String updateBatchFailedCount(int count) {
    return 'С ошибкой: $count';
  }

  @override
  String updateBatchCancelledCount(int count) {
    return 'Отменено: $count';
  }

  @override
  String updateBatchInterruptedCount(int count) {
    return 'Прервано: $count';
  }

  @override
  String get updateBatchAppNameSeparator => ',';

  @override
  String updateBatchUpdatedApps(String names) {
    return 'Обновлено: $names.';
  }

  @override
  String updateBatchUpdatedAppsOverflow(String names, int remainingCount) {
    return 'Обновлено: $names и еще $remainingCount.';
  }

  @override
  String get softwareRendering => 'Программный рендеринг';

  @override
  String get softwareRenderingEnabled => 'Программный рендеринг';

  @override
  String get hardwareRenderingEnabled => 'Аппаратный рендеринг';

  @override
  String get rendererModeDetecting =>
      'Определение текущего состояния рендеринга…';

  @override
  String get rendererModeDetectFailed =>
      'Текущее состояние рендеринга не удалось прочитать, но вы все равно можете сохранить настройки для следующего запуска.';

  @override
  String rendererModeCurrentStatus(Object mode, Object reason) {
    return 'Сейчас используется режим «$mode». $reason';
  }

  @override
  String rendererModeReasonEnvironment(Object value) {
    return 'Рендеринг контролируется переменной среды $value.';
  }

  @override
  String get rendererModeReasonUserPreference =>
      'Сохраненная настройка в настоящее время действует.';

  @override
  String get rendererModeReasonCpuFallback =>
      'Программный рендеринг на этом устройстве включен по умолчанию для лучшей совместимости.';

  @override
  String get rendererModeReasonDefault =>
      'Аппаратный рендеринг на этом устройстве включен по умолчанию.';

  @override
  String rendererModeEnvLocked(Object value) {
    return 'Обнаружена переменная среды $value. Рендеринг контролируется системной средой и не может быть изменен здесь.';
  }

  @override
  String rendererModeNextLaunchStatus(Object mode) {
    return 'При следующем запуске приложение будет использовать $mode.';
  }

  @override
  String get rendererModeWhitelistHint =>
      'На этом устройстве рекомендуется программный рендеринг для более стабильного вывода изображения.';

  @override
  String get rendererModeHardwareRiskHint =>
      'Аппаратный рендеринг будет использован при следующем запуске. Если интерфейс отображается неправильно, используйте команду ниже для восстановления.';

  @override
  String get rendererModeDisableWarningTitle =>
      'Подтвердите отключение программного рендеринга';

  @override
  String get rendererModeDisableWarningMessage =>
      'Если на этом устройстве отключен программный рендеринг, приложение может отображаться неправильно. Для большей стабильности рекомендуется оставить включенным программный рендеринг.';

  @override
  String rendererModeDetectedCpu(Object cpu) {
    return 'Обнаруженный процессор: $cpu';
  }

  @override
  String get rendererModeDisableBlackScreenHint =>
      'Если приложение не отображается правильно при следующем запуске, выполните приведенную ниже команду в терминале, а затем снова откройте приложение.';

  @override
  String get rendererModeDataDirectoryLabel => 'Каталог данных';

  @override
  String get rendererModeDeleteCommandLabel => 'Удалить команду';

  @override
  String get rendererModeSaveCommandHint =>
      'Скопируйте и сохраните эту команду сейчас, чтобы вы могли восстановить приложение, если оно больше не отображается правильно.';

  @override
  String get rendererModeDisableConfirm => 'Продолжить';

  @override
  String get rendererModeSavedSoftware =>
      'Программный рендеринг включен для следующего запуска.';

  @override
  String get rendererModeSavedHardware =>
      'Аппаратный рендеринг включен для следующего запуска.';

  @override
  String get rendererModeSaveFailed =>
      'Не удалось сохранить настройки рендеринга. Пожалуйста, попробуйте еще раз.';

  @override
  String get showBaseServices => 'Показать базовые службы времени выполнения';

  @override
  String get autoPruneDependencies =>
      'Автоматически удалять неиспользуемые зависимости';

  @override
  String get autoPruneDependenciesDescription =>
      'Linyaps очищает зависимости после обновления или удаления. Отключение сохраняет зависимости, но не гарантирует сохранение старых версий приложений.';

  @override
  String get a11yAutoPruneDependencies =>
      'Автоматически удалять неиспользуемые зависимости';

  @override
  String get showBaseServicesDesc =>
      'Показывать базовые службы времени выполнения в списке установленных.';

  @override
  String get cleanDeprecatedServices => 'Очистка устаревших базовых служб';

  @override
  String get cleanDeprecatedServicesDesc =>
      'Удалите неиспользуемые базовые службы среды выполнения, чтобы освободить место на диске.';

  @override
  String get checkNewVersion => 'Проверить новую версию';

  @override
  String get feedbackMenu => 'Обратная связь';

  @override
  String get officialWebsite => 'Официальный сайт';

  @override
  String get communityExchange => 'Сообщество';

  @override
  String get aboutDevelopers => 'Разработчики';

  @override
  String get feedbackTitle => 'Обратная связь';

  @override
  String get uploadLog => 'Также загрузите файл журнала';

  @override
  String get noPrivacyInfo =>
      'Журналы не содержат личной информации о конфиденциальности.';

  @override
  String get submitFeedback => 'Отправить';

  @override
  String get feedbackHint => 'Пожалуйста, опишите проблему';

  @override
  String get feedbackSuccess => 'Спасибо за ваш отзыв!';

  @override
  String get feedbackFailed =>
      'Не удалось отправить отзыв. Повторите попытку позже.';

  @override
  String get confirmExit => 'Подтвердить выход';

  @override
  String get exitWithInstalling =>
      'Есть текущие задачи по установке. Вы уверены, что хотите выйти?';

  @override
  String get exitBtn => 'Выход';

  @override
  String get downloadManager => 'Менеджер загрузок';

  @override
  String get downloadTaskStatusPending => 'Ожидание';

  @override
  String get downloadTaskStatusDownloading => 'Загрузка';

  @override
  String get downloadTaskStatusInstalling => 'Установка';

  @override
  String get downloadTaskStatusSuccess => 'Завершено';

  @override
  String get downloadTaskStatusFailed => 'Сбой';

  @override
  String get downloadTaskStatusCancelled => 'Отменено';

  @override
  String get downloadTaskStatusInterrupted => 'Прервано';

  @override
  String get downloadTaskStatusCurrent => 'Текущая задача';

  @override
  String get downloadWaitingForTask => 'Ожидание начала загрузки';

  @override
  String downloadRealtimeSpeed(String speed) {
    return 'Текущая скорость: $speed';
  }

  @override
  String downloadHistoryCount(int count) {
    return 'Записей: $count';
  }

  @override
  String ogInstallRequestReceived(String appName) {
    return 'Получен запрос на веб-установку $appName.';
  }

  @override
  String ogInstallEnqueued(String appName) {
    return 'В диспетчер загрузок добавлено: $appName.';
  }

  @override
  String get ogInstallInvalidLink =>
      'Невозможно распознать эту ссылку для веб-установки. Поддерживается только og://appId.';

  @override
  String get ogInstallEnvironmentUnavailable =>
      'Среда Linyaps недоступна, поэтому веб-установка пока не может начаться.';

  @override
  String ogInstallDuplicate(String appName) {
    return '$appName уже находится в диспетчере загрузок.';
  }

  @override
  String get ogInstallDetailFailed =>
      'Не удалось загрузить информацию о приложении. Установка не началась.';

  @override
  String ogInstallDetailFailedWithError(String error) {
    return 'Не удалось загрузить информацию о приложении. Установка не началась: $error';
  }

  @override
  String get clearRecords => 'Очистить записи';

  @override
  String get noDownloadTasks => 'Нет задач по загрузке';

  @override
  String cannotOpenLink(String url) {
    return 'Не удалось открыть ссылку: $url';
  }

  @override
  String get envCheckPassed => 'Установка завершена, проверка среды пройдена';

  @override
  String get envCheckFailed =>
      'Установка завершена, но среда по-прежнему работает некорректно. Проверьте её состояние.';

  @override
  String launching(String appName) {
    return 'Запускаем $appName...';
  }

  @override
  String launchFailed(String error) {
    return 'Запуск не удался: $error';
  }

  @override
  String copied(String value) {
    return 'Скопировано: $value';
  }

  @override
  String get shareLink => 'Делиться';

  @override
  String shareMessage(String name) {
    return 'Взгляните на \"$name\"';
  }

  @override
  String get linkCopied => 'Ссылка скопирована — поделитесь';

  @override
  String get shareFailed => 'Не удалось поделиться';

  @override
  String get createDesktopShortcut => 'Создать ярлык на рабочем столе';

  @override
  String get appDetailTitle => 'Подробности приложения';

  @override
  String get appNotFound => 'Информация о приложении не найдена';

  @override
  String get noVersionHistory => 'Нет истории версий';

  @override
  String get installedBadge => 'Установлено';

  @override
  String get versionInstallTargetMissing =>
      'Установленная версия не найдена. Обновите и повторите попытку.';

  @override
  String uninstallFailed(String result) {
    return 'Не удалось удалить: $result.';
  }

  @override
  String uninstallSuccess(String name) {
    return '$name удален.';
  }

  @override
  String uninstallError(String error) {
    return 'Ошибка удаления: $error.';
  }

  @override
  String get commandCopied =>
      'Команда скопирована в буфер обмена, вставьте и запустите в терминале.';

  @override
  String get copy => 'Копировать';

  @override
  String get copyLog => 'Копировать журнал';

  @override
  String get copySucceeded => 'Скопировано';

  @override
  String get copyErrorMessage => 'Копировать сообщение об ошибке';

  @override
  String get skipCheck => 'Пропустить проверку';

  @override
  String get loadFailed => 'Загрузка не удалась';

  @override
  String get shortcutCreated => 'Ярлык создан.';

  @override
  String get appComments => 'Комментарии';

  @override
  String get appCommentsEmpty =>
      'Комментариев пока нет. Оставьте первый комментарий.';

  @override
  String get commentInputHint =>
      'Поделитесь своим опытом использования этого приложения';

  @override
  String get submitComment => 'Опубликовать комментарий';

  @override
  String get commentVersionLabel => 'Версия';

  @override
  String get anonymousComment => 'Анонимный пользователь';

  @override
  String get commentHelpful => 'Полезный';

  @override
  String get commentNotHelpful => 'Не полезно';

  @override
  String get commentAnonymousHint =>
      'Анонимные комментарии отображаются в обратном хронологическом порядке.';

  @override
  String get commentSubmitSuccess => 'Комментарий отправлен';

  @override
  String commentSubmitFailed(String error) {
    return 'Не удалось отправить комментарий: $error.';
  }

  @override
  String shortcutCreateFailed(String error) {
    return 'Ошибка создания: $error';
  }

  @override
  String get envCheckTitle => 'Проверка среды';

  @override
  String get checkingLinglongEnv => 'Проверка среды Linyaps...';

  @override
  String get unknownStatus => 'Неизвестный статус';

  @override
  String get llCliVersion => 'Версия ll-cli';

  @override
  String get notDetected => 'Не обнаружен';

  @override
  String get errorMessage => 'Сообщение об ошибке';

  @override
  String get repoShowFailureTitle =>
      'Не удалось выполнить команду чтения репозитория';

  @override
  String repoShowFailureCommand(String command) {
    return 'Не удалось прочитать конфигурацию репозитория с помощью $command.';
  }

  @override
  String get repoShowFailureReason =>
      'Эта команда считывает конфигурацию репозитория через системный сервис org.deepin.linglong.PackageManager.service. Это может привести к сбою, если служба не запущена.';

  @override
  String get repoShowFailureInstalledQuestion =>
      'Вы уже установили среду приложения?';

  @override
  String get repoShowFailureRestartHint =>
      'Если ll-cli и среда приложения уже установлены, попробуйте перезапустить эту системную службу и проверьте еще раз.';

  @override
  String get restartPackageManagerService =>
      'Перезапустите org.deepin.linglong.PackageManager.service.';

  @override
  String get restartingPackageManagerService =>
      'Перезапуск org.deepin.linglong.PackageManager.service...';

  @override
  String get packageManagerServiceRestartPassed =>
      'Служба перезапущена, проверка среды пройдена';

  @override
  String get packageManagerServiceRestartStillFailed =>
      'Служба перезапущена, но среда по-прежнему ненормальна. Проверьте сведения об ошибке.';

  @override
  String packageManagerServiceRestartFailed(String error) {
    return 'Не удалось перезапустить службу: $error.';
  }

  @override
  String get installingLinglong => 'Установка...';

  @override
  String get openInstallLogDirectory => 'Открыть каталог журналов';

  @override
  String cannotOpenDirectory(String path) {
    return 'Невозможно открыть каталог: $path.';
  }

  @override
  String get appIntroduction => 'Введение в приложение';

  @override
  String get collapse => 'Свернуть';

  @override
  String get expandAll => 'Развернуть все';

  @override
  String get collapseCategories => 'Свернуть категории';

  @override
  String get expandCategories => 'Развернуть категории';

  @override
  String get packageName => 'Имя пакета';

  @override
  String get architecture => 'Архитектура';

  @override
  String get channelLabel => 'Канал';

  @override
  String get runtime => 'Время выполнения';

  @override
  String get license => 'Лицензия';

  @override
  String get homepage => 'Домашняя страница';

  @override
  String get appInfo => 'Информация о приложении';

  @override
  String get versionHistory => 'История версий';

  @override
  String get versionListLoadFailed =>
      'Не удалось загрузить список версий, повторите попытку.';

  @override
  String get versionListUpdateFailed =>
      'Не удалось обновить список версий. Показаны последние результаты.';

  @override
  String get uninstallApp => 'Удалить приложение';

  @override
  String uninstallConfirmMessage(String name) {
    return 'Вы уверены, что хотите удалить $name?\nДанные приложения будут удалены без возможности восстановления.';
  }

  @override
  String get noDescription => 'Нет описания';

  @override
  String get categoryLabel => 'Категория';

  @override
  String get searchNotFound => 'Похожие приложения не найдены';

  @override
  String get searchTryOtherKeywords => 'Попробуйте другие ключевые слова';

  @override
  String get searchInputHint => 'Введите ключевые слова в поле поиска выше';

  @override
  String get searchPressEnter => 'Нажмите Enter для поиска';

  @override
  String searchResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Найдено $count результата',
      many: 'Найдено $count результатов',
      few: 'Найдено $count результата',
      one: 'Найден $count результат',
    );
    return '$_temp0';
  }

  @override
  String get searchInstalledApps => 'Поиск установленных приложений';

  @override
  String get noMatchingApp => 'Подходящее приложение не найдено';

  @override
  String noMatchingAppHint(String query) {
    return 'Приложение для \"$query\" не найдено.';
  }

  @override
  String updateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Доступны обновления для $count приложения',
      many: 'Доступны обновления для $count приложений',
      few: 'Доступны обновления для $count приложений',
      one: 'Доступно обновление для $count приложения',
    );
    return '$_temp0';
  }

  @override
  String ignoredUpdatesCount(int count) {
    return 'Игнорируется ($count)';
  }

  @override
  String get ignoredUpdatesTitle => 'Игнорируемые обновления';

  @override
  String get ignoredUpdatesEmptyTitle => 'Нет игнорируемых приложений';

  @override
  String get ignoredUpdatesEmptyDescription =>
      'Используйте меню «Дополнительно» обновляемого приложения, чтобы скрыть будущие обновления.';

  @override
  String get ignoreAppUpdates => 'Игнорировать обновления для этого приложения';

  @override
  String get restoreUpdateNotifications =>
      'Восстановить оповещения об обновлениях';

  @override
  String ignoredVersion(String version) {
    return 'Версия при игнорировании: $version';
  }

  @override
  String ignoreUpdateSuccess(String appName) {
    return 'Будущие обновления для $appName игнорируются. Восстановите их из игнорируемого.';
  }

  @override
  String ignoreUpdateActiveTask(String appName) {
    return '$appName уже находится в очереди обновлений, и его пока нельзя игнорировать.';
  }

  @override
  String get ignoreUpdateFailed =>
      'Не удалось сохранить игнорируемую настройку обновления. Попробуйте еще раз.';

  @override
  String get ignoreUpdateInvalidApp =>
      'Это приложение нельзя игнорировать, поскольку его идентификатор недействителен.';

  @override
  String restoreUpdateSuccess(String appName) {
    return 'Оповещения об обновлениях восстановлены для $appName.';
  }

  @override
  String get restoreUpdateFailed =>
      'Не удалось восстановить оповещения об обновлениях. Попробуйте еще раз.';

  @override
  String get restoreUpdateRefreshFailed =>
      'Оповещения об обновлениях были восстановлены, но проверка обновлений не удалась. Повторите попытку позже.';

  @override
  String a11yManageIgnoredUpdates(int count) {
    return 'Управление игнорируемыми обновлениями, приложений: $count';
  }

  @override
  String a11yIgnoreAppUpdates(String appName) {
    return 'Игнорировать будущие обновления для $appName.';
  }

  @override
  String a11yUpdateAppMoreActions(String appName) {
    return 'Дополнительные действия по обновлению для $appName';
  }

  @override
  String a11yRestoreAppUpdates(String appName) {
    return 'Восстановить оповещения об обновлениях для $appName';
  }

  @override
  String a11yIgnoredUpdateItem(String appName, String appId, String version) {
    return '$appName, идентификатор приложения $appId, версия при игнорировании $version';
  }

  @override
  String get updating => 'Обновление...';

  @override
  String get updateAll => 'Обновить все';

  @override
  String get updateCheckFailed => 'Проверка обновлений не удалась';

  @override
  String get noUpdate => 'Нет обновлений';

  @override
  String get allAppsUpToDate => 'Все ваши приложения обновлены';

  @override
  String get noMore => 'Больше не надо';

  @override
  String get appTitleShort => 'Магазин Linyaps';

  @override
  String get detectingEnv => 'Проверка среды Linyaps...';

  @override
  String get stepEnvCheck => 'Проверка среды';

  @override
  String get stepAppLoad => 'Загрузка приложений';

  @override
  String get stepUpdateCheck => 'Проверка обновлений';

  @override
  String get stepQueueRecovery => 'Восстановление очереди';

  @override
  String get launchFailedTitle => 'Запуск не удался';

  @override
  String get skip => 'Пропускать';

  @override
  String get cannotGetVersion => 'Невозможно получить информацию о версии';

  @override
  String newVersionAvailable(String version, String current) {
    return 'Доступна новая версия $version!\nТекущая версия: $current';
  }

  @override
  String get languageZh => 'Китайский';

  @override
  String get languageSelfName => 'Русский';

  @override
  String get themeFollowSystem => 'Следовать за системой';

  @override
  String get themeLight => 'Светлый режим';

  @override
  String get themeDark => 'Темный режим';

  @override
  String get clearingCache => 'Очистка...';

  @override
  String get clearCache => 'Очистить кэш';

  @override
  String get clearCacheDesc =>
      'Очистка кэша может освободить место для хранения, но приведет к повторной загрузке значков приложений и некоторых данных.';

  @override
  String get clearCacheConfirm => 'Подтвердить очистку кэша';

  @override
  String get clearCacheMessage => 'Очистить весь кеш?';

  @override
  String get cacheCleared => 'Кэш очищен';

  @override
  String get clearCacheFailed => 'Не удалось очистить кэш';

  @override
  String get appVersion => 'Версия приложения';

  @override
  String get appCount => 'Всего приложений';

  @override
  String get operatingSystem => 'Операционная система';

  @override
  String get systemArch => 'Системная архитектура';

  @override
  String get linglongVersion => 'Версия Linyaps';

  @override
  String get checkNetwork => 'Пожалуйста, проверьте сеть и повторите попытку.';

  @override
  String get copyContainerCommand => 'Команда копирования контейнера';

  @override
  String get commandCopiedToClipboard => 'Команда скопирована в буфер обмена';

  @override
  String get copyAppId => 'Скопировать идентификатор приложения';

  @override
  String stopSuccess(String name) {
    return '$name остановлен';
  }

  @override
  String get stopFailed => 'Остановить не удалось';

  @override
  String get processRefreshFailed => 'Не удалось обновить список процессов...';

  @override
  String get noRunningApps => 'Нет запущенных приложений';

  @override
  String get notRefreshed => 'Не обновлено';

  @override
  String get lastRefresh => 'Последнее обновление';

  @override
  String get refreshing => 'Обновление...';

  @override
  String get appName => 'Имя приложения';

  @override
  String get versionNo => 'Версия';

  @override
  String get source => 'Источник';

  @override
  String get containerId => 'Идентификатор контейнера';

  @override
  String get appRunningTitle => 'Приложение работает';

  @override
  String get appRunningMessage => 'Приложение запущено, сначала закройте его';

  @override
  String get downgradeConfirm => 'Подтвердить переход на более раннюю версию';

  @override
  String get downgradeMessage =>
      'Целевая версия ниже. Подтвердить переход на более раннюю версию?';

  @override
  String get alreadyInstalledVersion => 'Эта версия установлена';

  @override
  String get waiting => 'Ожидание';

  @override
  String get completed => 'Завершено';

  @override
  String get remove => 'Удалить';

  @override
  String get feedbackCategories =>
      'Ошибка магазина, обновление приложения, проблема с приложением';

  @override
  String get feedbackCategory => 'Категория';

  @override
  String get overview => 'Обзор';

  @override
  String get overviewHint => 'Кратко опишите проблему';

  @override
  String get detailDescription => 'Подробное описание';

  @override
  String get none => 'Нет';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get minimize => 'Свернуть';

  @override
  String get restore => 'Восстановить';

  @override
  String get maximize => 'Максимизировать';

  @override
  String get close => 'Закрыть';

  @override
  String get goRecommend => 'Проверить рекомендации';

  @override
  String get processRefreshFailedHint =>
      'Не удалось обновить список процессов, показаны последние успешные данные';

  @override
  String get moreActions => 'Дополнительные действия';

  @override
  String appRunningUninstallMessage(String name) {
    return '$name в настоящее время работает. Перед удалением все экземпляры должны быть закрыты.\nПринудительно закрыть и удалить?';
  }

  @override
  String get forceCloseAndUninstall => 'Принудительно закрыть и удалить';

  @override
  String downgradeMessageWithVersion(
    String appName,
    String currentVersion,
    String targetVersion,
  ) {
    return '$appName v$currentVersion установлен, вы пытаетесь установить более раннюю версию v$targetVersion.\nПереход на более раннюю версию может вызвать проблемы, продолжить?';
  }

  @override
  String get confirmDowngrade => 'Подтвердить переход на более раннюю версию';

  @override
  String reinstallMessage(String appName, String version) {
    return '$appName v$version уже установлен.\nПереустановить (перезапишет существующую установку)?';
  }

  @override
  String get forceReinstall => 'Принудительная переустановка';

  @override
  String get installingLabel => 'Установка';

  @override
  String waitingCount(int count) {
    return 'Ожидание ($count)';
  }

  @override
  String get detailDescriptionHint => 'Подробно опишите проблему';

  @override
  String get linglongCommunity => 'Сообщество Linyaps';

  @override
  String appDeveloperAttribution(String developerGroup) {
    return 'Приложение разработано группой разработчиков сообщества deepin $developerGroup';
  }

  @override
  String get unknown => 'Неизвестный';

  @override
  String get copyPid => 'Копировать PID';

  @override
  String get copyContainerId => 'Копировать идентификатор контейнера';

  @override
  String get refreshProcessList => 'Обновить список процессов';

  @override
  String get stopProcess => 'Остановить процесс';

  @override
  String get checkUpdateNetworkError =>
      'Проверка обновлений не удалась, проверьте сетевое соединение';

  @override
  String get pruneServiceTitle => 'Удалить неиспользуемые компоненты?';

  @override
  String get pruneServiceMessage =>
      'Выполнит обрезку ll-cli, чтобы удалить все неиспользуемые базовые службы времени выполнения.\n\n Это освобождает место на диске, но для текущих операций может потребоваться повторная загрузка.';

  @override
  String get pruneServiceSuccess => 'Устаревшие базовые службы удалены.';

  @override
  String get pruneServiceFailed =>
      'Не удалось выполнить очистку. Повторите попытку позже.';

  @override
  String get clearCacheHint =>
      'Очистка кэша может освободить место для хранения, но может потребовать перезагрузки данных приложения.';

  @override
  String get pruneBaseServiceMessage =>
      'Очистка освободит место на диске за счёт удаления компонентов, которые больше не нужны приложениям.\n\nЕсли установлено несколько версий одного приложения, может остаться только одна. Чтобы сохранить все версии, нажмите «Отмена».';

  @override
  String get clean => 'Очистить';

  @override
  String get baseServiceCleaned => 'Устаревшие базовые службы удалены.';

  @override
  String get cleanFailed =>
      'Не удалось выполнить очистку. Повторите попытку позже.';

  @override
  String appCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложения',
      many: '$count приложений',
      few: '$count приложения',
      one: '$count приложение',
    );
    return '$_temp0';
  }

  @override
  String get llCliVersionLabel => 'Версия ll-cli';

  @override
  String get rankingTabDownload => 'Загрузки';

  @override
  String get rankingTabRising => 'Новые приложения';

  @override
  String get rankingTabUpdate => 'Обновления';

  @override
  String get rankingTabHot => 'Тенденции';

  @override
  String get sidebarAllApps => 'Все приложения';

  @override
  String get sidebarRanking => 'Рейтинг';

  @override
  String get installErrorGeneric => 'Установка не удалась';

  @override
  String get installErrorTimeout => 'Установка не удалась: тайм-аут выполнения';

  @override
  String get installCancelled => 'Установка отменена';

  @override
  String get installErrorUnknown => 'Установка не удалась: неизвестная ошибка.';

  @override
  String get installErrorAuthorizationCancelled =>
      'Для установки требуется авторизация администратора. Авторизация отменена.';

  @override
  String get installErrorHelperUnavailable =>
      'Компонент авторизации недоступен. Установку не удалось завершить.';

  @override
  String get installErrorAuthorizationDenied =>
      'Для установки требуется авторизация администратора, но запрос был отклонён.';

  @override
  String get passwordFreeInstallTitle => 'Установка без подтверждения пароля';

  @override
  String get passwordFreeInstallSubtitle =>
      'Не вводить пароль при установке и обновлении приложений; удаление и другие операции по-прежнему используют системные настройки авторизации.';

  @override
  String get passwordFreeInstallConfirmTitle =>
      'Включить установку без пароля?';

  @override
  String get passwordFreeInstallRiskDescription =>
      'После включения активные локальные пользователи смогут устанавливать и обновлять приложения Linglong без пароля; это также распространяется на терминал и другие программы. Программы неизвестного происхождения могут устанавливать или заменять приложения без вашего ведома; обновления также могут удалять старые версии и связанные данные. Отдельное удаление, ручная очистка и изменение системных настроек по-прежнему используют существующие настройки авторизации. Эта настройка действует для всего компьютера и сохраняется после удаления магазина; отключите её здесь, если она больше не нужна.';

  @override
  String get passwordFreeInstallConfirmAction => 'Я понимаю риски, включить';

  @override
  String get passwordFreeInstallCancelAction => 'Оставить текущую настройку';

  @override
  String get passwordFreeInstallEnabled => 'Установка без пароля включена';

  @override
  String get passwordFreeInstallDisabled =>
      'Настройка без пароля для этой функции отключена';

  @override
  String get passwordFreeInstallAuthCancelled =>
      'Авторизация не завершена, настройка не изменена';

  @override
  String get passwordFreeInstallNeedsSync =>
      'Показано последнее сохранённое состояние; при изменении системная настройка будет синхронизирована.';

  @override
  String get passwordFreeInstallRuleConflict =>
      'Системный файл правил конфликтует с шаблоном этой функции и не был изменён';

  @override
  String get passwordFreeInstallUnsupported =>
      'Текущее окружение не поддерживает изменение системных правил авторизации';

  @override
  String get passwordFreeInstallCacheSaveFailed =>
      'Системная настройка вступила в силу, но локальное состояние не сохранено';

  @override
  String get passwordFreeInstallFailed => 'Не удалось выполнить операцию';

  @override
  String get installErrorAppNotFoundRemote =>
      'Установка не удалась: приложение не найдено в удаленном репозитории.';

  @override
  String get installErrorAppNotFoundLocal =>
      'Установка не удалась: приложение не найдено локально';

  @override
  String get installFailed => 'Установка не удалась';

  @override
  String get installErrorAppNotInRemote =>
      'Установка не удалась: приложение отсутствует в удалённом репозитории.';

  @override
  String get installErrorSameVersion =>
      'Установка не удалась: та же версия уже установлена.';

  @override
  String get installErrorDowngrade =>
      'Установка не удалась: требуется переход на более раннюю версию';

  @override
  String get installErrorModuleVersionNotAllowed =>
      'Установка не удалась: версия не разрешена для модуля.';

  @override
  String get installErrorModuleRequiresApp =>
      'Установка не удалась: сначала установите приложение, а затем модуль.';

  @override
  String get installErrorModuleExists =>
      'Установка не удалась: модуль уже существует.';

  @override
  String get installErrorArchMismatch =>
      'Установка не удалась: несоответствие архитектуры.';

  @override
  String get installErrorModuleNotInRemote =>
      'Установка не удалась: модуль отсутствует в удалённом репозитории.';

  @override
  String get installErrorMissingErofs =>
      'Установка не удалась: отсутствует команда распаковки erofs.';

  @override
  String get installErrorUnsupportedFormat =>
      'Установка не удалась: неподдерживаемый формат файла.';

  @override
  String get installErrorNetwork => 'Установка не удалась: ошибка сети.';

  @override
  String get installErrorInvalidRef => 'Установка не удалась: неверная ссылка.';

  @override
  String get installErrorUnknownArch =>
      'Установка не удалась: неизвестная архитектура.';

  @override
  String installErrorCode(int code) {
    return 'Установка не удалась: код ошибки $code.';
  }

  @override
  String get installStatusStarting => 'Запуск установки';

  @override
  String get installStatusInstallingApp => 'Установка приложения';

  @override
  String get installStatusInstallingRuntime => 'Установка среды выполнения';

  @override
  String get installStatusInstallingBase => 'Установка базового пакета';

  @override
  String get installStatusDownloadingMeta => 'Загрузка метаданных';

  @override
  String get installStatusDownloadingFiles => 'Загрузка файлов';

  @override
  String get installStatusPostProcessing => 'Постинсталляционная обработка';

  @override
  String get installStatusCompleted => 'Установка завершена';

  @override
  String get installStatusProcessing => 'Обработка';

  @override
  String waitingForOperation(String operation) {
    return 'Жду $operation...';
  }

  @override
  String get operationInstall => 'Установить';

  @override
  String get operationUpdate => 'Обновить';

  @override
  String operationPreparing(String operation, String appId) {
    return 'Подготовка $operation $appId...';
  }

  @override
  String operationCancelled(String operation) {
    return '$operation отменен';
  }

  @override
  String operationCompleted(String operation) {
    return '$operation завершено';
  }

  @override
  String operationUnknown(String operation) {
    return 'Статус $operation неизвестен';
  }

  @override
  String operationConfirmFailed(String operation) {
    return 'Невозможно подтвердить результат $operation';
  }

  @override
  String operationTimeout(String operation) {
    return 'Тайм-аут $operation';
  }

  @override
  String operationFailed(String operation) {
    return '$operation не удалось';
  }

  @override
  String get taskCrashInterrupted => 'Приложение вылетело, задача прервана';

  @override
  String get taskCrashRetryHint =>
      'Приложение вышло из строя во время выполнения, повторите попытку.';

  @override
  String uninstallFailedWithError(String error) {
    return 'Не удалось удалить: $error.';
  }

  @override
  String uninstallException(String error) {
    return 'Исключение удаления: $error';
  }

  @override
  String stopFailedWithError(String error) {
    return 'Остановить не удалось: $error';
  }

  @override
  String stopException(String error) {
    return 'Ошибка остановки: $error';
  }

  @override
  String shortcutCreatedWithPath(String path) {
    return 'Ярлык создан: $path.';
  }

  @override
  String shortcutCreateFailedWithError(String error) {
    return 'Не удалось создать: $error.';
  }

  @override
  String pruneFailedWithError(String error) {
    return 'Очистка не удалась: $error.';
  }

  @override
  String pruneException(String error) {
    return 'Ошибка очистки: $error';
  }

  @override
  String get getVersionFailed => 'Не удалось получить версию';

  @override
  String get llCliNotInstalled => 'll-cli не установлен';

  @override
  String get uosEnvInstallHint =>
      'В UOS для установки среды Linyaps необходимо включить режим разработчика, а текущая учетная запись должна иметь права root («Настройки» > «Основные» > «Параметры разработчика» > «Войти в режим разработчика»). Если вы используете управляемые офисные устройства, проконсультируйтесь с ИТ-специалистом, прежде чем продолжить.';

  @override
  String get uosAppInstallFailureHint =>
      'Если вы используете UOS, убедитесь, что режим разработчика включен («Настройки» > «Основные» > «Параметры разработчика» > «Войти в режим разработчика»). Если вы используете управляемые офисные устройства, проконсультируйтесь с ИТ-специалистом, прежде чем продолжить.';

  @override
  String get appInfoUnavailable =>
      'Невозможно получить информацию о приложении';

  @override
  String shortcutCreateException(String error) {
    return 'Не удалось создать ярлык: $error.';
  }

  @override
  String get waitingForInstall => 'Ожидающий';

  @override
  String get cancelInstall => 'Отмена';

  @override
  String get uninstallBlockedTitle => 'Сейчас удалить нельзя';

  @override
  String uninstallBlockedMessage(String activeTaskName) {
    return 'Выполняется установка/обновление 「$activeTaskName」. Linyaps не поддерживает одновременную установку и удаление. Пожалуйста, дождитесь завершения текущей задачи или сначала отмените ее.';
  }

  @override
  String get iKnow => 'Понятно';

  @override
  String get viewDownloadManager => 'Посмотреть загрузки';

  @override
  String a11ySearchByTag(Object tag) {
    return 'Поиск по тегу: $tag';
  }

  @override
  String a11yRemoveSearchTag(Object tag) {
    return 'Удалить тег поиска: $tag';
  }

  @override
  String a11yInstallApp(Object appName) {
    return 'Установить $appName';
  }

  @override
  String a11yUpdateApp(Object appName) {
    return 'Обновить $appName';
  }

  @override
  String a11yOpenApp(Object appName) {
    return 'Открыть $appName';
  }

  @override
  String a11yUninstallApp(Object appName) {
    return 'Удалить $appName';
  }

  @override
  String get a11ySearchBox => 'Поиск приложений';

  @override
  String get a11ySearchInputHint => 'Введите ключевые слова для поиска';

  @override
  String get a11yCommentInputHint => 'Введите свой комментарий';

  @override
  String get a11ySidebarNav => 'Боковая панель навигации';

  @override
  String a11yAppCard(Object appName, Object version, Object status) {
    return '$appName, версия $version, $status';
  }

  @override
  String a11yRankingItem(Object rank, Object appName) {
    return 'Ранг #$rank, $appName';
  }

  @override
  String a11yProcessItem(Object name, Object pid) {
    return 'Процесс $name, ПИД $pid';
  }

  @override
  String a11yDownloadItem(Object appName, Object percent) {
    return 'Загрузка $appName, $percent%';
  }

  @override
  String get a11yRecommendPage => 'Рекомендации';

  @override
  String get a11yAllAppsPage => 'Все приложения';

  @override
  String get a11yRankingPage => 'Рейтинг';

  @override
  String get a11yMyAppsPage => 'Мои приложения';

  @override
  String get a11ySettingsPage => 'Настройки';

  @override
  String get a11yAppDetailPage => 'Подробности приложения';

  @override
  String get a11yScreenshotArea => 'Скриншоты';

  @override
  String get a11yCommentSection => 'Комментарии';

  @override
  String get a11yCarouselArea => 'Карусель';

  @override
  String get a11yAppListArea => 'Список приложений';

  @override
  String get a11ySidebarArea => 'Боковая панель';

  @override
  String get a11ySidebarResizeHandle => 'Изменить ширину боковой панели';

  @override
  String get a11ySidebarResizeHint =>
      'Перетащите или используйте клавиши со стрелками; двойной щелчок сбрасывает ширину';

  @override
  String get a11yMinimize => 'Свернуть';

  @override
  String get a11yMaximize => 'Максимизировать';

  @override
  String get a11yRestore => 'Восстановить';

  @override
  String get a11yClose => 'Закрыть';

  @override
  String get a11yPrevious => 'Предыдущий';

  @override
  String get a11yNext => 'Следующий';

  @override
  String get a11yTabSelected => 'выбрано';

  @override
  String get a11yTabNotSelected => 'не выбран';

  @override
  String get a11yStatusInstalled => 'установлен';

  @override
  String get a11yStatusUpdatable => 'доступно обновление';

  @override
  String get a11yStatusNotInstalled => 'не установлен';

  @override
  String get noAppsInCategory => 'В этой категории нет приложений';

  @override
  String get noRanking => 'Нет доступных рейтингов';

  @override
  String get noRecommend => 'Нет доступных рекомендаций';

  @override
  String get installTimeout =>
      'Тайм-аут установки: обновления прогресса отсутствуют в течение длительного периода.';

  @override
  String get downloadManagerSlowInstallHint =>
      'Если прогресс выглядит медленным, возможно, необходимые зависимости все еще устанавливаются. Пожалуйста, подождите еще немного…';

  @override
  String get dependencyProcessingSteps => 'Обработка зависимостей';

  @override
  String get dependencyCurrentlyProcessing => 'Обрабатывается';

  @override
  String get dependencyPreviouslyProcessed => 'Обработано ранее';

  @override
  String get loadingInstalledApps => 'Загрузка установленных приложений...';

  @override
  String get appDescriptionPlaceholder => 'Описание приложения';

  @override
  String get rankingTabNewUpload => 'Новые загрузки';

  @override
  String get rankingTabDownloadCount => 'Загрузки';

  @override
  String uploadedXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Загружено $count часа назад',
      many: 'Загружено $count часов назад',
      few: 'Загружено $count часа назад',
      one: 'Загружено $count час назад',
    );
    return '$_temp0';
  }

  @override
  String uploadedXDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Загружено $count дня назад',
      many: 'Загружено $count дней назад',
      few: 'Загружено $count дня назад',
      one: 'Загружено $count день назад',
    );
    return '$_temp0';
  }

  @override
  String uploadedOnDate(String date) {
    return 'Загружено на $date';
  }

  @override
  String downloadedXTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString загрузки',
      many: '$countString загрузок',
      few: '$countString загрузки',
      one: '$countString загрузка',
    );
    return '$_temp0';
  }

  @override
  String get repoManagementHintTitle => 'Только управление репозиторием';

  @override
  String get repoManagementHintMessage =>
      'Этот магазин может получать данные приложения только из официального стабильного репозитория. Не удаляйте стабильный репозиторий, иначе установка приложения не удастся.';

  @override
  String get envManagementTitle => 'Управление средой Linyaps';

  @override
  String get envManagementDescription =>
      'Проверка среды, управление репозиториями, восстановление базовых компонентов и перенос хранилища.';

  @override
  String get envManagementAnalysisTab => 'Среда';

  @override
  String get envManagementRepositoryTab => 'Репозитории';

  @override
  String get envManagementStorageTab => 'Хранилище';

  @override
  String get envManagementAnalyzing => 'Анализ среды Linyaps...';

  @override
  String get envManagementApplying => 'Применение операции...';

  @override
  String get envManagementNotAnalyzed => 'Анализ среды ещё не выполнен';

  @override
  String get envManagementHealthyTitle => 'Нет проблем, требующих внимания';

  @override
  String get envManagementHealthyMessage =>
      'Базовая среда Linyaps, репозитории и локальные данные исправны.';

  @override
  String get envManagementBaseEnvironment => 'Базовая среда';

  @override
  String get envManagementRepositoryMetric => 'Репозиторий';

  @override
  String get envManagementLocalData => 'Локальные данные';

  @override
  String get envManagementStorageLocation => 'Место хранения';

  @override
  String get envManagementNotDetected => 'Не обнаружено';

  @override
  String get envManagementUnknown => 'Неизвестный';

  @override
  String envManagementUsagePercent(int percent) {
    return '$percent% использовано';
  }

  @override
  String get envManagementEnvironmentHealthyUpgrade =>
      'Исправна (рекомендуется обновление)';

  @override
  String get envManagementEnvironmentHealthy => 'Исправна';

  @override
  String get envManagementRepositoryReadFailed =>
      'Конфигурацию репозитория не удалось прочитать';

  @override
  String get envManagementEnvironmentAbnormal => 'Проблема со средой';

  @override
  String get envRepoStatusNormal => 'Исправен';

  @override
  String get envRepoStatusNotConfigured => 'Не настроено';

  @override
  String get envRepoStatusMisconfigured => 'Неправильно настроен';

  @override
  String get envRepoStatusUnavailable => 'Недоступно';

  @override
  String get envRepoStatusUnknown => 'Неизвестно';

  @override
  String get envLocalDataDetectionFailed => 'Проверка не удалась';

  @override
  String get envLocalDataUnavailable => 'Недоступно';

  @override
  String get envLocalDataNormal => 'Исправны';

  @override
  String get envIssueLlCliUnavailableTitle => 'll-cli недоступен';

  @override
  String get envIssueLlCliUnavailableDescription =>
      'Пригодная для использования среда командной строки Linyaps не обнаружена.';

  @override
  String get envIssueRepositoryNotConfiguredTitle =>
      'Репозиторий Linyaps не настроен';

  @override
  String get envIssueRepositoryNotConfiguredDescription =>
      'Ни один пригодный к использованию репозиторий Linyaps не настроен. Сначала добавьте или исправьте репозиторий.';

  @override
  String get envIssueDataPermissionTitle =>
      'Права доступа к каталогу данных Linyaps недействительны.';

  @override
  String envIssueDataPermissionDescription(String serviceUser) {
    return 'll-package-manager работает от имени $serviceUser, но владелец каталога данных Linyaps или важных файлов состояния задан неверно. Из-за этого перенос репозитория, загрузка объектов или создание слоёв могут завершиться ошибкой.';
  }

  @override
  String get envIssueLocalDataDetectionTitle =>
      'Проверка локальных данных Linyaps не удалась';

  @override
  String get envIssueLocalDataDetectionDescription =>
      'Не удалось выполнить проверку чтения локальных данных linyaps. Проверьте статус службы ll-cli и диспетчера пакетов.';

  @override
  String get envIssueLocalDataUnavailableTitle =>
      'Локальные данные Linyaps недоступны.';

  @override
  String get envIssueLocalDataUnavailableDescription =>
      'Данные установленного приложения не могут быть прочитаны через путь выполнения linyaps. Это может повлиять на листинг, установку или запуск приложения. Перед попыткой восстановления проверьте права доступа к каталогу данных и базовую среду.';

  @override
  String get envIssueStorageSpaceTitle => 'В хранилище Linyaps мало места.';

  @override
  String envIssueStorageSpaceDescription(String path, int percent) {
    return 'Файловая система, содержащая $path, заполнена примерно на $percent%. Очистите его или переместите место хранения.';
  }

  @override
  String get envIssueRunningAppsTitle => 'Приложения Linyaps работают.';

  @override
  String envIssueRunningAppsDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Сейчас работают $count приложения Linyaps. Закройте их перед переносом хранилища.',
      many:
          'Сейчас работают $count приложений Linyaps. Закройте их перед переносом хранилища.',
      few:
          'Сейчас работают $count приложения Linyaps. Закройте их перед переносом хранилища.',
      one:
          'Сейчас работает $count приложение Linyaps. Закройте его перед переносом хранилища.',
    );
    return '$_temp0';
  }

  @override
  String get envRepairAction => 'Исправить';

  @override
  String get envHandleAction => 'Устранить';

  @override
  String get envRepairLocalDataTitle => 'Восстановить локальные данные Linyaps';

  @override
  String get envRepairLocalDataMessage =>
      'Будет предпринята попытка восстановить локальные данные Linyaps с правами администратора. Если данные приложения или базовой среды необходимо получить снова, загрузка может произойти и занять много времени. Продолжать?';

  @override
  String get envRepairLocalDataConfirm => 'Начать восстановление';

  @override
  String get envRepairPermissionTitle =>
      'Восстановить права доступа к каталогу данных Linyaps';

  @override
  String envRepairPermissionMessage(String rootPath, String serviceUser) {
    return 'Это восстановит право собственности на ключевые каталоги и файлы состояния из $rootPath в $serviceUser с правами администратора, а затем перезапустит менеджер пакетов Linyaps. Продолжать?';
  }

  @override
  String get envRepairPermissionConfirm => 'Исправить права доступа';

  @override
  String get envMoveStorageTitle => 'Переместить место хранения Linyaps';

  @override
  String envMoveStorageMessage(String rootPath, String targetPath) {
    return 'Это скопирует $rootPath в $targetPath и создаст привязку systemd. Убедитесь, что в целевой файловой системе достаточно места.';
  }

  @override
  String get envMoveStorageConfirm => 'Начать перенос';

  @override
  String get envAddRepositoryTitle => 'Добавить репозиторий Linyaps';

  @override
  String get envRepositoryName => 'Имя репозитория';

  @override
  String get envRepositoryAddress => 'Адрес репозитория';

  @override
  String get envRepositoryAliasOptional => 'Псевдоним (необязательно)';

  @override
  String get envAddAction => 'Добавить';

  @override
  String get envSaveAction => 'Сохранить';

  @override
  String get envDeleteAction => 'Удалить';

  @override
  String envUpdateRepositoryTitle(String name) {
    return 'Изменить адрес репозитория: $name.';
  }

  @override
  String envSetPriorityTitle(String name) {
    return 'Установить приоритет: $name';
  }

  @override
  String get envRepositoryPriority => 'Приоритет';

  @override
  String get envPriorityMustBeNumber => 'Приоритет должен быть числом';

  @override
  String get envRemoveRepositoryTitle => 'Удалить репозиторий';

  @override
  String envRemoveRepositoryMessage(String name) {
    return 'Удалить репозиторий $name?';
  }

  @override
  String get envRepositoryAdded => 'Репозиторий добавлен';

  @override
  String envRepositoryAddFailed(String error) {
    return 'Не удалось добавить репозиторий: $error.';
  }

  @override
  String get envRepositoryUpdated => 'Репозиторий обновлен';

  @override
  String envRepositoryUpdateFailed(String error) {
    return 'Не удалось обновить репозиторий: $error.';
  }

  @override
  String get envPriorityUpdated => 'Приоритет обновлен';

  @override
  String envPriorityUpdateFailed(String error) {
    return 'Не удалось установить приоритет: $error.';
  }

  @override
  String get envRepositoryRemoved => 'Репозиторий удален.';

  @override
  String envRepositoryRemoveFailed(String error) {
    return 'Не удалось удалить репозиторий: $error.';
  }

  @override
  String get envDefaultRepositoryUpdated =>
      'Репозиторий по умолчанию обновлен.';

  @override
  String envDefaultRepositoryUpdateFailed(String error) {
    return 'Не удалось установить репозиторий по умолчанию: $error.';
  }

  @override
  String get envMirrorEnabled => 'Зеркало включено';

  @override
  String get envMirrorDisabled => 'Зеркало отключено';

  @override
  String envMirrorUpdateFailed(String error) {
    return 'Не удалось изменить статус зеркала: $error.';
  }

  @override
  String get envOpenLogDirectoryFailed => 'Не удалось открыть папку журнала';

  @override
  String get envRepositoryNotLoaded => 'Конфигурация репозитория не загружена';

  @override
  String envRepositoryDefaultValue(String name) {
    return 'Репозиторий по умолчанию: $name.';
  }

  @override
  String get envNotSet => 'Не установлено';

  @override
  String get envAddRepository => 'Добавить репозиторий';

  @override
  String get envNoRepositories => 'Репозитории не настроены';

  @override
  String get envDefaultBadge => 'По умолчанию';

  @override
  String envRepositoryDetails(String name, String priority) {
    return 'имя=$name приоритет=$priority';
  }

  @override
  String get envRepositoryActions => 'Действия с репозиторием';

  @override
  String get envEditAddress => 'Изменить адрес';

  @override
  String get envSetDefault => 'Установить по умолчанию';

  @override
  String get envSetPriority => 'Установить приоритет';

  @override
  String get envEnableMirror => 'Включить зеркало';

  @override
  String get envDisableMirror => 'Отключить зеркало';

  @override
  String get envCurrentStorageLocation => 'Текущее место хранения';

  @override
  String get envStorageNotAnalyzed => 'Анализ места хранения не завершен';

  @override
  String envStorageSummary(String path, int percent) {
    return '$path $percent% использовано';
  }

  @override
  String get envNewStorageLocation => 'Новое место хранения';

  @override
  String get envStorageMoveMethod => 'Метод перемещения';

  @override
  String envStorageMoveMethodDescription(String rootPath) {
    return 'Linyaps в настоящее время не поддерживает непосредственное изменение каталога установки. Эта операция копирует данные и создает привязку systemd по адресу $rootPath.';
  }

  @override
  String get envMoveStorageAction => 'Переместить место хранения';

  @override
  String get envCloseAppsBeforeMoveTitle =>
      'Закройте приложения перед перемещением';

  @override
  String envCloseAppsBeforeMoveMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сейчас работают $count приложения Linyaps.',
      many: 'Сейчас работают $count приложений Linyaps.',
      few: 'Сейчас работают $count приложения Linyaps.',
      one: 'Сейчас работает $count приложение Linyaps.',
    );
    return '$_temp0';
  }

  @override
  String get envResultDataPermissionCompleted =>
      'Права доступа к каталогу данных Linyaps были восстановлены.';

  @override
  String get envResultDataPermissionFailed =>
      'Не удалось восстановить права доступа к каталогу данных Linyaps.';

  @override
  String get envResultLocalDataUnsupported =>
      'Текущие компоненты системы не могут автоматически удалять проблемные объекты. Обновите соответствующие компоненты или используйте инструменты вашего дистрибутива для восстановления локальных данных Linyaps.';

  @override
  String get envResultLocalDataCompleted =>
      'Восстановление локальных данных Linyaps завершено';

  @override
  String get envResultLocalDataCompletedLegacy =>
      'Восстановление локальных данных Linyaps завершено с использованием параметров устаревшей системы.';

  @override
  String get envResultLocalDataFailed =>
      'Не удалось восстановить локальные данные Linyaps';

  @override
  String get envResultLocalDataChecksumMismatch =>
      'После автоматической очистки проверка по-прежнему обнаруживает несовпадение контрольной суммы объекта. Если ошибка повторяется после повторной загрузки данных, возможно, требуется исправить данные исходного репозитория или совместимость локального хранилища Linyaps.';

  @override
  String get envPartialCommitsUnknown => 'несколько частичных коммитов';

  @override
  String envPartialCommitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count частичного коммита',
      many: '$count частичных коммитов',
      few: '$count частичных коммита',
      one: '$count частичный коммит',
    );
    return '$_temp0';
  }

  @override
  String envResultLocalDataRepullCompleted(String partialCommits) {
    return 'Проблемные объекты были удалены, $partialCommits были получены снова, и проверка прошла.';
  }

  @override
  String envResultLocalDataRepullCompletedLegacy(String partialCommits) {
    return 'Проблемные объекты были удалены, $partialCommits были извлечены снова, и проверка прошла с использованием устаревших системных параметров.';
  }

  @override
  String envResultLocalDataRepullFailed(String partialCommits) {
    return 'Автоматически восстанавливаемые объекты были удалены, а $partialCommits был получен снова, но проверка по-прежнему не удалась. Проверьте журнал на предмет ссылки, которую не удалось получить или проверить.';
  }

  @override
  String envResultLocalDataRepullFailedLegacy(String partialCommits) {
    return 'Автоматически восстанавливаемые объекты были удалены, а $partialCommits снова получен с использованием устаревших системных параметров, но проверка по-прежнему не удалась. Проверьте журнал на предмет ссылки, которую не удалось получить или проверить.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatch(String partialCommits) {
    return 'Автоматически восстанавливаемые объекты были удалены, а $partialCommits был получен снова, но проверка по-прежнему обнаружила несовпадения контрольных сумм. Данные восходящего репозитория могут быть несовместимы с режимом локального хранилища linyaps.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatchLegacy(String partialCommits) {
    return 'Автоматически восстанавливаемые объекты были удалены, а $partialCommits был снова получен с использованием устаревших системных параметров, но проверка по-прежнему обнаружила несовпадения контрольных сумм. Данные восходящего репозитория могут быть несовместимы с режимом локального хранилища linyaps.';
  }

  @override
  String envResultStorageBlockedRunningApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Сейчас работают $count приложения Linyaps. Закройте их перед переносом хранилища.',
      many:
          'Сейчас работают $count приложений Linyaps. Закройте их перед переносом хранилища.',
      few:
          'Сейчас работают $count приложения Linyaps. Закройте их перед переносом хранилища.',
      one:
          'Сейчас работает $count приложение Linyaps. Закройте его перед переносом хранилища.',
    );
    return '$_temp0';
  }

  @override
  String get envResultStorageBlockedActiveTask =>
      'Установка или обновление все еще активны в диспетчере загрузок. Дождитесь завершения или отмените его, прежде чем перемещать место хранения Linyaps.';

  @override
  String envResultStorageBlockedNamedTask(String name) {
    return '$name в настоящее время обрабатывается. Дождитесь завершения или отмените его, прежде чем перемещать место хранения Linyaps.';
  }

  @override
  String envResultStorageAlreadyBindMounted(String path) {
    return '$path уже является привязкой. Перед миграцией просмотрите существующую конфигурацию монтирования.';
  }

  @override
  String envResultStorageFilesystemUnavailable(String path) {
    return 'Не удалось прочитать пространство файловой системы для целевого пути: $path.';
  }

  @override
  String get envResultStorageSpaceUnknown =>
      'Не удалось определить свободное место для текущего или целевого каталога. Проверьте это и попробуйте еще раз.';

  @override
  String envResultStorageInsufficientSpace(
    String requiredSpace,
    String availableSpace,
  ) {
    return 'Для целевого пути требуется как минимум $requiredSpace, но доступен только $availableSpace.';
  }

  @override
  String get envResultStorageTargetNotAbsolute =>
      'Целевой путь должен быть абсолютным.';

  @override
  String get envResultStorageTargetContainsLineBreak =>
      'Целевой путь не может содержать разрывы строк.';

  @override
  String get envResultStorageTargetUnsafeSystemPath =>
      'Целевой путь не может быть корневым каталогом системы или текущим каталогом Linyaps.';

  @override
  String get envResultStorageTargetInsideCurrentRoot =>
      'Целевой путь не может находиться внутри текущего каталога Linyaps.';

  @override
  String get envResultStorageMoveCompleted => 'Хранилище Linyaps перенесено.';

  @override
  String get envResultStorageMoveFailed =>
      'Не удалось переместить место хранения Linyaps.';

  @override
  String envResultUnexpectedFailure(String error) {
    return 'Операция не удалась: $error';
  }

  @override
  String get errorSolutionHelpTooltip => 'Посмотреть решение';

  @override
  String get a11yErrorSolutionHelp => 'Найдите решение этой ошибки установки';

  @override
  String get errorSolutionNoSolution => 'Решение недоступно';

  @override
  String get errorSolutionQueryFailed =>
      'Запрос не удался. Пожалуйста, попробуйте еще раз';

  @override
  String get errorSolutionRetry => 'Попробуйте еще раз';

  @override
  String get errorSolutionCommunityPost => 'Опубликовать в сообществе';

  @override
  String get errorSolutionRepair => 'Отремонтировать сейчас';

  @override
  String get errorSolutionClose => 'Закрыть решение';

  @override
  String get errorSolutionRemoteImage => 'Изображение удаленного решения';

  @override
  String get errorSolutionImageBlocked =>
      'Несетевое изображение было заблокировано';

  @override
  String get errorSolutionImageLoadFailed =>
      'Удаленное изображение не удалось загрузить.';

  @override
  String get scriptReviewTitle =>
      'Предварительный просмотр содержимого скрипта';

  @override
  String get scriptReviewSemanticLabel =>
      'Полный сценарий восстановления, который необходимо выполнить';

  @override
  String get executeRepairScript => 'Подтвердите и запустите';

  @override
  String get repairExecutionTitle => 'Восстановление';

  @override
  String get repairExecuting => 'Запуск сценария восстановления…';

  @override
  String get repairOutputTitle => 'Живой выход';

  @override
  String get repairOutputEmpty => 'Ожидание вывода скрипта…';

  @override
  String repairOutputTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скрыты $count предыдущей строки.',
      many: 'Скрыты $count предыдущих строк.',
      few: 'Скрыты $count предыдущие строки.',
      one: 'Скрыта $count предыдущая строка.',
    );
    return '$_temp0 Откройте журнал, чтобы увидеть полный вывод.';
  }

  @override
  String get repairCompleteRetry =>
      'Ремонт завершен. Пожалуйста, попробуйте установку еще раз.';

  @override
  String repairFailedWithExitCode(int exitCode) {
    return 'Сценарий восстановления завершился с ошибкой с кодом выхода $exitCode.';
  }

  @override
  String get repairTimedOut =>
      'Сценарий ремонта превысил 30 минут. Проверьте журнал, чтобы подтвердить состояние системы.';

  @override
  String repairExecutionError(String message) {
    return 'Не удалось запустить сценарий восстановления: $message.';
  }

  @override
  String get repairInvalidSignature =>
      'Подпись сценария восстановления недействительна. Выполнение заблокировано.';

  @override
  String get openRepairLog => 'Открыть папку с журналами';

  @override
  String get copyRepairOutput => 'Копировать текущий вывод';

  @override
  String repairElapsedTime(String elapsed) {
    return 'Прошло $elapsed';
  }

  @override
  String get envBrowseNotice =>
      'Вы можете продолжать просматривать магазин, искать приложения и читать их описания. Для установки, запуска и управления локальными приложениями и их обновлениями нужна рабочая среда Linglong.';

  @override
  String get continueBrowsing => 'Продолжить просмотр';

  @override
  String get envRequiredTitle => 'Требуется среда Linglong';

  @override
  String get envRequiredDescription =>
      'Для этой функции требуется локальная среда Linglong. Установите или восстановите её, чтобы управлять установленными приложениями и их обновлениями. Вы по-прежнему можете просматривать магазин, искать приложения и читать их описания.';

  @override
  String get configureLinglongEnvironment =>
      'Установить или восстановить среду';

  @override
  String get envInstallationInProgressNotice =>
      'Идёт установка. Дождитесь её завершения. Во время установки это уведомление нельзя закрыть.';

  @override
  String get a11yContinueBrowsing =>
      'Закрыть уведомление о среде и продолжить просмотр магазина';

  @override
  String get a11yConfigureLinglongEnvironment =>
      'Установить или восстановить среду Linglong';

  @override
  String get a11yManualLinglongEnvironmentInstallation =>
      'Открыть руководство по ручной установке Linglong';

  @override
  String get a11yRecheckLinglongEnvironment =>
      'Проверить среду Linglong ещё раз';

  @override
  String get a11yCopyLinglongEnvironmentDiagnostic =>
      'Скопировать диагностику среды Linglong';

  @override
  String get a11yOpenLinglongInstallLogDirectory =>
      'Открыть папку журналов установки Linglong';

  @override
  String get a11yRestartLinglongPackageManagerService =>
      'Перезапустить службу менеджера пакетов Linglong';

  @override
  String get analysisStorage => 'Место на диске';

  @override
  String get analysisEntryHint =>
      'Занятое место и зависимости установленной версии';

  @override
  String get analysisFootprint => 'Оценка места на диске';

  @override
  String get analysisApplication => 'Приложение';

  @override
  String get analysisExtension => 'Расширение';

  @override
  String get localFiles => 'Локальные данные';

  @override
  String get localCache => 'Кэш приложения';

  @override
  String get localPrefs => 'Настройки';

  @override
  String get localState => 'Сохранённое состояние';

  @override
  String get localContent => 'Данные приложения';

  @override
  String get localHistory => 'Данные удалённых приложений';

  @override
  String get localEmpty => 'Нет личных данных для безопасной очистки';

  @override
  String get localKeep => 'Локальные данные по умолчанию сохраняются.';

  @override
  String get localSelect => 'Выберите, что переместить в корзину';

  @override
  String get localPrivateWarning =>
      'Могут быть выбраны данные входа, личные файлы или переписка.';

  @override
  String get localTrash => 'В корзину';

  @override
  String get localUninstall => 'Удалить и очистить';

  @override
  String get localForce => 'Завершить принудительно, удалить и очистить';

  @override
  String get localMoved =>
      'Данные в корзине. Очистите её для освобождения места.';

  @override
  String get localPartial =>
      'Часть данных перемещена в корзину, остальные сохранены.';

  @override
  String get localRetained =>
      'Данные сохранены. Обновите список и повторите попытку.';

  @override
  String get localBusy =>
      'Приложение занято или установка изменилась. Данные сохранены.';

  @override
  String get localVersions => 'Общие данные сохранятся для других версий.';

  @override
  String get localUnavailable => 'Не удалось проверить локальные данные';

  @override
  String get localClosed =>
      'Закройте приложение. Пока оно установлено, можно очистить только его кэш.';

  @override
  String localAsk(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get upgradeDepsOnly => 'Обновить только зависимости';

  @override
  String get upgradeAllDeps => 'Обновить зависимости всех приложений';

  @override
  String get upgradeAllDepsConfirmTitle =>
      'Обновить зависимости всех приложений';

  @override
  String get upgradeAllDepsConfirmMessage =>
      'Будут проверены и обновлены общие зависимости (Base, Runtime и т. д.) для всех установленных приложений Linglong без изменения версий самих приложений.\n\nПримечание: обновление общих зависимостей может повлиять на другие приложения, использующие ту же среду выполнения. Продолжить?';

  @override
  String get upgradeAllDepsTaskName =>
      'Зависимости всех установленных приложений';

  @override
  String get upgradeDepsActionLabel => 'Обновление зависимостей';

  @override
  String get favoritesTab => 'Избранное';

  @override
  String get favoriteAdd => 'В избранное';

  @override
  String get favoriteRemove => 'Удалить из избранного';

  @override
  String favoriteAddedMessage(String name) {
    return '«$name» добавлено в избранное';
  }

  @override
  String favoriteRemovedMessage(String name) {
    return '«$name» удалено из избранного';
  }

  @override
  String get favoriteSaveFailed =>
      'Не удалось сохранить избранное. Повторите попытку.';

  @override
  String get favoritesEmptyTitle => 'Нет избранных приложений';

  @override
  String get favoritesEmptyDescription =>
      'Добавляйте часто используемые приложения на странице приложения или через контекстное меню карточки.';

  @override
  String get searchFavoriteApps => 'Поиск избранных приложений...';
}
