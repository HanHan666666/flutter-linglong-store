// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get a11yMirrorAddRepository => 'Add repository';

  @override
  String get a11yMirrorActions => 'Repository actions';

  @override
  String get a11yMirrorCopyDiagnostic => 'Copy error message';

  @override
  String get a11yMirrorConfirm => 'Confirm';

  @override
  String get a11yMirrorCancel => 'Cancel';

  @override
  String get a11yMirrorRepositories => 'Mirror repository settings list';

  @override
  String get mirrorRegionTitle => 'Mirror Region';

  @override
  String get mirrorRegionAuto => 'Automatic';

  @override
  String get mirrorRegionChina => 'China (CN)';

  @override
  String get mirrorRegionUnitedStates => 'United States (US)';

  @override
  String get mirrorRegionEurope => 'Europe (EU)';

  @override
  String get mirrorRegionCustom => 'Custom Region';

  @override
  String get mirrorRegionCode => 'Region Code';

  @override
  String get mirrorRegionInvalid =>
      'Use letters, numbers, hyphens or underscores, starting with a letter or number.';

  @override
  String get mirrorConfigurationUnconfirmed =>
      'Settings submitted; status is not yet confirmed';

  @override
  String get mirrorStatusUnknown => 'Mirror status unknown';

  @override
  String get mirrorCustomRegionTitle => 'Set Mirror Region';

  @override
  String a11yMirrorToggle(String repository) {
    return 'Mirror switch for $repository';
  }

  @override
  String a11yMirrorRegion(String repository) {
    return 'Mirror region for $repository';
  }

  @override
  String get a11yMirrorDiagnostic => 'Mirror configuration diagnostics';

  @override
  String get a11yAnalysisRefresh => 'Refresh';

  @override
  String get a11yAnalysisRetry => 'Retry';

  @override
  String get a11yAnalysisCopy => 'Copy';

  @override
  String get a11yAnalysisSort => 'Sort modules';

  @override
  String get a11yAnalysisVersion => 'Installed version';

  @override
  String get analysisSpace => 'Space analysis';

  @override
  String get analysisApp => 'Space and dependencies';

  @override
  String get analysisRepository => 'Repository usage';

  @override
  String get analysisModulesTotal => 'Installed module total';

  @override
  String get analysisActual => 'Allocated estimate';

  @override
  String get analysisExclusive => 'Exclusive';

  @override
  String get analysisShared => 'Shared';

  @override
  String get analysisLogical => 'Logical';

  @override
  String get analysisDependencies => 'Environment';

  @override
  String get analysisEmpty => 'No analysis data';

  @override
  String get analysisSearch => 'Search modules';

  @override
  String get analysisSort => 'Sort modules';

  @override
  String get analysisAllocationNotice =>
      'Shared blocks are allocated across modules. These values do not indicate space recoverable by uninstalling.';

  @override
  String get analysisInstalledVersion => 'Installed version';

  @override
  String get analysisNoMatches => 'No matching modules';

  @override
  String get analysisDescending => 'Largest first';

  @override
  String get a11yAnalysisArea => 'Space analysis';

  @override
  String get a11yAnalysisApp => 'Space and dependencies';

  @override
  String get appTitle => 'Linyaps Store Community Edition';

  @override
  String get linuxDesktopNameNightly =>
      'Linyaps Store Community Edition Nightly';

  @override
  String get linuxDesktopGenericName => 'Application Store';

  @override
  String get linuxDesktopComment =>
      'Browse, install, and manage Linyaps applications';

  @override
  String get linuxDesktopCommentNightly =>
      'Nightly build for browsing, installing, and managing Linyaps applications';

  @override
  String get linuxDesktopKeywords => 'linyaps;store;application;package;';

  @override
  String get linuxAppStreamDescription =>
      'A desktop store for browsing, installing, and managing Linyaps applications.';

  @override
  String get recommend => 'Recommend';

  @override
  String get allApps => 'All Apps';

  @override
  String get ranking => 'Ranking';

  @override
  String get myApps => 'My Apps';

  @override
  String get update => 'Update';

  @override
  String get settings => 'Settings';

  @override
  String get category => 'Category';

  @override
  String get office => 'Office';

  @override
  String get system => 'System';

  @override
  String get develop => 'Development';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get searchPlaceholder => 'Search for apps here';

  @override
  String get search => 'Search';

  @override
  String get refresh => 'Refresh';

  @override
  String get linglongRecommend => 'Linyaps Recommend';

  @override
  String get loading => 'Loading...';

  @override
  String get installing => 'Installing...';

  @override
  String get success => 'Success';

  @override
  String get failed => 'Failed';

  @override
  String get cancel => 'Cancel';

  @override
  String get noMoreData => 'No more data';

  @override
  String get install => 'Install';

  @override
  String get uninstall => 'Uninstall';

  @override
  String get open => 'Open';

  @override
  String get update_action => 'Update';

  @override
  String get run => 'Run';

  @override
  String get confirm => 'Confirm';

  @override
  String get viewDetail => 'View Details';

  @override
  String get screenShots => 'Screenshots';

  @override
  String get versionSelect => 'Version Select';

  @override
  String get versionNumber => 'Version';

  @override
  String get appType => 'App Type';

  @override
  String get channel => 'Channel';

  @override
  String get mode => 'Mode';

  @override
  String get repoSource => 'Repo Source';

  @override
  String get fileSize => 'File Size';

  @override
  String get downloadCount => 'Downloads';

  @override
  String get operation => 'Operation';

  @override
  String get linglongProcess => 'Linyaps Process';

  @override
  String get baseSetting => 'Settings';

  @override
  String get about => 'About';

  @override
  String get envMissing => 'Linyaps environment missing';

  @override
  String get envMissingDetail =>
      'Linyaps components are missing or outdated. Please install them first.';

  @override
  String get autoInstall => 'Auto Install';

  @override
  String get manualInstall => 'Manual Install';

  @override
  String get recheck => 'Recheck';

  @override
  String get exitStore => 'Exit';

  @override
  String get errorNetwork => 'Network Error';

  @override
  String get errorNetworkDetail =>
      'Please check your network connection and try again';

  @override
  String get errorInstallFailed => 'Installation failed';

  @override
  String get errorUninstallFailed => 'Uninstallation failed';

  @override
  String get errorUpdateFailed => 'Update failed';

  @override
  String get errorUnknown => 'Unknown error';

  @override
  String get retry => 'Retry';

  @override
  String get downloading => 'Downloading...';

  @override
  String get downloadComplete => 'Download complete';

  @override
  String get installComplete => 'Installation complete';

  @override
  String get uninstallComplete => 'Uninstallation complete';

  @override
  String get updateComplete => 'Update complete';

  @override
  String get noApps => 'No apps available';

  @override
  String get noInstalledApps => 'No installed apps';

  @override
  String get noInstalledAppsHint =>
      'You haven\'t installed any Linyaps apps yet, check the recommendations';

  @override
  String get noUpdateApps => 'No updates available';

  @override
  String get version => 'Version';

  @override
  String get size => 'Size';

  @override
  String get description => 'Description';

  @override
  String get developer => 'Developer';

  @override
  String get confirmDelete => 'Confirm Delete';

  @override
  String get confirmDeleteMessage =>
      'Are you sure you want to delete this item? This action cannot be undone.';

  @override
  String get confirmUninstall => 'Confirm Uninstall';

  @override
  String get confirmUninstallMessage =>
      'Are you sure you want to uninstall this app?';

  @override
  String get noData => 'No Data';

  @override
  String get noDataDescription => 'There is no content here yet';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get pageNotFoundDescription => 'Sorry, this page could not be found';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get searchApps => 'Search apps...';

  @override
  String get languageSettings => 'Language Settings';

  @override
  String get themeSettings => 'Theme Settings';

  @override
  String get fontSettings => 'Font Settings';

  @override
  String get cacheManagement => 'Cache Management';

  @override
  String get storeOptions => 'Store Options';

  @override
  String get fontSettingsHint =>
      'System font settings stay as the base value, and the adjustments below are layered on top.';

  @override
  String get fontSizeAdjustment => 'Font Size';

  @override
  String get fontWeightAdjustmentLabel => 'Font Weight';

  @override
  String get fontWeightLighter => 'Lighter';

  @override
  String get fontWeightNormal => 'Standard';

  @override
  String get fontWeightBolder => 'Bolder';

  @override
  String fontScalePercent(int percent) {
    return '$percent%';
  }

  @override
  String get checkUpdate => 'Check for Updates';

  @override
  String currentVersion(String version) {
    return 'Current version: $version';
  }

  @override
  String newVersionFound(String tagName, String currentVersion) {
    return 'New version $tagName found, current version $currentVersion';
  }

  @override
  String alreadyLatest(String version) {
    return 'Already the latest version $version';
  }

  @override
  String get checkingUpdate => 'Checking for updates...';

  @override
  String get goDownload => 'Go to Download';

  @override
  String get updateNow => 'Update Now';

  @override
  String get updateDetectingInstallation => 'Detecting installation method...';

  @override
  String get updateResolvingAsset => 'Selecting update package...';

  @override
  String get updateDownloading => 'Downloading update...';

  @override
  String get updateVerifying => 'Verifying update...';

  @override
  String get updateInstalling => 'Installing update...';

  @override
  String get updateSucceeded =>
      'Update installed. Close the app and open it again to use the new version.';

  @override
  String get updateFailed => 'Update failed';

  @override
  String get updateCancelled => 'Update cancelled';

  @override
  String get updateRetry => 'Retry';

  @override
  String get updateManualInstallHint =>
      'Automatic update is unavailable. Please install the new version manually from the download page.';

  @override
  String get updateUnsupportedArch =>
      'Automatic installation is not supported on the current architecture.';

  @override
  String get updateChecksumMissing =>
      'Update checksum information is missing. Installation was aborted.';

  @override
  String get updateChecksumFailed =>
      'Update checksum verification failed. Installation was aborted.';

  @override
  String get cacheSize => 'Cache Size';

  @override
  String get startupCheckUpdate => 'Check for store updates at launch';

  @override
  String get startupCheckUpdateDesc =>
      'Check if a new version is available on each startup';

  @override
  String get systemNotifications => 'System notifications';

  @override
  String get systemNotificationsDescription =>
      'Show the update result in a desktop notification after Update All finishes';

  @override
  String get userExperienceProgram => 'User Experience Program';

  @override
  String get userExperienceProgramDesc =>
      'Send anonymous usage statistics to help us improve the store';

  @override
  String get userExperienceProgramDialogIntro =>
      'By joining the User Experience Program, you are helping make the Linglong store better. We only collect a small amount of anonymous information to improve app recommendations and the download experience:';

  @override
  String get userExperienceProgramDialogItemIdentity =>
      'An anonymous device identifier (a random string that cannot identify you)';

  @override
  String get userExperienceProgramDialogItemSystem =>
      'System architecture, OS and kernel information, host name, and Linglong environment version';

  @override
  String get userExperienceProgramDialogItemApps =>
      'Your installed Linglong apps, and records of installs, updates, and uninstalls';

  @override
  String get userExperienceProgramDialogItemNetwork =>
      'Network address (used only for regional statistics)';

  @override
  String get userExperienceProgramDialogFooter =>
      'This information is not linked to your real identity and is never used to identify you. You can turn the switch off at any time; once it is off, no data will be sent.';

  @override
  String get a11yUserExperienceProgramInfo =>
      'View what information the User Experience Program collects';

  @override
  String updateBatchAllSucceededTitle(int count) {
    return '$count applications updated';
  }

  @override
  String get updateBatchFinishedTitle => 'Batch update finished';

  @override
  String get updateBatchNoSuccessTitle => 'Application updates incomplete';

  @override
  String updateBatchResultSummary(String summary) {
    return 'Result: $summary';
  }

  @override
  String get updateBatchResultSeparator => ', ';

  @override
  String updateBatchSucceededCount(int count) {
    return '$count succeeded';
  }

  @override
  String updateBatchFailedCount(int count) {
    return '$count failed';
  }

  @override
  String updateBatchCancelledCount(int count) {
    return '$count cancelled';
  }

  @override
  String updateBatchInterruptedCount(int count) {
    return '$count interrupted';
  }

  @override
  String get updateBatchAppNameSeparator => ', ';

  @override
  String updateBatchUpdatedApps(String names) {
    return 'Updated: $names';
  }

  @override
  String updateBatchUpdatedAppsOverflow(String names, int remainingCount) {
    return 'Updated: $names, and $remainingCount more';
  }

  @override
  String get softwareRendering => 'Software rendering';

  @override
  String get softwareRenderingEnabled => 'Software rendering';

  @override
  String get hardwareRenderingEnabled => 'Hardware rendering';

  @override
  String get rendererModeDetecting => 'Detecting the current rendering state…';

  @override
  String get rendererModeDetectFailed =>
      'The current rendering state couldn\'t be read, but you can still save the setting for the next launch.';

  @override
  String rendererModeCurrentStatus(Object mode, Object reason) {
    return 'Currently using $mode. $reason';
  }

  @override
  String rendererModeReasonEnvironment(Object value) {
    return 'Rendering is controlled by the environment variable $value.';
  }

  @override
  String get rendererModeReasonUserPreference =>
      'The saved setting is currently in effect.';

  @override
  String get rendererModeReasonCpuFallback =>
      'Software rendering is enabled by default on this device for better compatibility.';

  @override
  String get rendererModeReasonDefault =>
      'Hardware rendering is enabled by default on this device.';

  @override
  String rendererModeEnvLocked(Object value) {
    return 'The environment variable $value was detected. Rendering is controlled by the system environment and can\'t be changed here.';
  }

  @override
  String rendererModeNextLaunchStatus(Object mode) {
    return 'On the next launch, the app will use $mode.';
  }

  @override
  String get rendererModeWhitelistHint =>
      'Software rendering is recommended on this device for more stable display output.';

  @override
  String get rendererModeHardwareRiskHint =>
      'Hardware rendering will be used on the next launch. If the interface does not display correctly, use the command below to recover.';

  @override
  String get rendererModeDisableWarningTitle =>
      'Confirm turning off software rendering';

  @override
  String get rendererModeDisableWarningMessage =>
      'If software rendering is turned off on this device, the app may fail to display correctly. Keeping software rendering enabled is recommended for better stability.';

  @override
  String rendererModeDetectedCpu(Object cpu) {
    return 'Detected processor: $cpu';
  }

  @override
  String get rendererModeDisableBlackScreenHint =>
      'If the app does not display correctly on the next launch, run the command below in a terminal and then reopen the app.';

  @override
  String get rendererModeDataDirectoryLabel => 'Data directory';

  @override
  String get rendererModeDeleteCommandLabel => 'Delete command';

  @override
  String get rendererModeSaveCommandHint =>
      'Copy and save this command now so you can recover the app if it no longer displays correctly.';

  @override
  String get rendererModeDisableConfirm => 'Continue';

  @override
  String get rendererModeSavedSoftware =>
      'Software rendering has been enabled for the next launch.';

  @override
  String get rendererModeSavedHardware =>
      'Hardware rendering has been enabled for the next launch.';

  @override
  String get rendererModeSaveFailed =>
      'Couldn\'t save the rendering setting. Please try again.';

  @override
  String get showBaseServices => 'Show base runtime services';

  @override
  String get autoPruneDependencies =>
      'Automatically remove unused dependencies';

  @override
  String get autoPruneDependenciesDescription =>
      'Linyaps cleans up unused dependencies after upgrades or removals. Turning this off retains dependencies, but does not preserve historical app versions.';

  @override
  String get a11yAutoPruneDependencies =>
      'Automatically remove unused dependencies';

  @override
  String get showBaseServicesDesc =>
      'Show underlying base runtime services in the installed list';

  @override
  String get cleanDeprecatedServices => 'Clean up deprecated base services';

  @override
  String get cleanDeprecatedServicesDesc =>
      'Remove unused base runtime services to free up disk space';

  @override
  String get checkNewVersion => 'Check New Version';

  @override
  String get feedbackMenu => 'Feedback';

  @override
  String get officialWebsite => 'Official Website';

  @override
  String get communityExchange => 'Community';

  @override
  String get aboutDevelopers => 'Developers';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get uploadLog => 'Also upload log file';

  @override
  String get noPrivacyInfo => 'Logs contain no personal privacy information';

  @override
  String get submitFeedback => 'Submit';

  @override
  String get feedbackHint => 'Please describe the issue';

  @override
  String get feedbackSuccess => 'Thank you for your feedback!';

  @override
  String get feedbackFailed =>
      'Feedback submission failed, please try again later';

  @override
  String get confirmExit => 'Confirm Exit';

  @override
  String get exitWithInstalling =>
      'There are ongoing installation tasks. Are you sure you want to exit?';

  @override
  String get exitBtn => 'Exit';

  @override
  String get downloadManager => 'Download Manager';

  @override
  String get downloadTaskStatusPending => 'Pending';

  @override
  String get downloadTaskStatusDownloading => 'Downloading';

  @override
  String get downloadTaskStatusInstalling => 'Installing';

  @override
  String get downloadTaskStatusSuccess => 'Completed';

  @override
  String get downloadTaskStatusFailed => 'Failed';

  @override
  String get downloadTaskStatusCancelled => 'Cancelled';

  @override
  String get downloadTaskStatusInterrupted => 'Interrupted';

  @override
  String get downloadTaskStatusCurrent => 'Current task';

  @override
  String get downloadWaitingForTask => 'Waiting for a download to start';

  @override
  String downloadRealtimeSpeed(String speed) {
    return 'Live speed: $speed';
  }

  @override
  String downloadHistoryCount(int count) {
    return '$count records';
  }

  @override
  String ogInstallRequestReceived(String appName) {
    return 'Received a web install request for $appName';
  }

  @override
  String ogInstallEnqueued(String appName) {
    return 'Added to Download Manager: $appName';
  }

  @override
  String get ogInstallInvalidLink =>
      'Cannot recognize this web install link. Only og://appId is supported.';

  @override
  String get ogInstallEnvironmentUnavailable =>
      'The Linyaps environment is unavailable, so web install cannot start yet.';

  @override
  String ogInstallDuplicate(String appName) {
    return '$appName is already in Download Manager';
  }

  @override
  String get ogInstallDetailFailed =>
      'Could not load app information. Installation was not started.';

  @override
  String ogInstallDetailFailedWithError(String error) {
    return 'Could not load app information. Installation was not started: $error';
  }

  @override
  String get clearRecords => 'Clear Records';

  @override
  String get noDownloadTasks => 'No download tasks';

  @override
  String cannotOpenLink(String url) {
    return 'Cannot open link: $url';
  }

  @override
  String get envCheckPassed =>
      'Installation complete, environment check passed';

  @override
  String get envCheckFailed =>
      'Installation complete, but environment is still abnormal, please check';

  @override
  String launching(String appName) {
    return 'Launching $appName...';
  }

  @override
  String launchFailed(String error) {
    return 'Launch failed: $error';
  }

  @override
  String copied(String value) {
    return 'Copied: $value';
  }

  @override
  String get shareLink => 'Share';

  @override
  String shareMessage(String name) {
    return 'Take a look at \"$name\"';
  }

  @override
  String get linkCopied => 'Link copied — share away';

  @override
  String get shareFailed => 'Share failed';

  @override
  String get createDesktopShortcut => 'Create Desktop Shortcut';

  @override
  String get appDetailTitle => 'App Details';

  @override
  String get appNotFound => 'App information not found';

  @override
  String get noVersionHistory => 'No version history';

  @override
  String get installedBadge => 'Installed';

  @override
  String get versionInstallTargetMissing =>
      'The installed version could not be found. Refresh and try again.';

  @override
  String uninstallFailed(String result) {
    return 'Uninstall failed: $result';
  }

  @override
  String uninstallSuccess(String name) {
    return '$name has been uninstalled';
  }

  @override
  String uninstallError(String error) {
    return 'Uninstall error: $error';
  }

  @override
  String get commandCopied =>
      'Command copied to clipboard, paste and run in terminal';

  @override
  String get copy => 'Copy';

  @override
  String get copyLog => 'Copy Log';

  @override
  String get copySucceeded => 'Copied';

  @override
  String get copyErrorMessage => 'Copy error message';

  @override
  String get skipCheck => 'Skip Check';

  @override
  String get loadFailed => 'Load Failed';

  @override
  String get shortcutCreated => 'Shortcut created';

  @override
  String get appComments => 'Comments';

  @override
  String get appCommentsEmpty => 'No comments yet. Be the first to post one.';

  @override
  String get commentInputHint => 'Share your experience with this app';

  @override
  String get submitComment => 'Post Comment';

  @override
  String get commentVersionLabel => 'Version';

  @override
  String get anonymousComment => 'Anonymous User';

  @override
  String get commentHelpful => 'Helpful';

  @override
  String get commentNotHelpful => 'Not Helpful';

  @override
  String get commentAnonymousHint =>
      'Anonymous comments are shown in reverse chronological order';

  @override
  String get commentSubmitSuccess => 'Comment submitted';

  @override
  String commentSubmitFailed(String error) {
    return 'Failed to submit comment: $error';
  }

  @override
  String shortcutCreateFailed(String error) {
    return 'Creation Failed: $error';
  }

  @override
  String get envCheckTitle => 'Environment Check';

  @override
  String get checkingLinglongEnv => 'Checking Linyaps environment...';

  @override
  String get unknownStatus => 'Unknown Status';

  @override
  String get llCliVersion => 'll-cli Version';

  @override
  String get notDetected => 'Not Detected';

  @override
  String get errorMessage => 'Error Message';

  @override
  String get repoShowFailureTitle => 'Repository read command failed';

  @override
  String repoShowFailureCommand(String command) {
    return 'Failed to read repository configuration with $command.';
  }

  @override
  String get repoShowFailureReason =>
      'This command reads repository configuration through the system service org.deepin.linglong.PackageManager.service. It can fail when the service is not running.';

  @override
  String get repoShowFailureInstalledQuestion =>
      'Already installed the app environment?';

  @override
  String get repoShowFailureRestartHint =>
      'If ll-cli and the app environment are already installed, try restarting this system service and check again.';

  @override
  String get restartPackageManagerService =>
      'Restart org.deepin.linglong.PackageManager.service';

  @override
  String get restartingPackageManagerService =>
      'Restarting org.deepin.linglong.PackageManager.service...';

  @override
  String get packageManagerServiceRestartPassed =>
      'Service restarted and environment check passed';

  @override
  String get packageManagerServiceRestartStillFailed =>
      'Service restarted, but the environment is still abnormal. Check the error details.';

  @override
  String packageManagerServiceRestartFailed(String error) {
    return 'Service restart failed: $error';
  }

  @override
  String get installingLinglong => 'Installing...';

  @override
  String get openInstallLogDirectory => 'Open Log Directory';

  @override
  String cannotOpenDirectory(String path) {
    return 'Cannot open directory: $path';
  }

  @override
  String get appIntroduction => 'App Introduction';

  @override
  String get collapse => 'Collapse';

  @override
  String get expandAll => 'Expand All';

  @override
  String get collapseCategories => 'Collapse categories';

  @override
  String get expandCategories => 'Expand categories';

  @override
  String get packageName => 'Package Name';

  @override
  String get architecture => 'Architecture';

  @override
  String get channelLabel => 'Channel';

  @override
  String get runtime => 'Runtime';

  @override
  String get license => 'License';

  @override
  String get homepage => 'Homepage';

  @override
  String get appInfo => 'App Information';

  @override
  String get versionHistory => 'Version History';

  @override
  String get versionListLoadFailed =>
      'Version list failed to load, please retry';

  @override
  String get versionListUpdateFailed =>
      'Version list update failed, showing last results';

  @override
  String get uninstallApp => 'Uninstall App';

  @override
  String uninstallConfirmMessage(String name) {
    return 'Are you sure you want to uninstall $name?\nApp data will be deleted and cannot be recovered.';
  }

  @override
  String get noDescription => 'No description available';

  @override
  String get categoryLabel => 'Category';

  @override
  String get searchNotFound => 'No related apps found';

  @override
  String get searchTryOtherKeywords => 'Try other keywords';

  @override
  String get searchInputHint => 'Enter keywords in the search box above';

  @override
  String get searchPressEnter => 'Press Enter to search';

  @override
  String searchResultCount(int count) {
    return 'Found $count results';
  }

  @override
  String get searchInstalledApps => 'Search installed apps';

  @override
  String get noMatchingApp => 'No matching app found';

  @override
  String noMatchingAppHint(String query) {
    return 'No app found for \"$query\"';
  }

  @override
  String updateCount(int count) {
    return '$count apps available for update';
  }

  @override
  String ignoredUpdatesCount(int count) {
    return 'Ignored ($count)';
  }

  @override
  String get ignoredUpdatesTitle => 'Ignored Updates';

  @override
  String get ignoredUpdatesEmptyTitle => 'No ignored apps';

  @override
  String get ignoredUpdatesEmptyDescription =>
      'Use an updatable app\'s More menu to keep its future updates hidden.';

  @override
  String get ignoreAppUpdates => 'Ignore updates for this app';

  @override
  String get restoreUpdateNotifications => 'Restore update alerts';

  @override
  String ignoredVersion(String version) {
    return 'Version when ignored: $version';
  }

  @override
  String ignoreUpdateSuccess(String appName) {
    return 'Future updates for $appName are ignored. Restore them from Ignored.';
  }

  @override
  String ignoreUpdateActiveTask(String appName) {
    return '$appName is already in the update queue and cannot be ignored yet.';
  }

  @override
  String get ignoreUpdateFailed =>
      'Failed to save the ignored update setting. Try again.';

  @override
  String get ignoreUpdateInvalidApp =>
      'This app cannot be ignored because its identifier is invalid.';

  @override
  String restoreUpdateSuccess(String appName) {
    return 'Update alerts restored for $appName.';
  }

  @override
  String get restoreUpdateFailed =>
      'Failed to restore update alerts. Try again.';

  @override
  String get restoreUpdateRefreshFailed =>
      'Update alerts were restored, but the update check failed. Try again later.';

  @override
  String a11yManageIgnoredUpdates(int count) {
    return 'Manage ignored updates, $count apps';
  }

  @override
  String a11yIgnoreAppUpdates(String appName) {
    return 'Ignore future updates for $appName';
  }

  @override
  String a11yUpdateAppMoreActions(String appName) {
    return 'More update actions for $appName';
  }

  @override
  String a11yRestoreAppUpdates(String appName) {
    return 'Restore update alerts for $appName';
  }

  @override
  String a11yIgnoredUpdateItem(String appName, String appId, String version) {
    return '$appName, app ID $appId, version when ignored $version';
  }

  @override
  String get updating => 'Updating...';

  @override
  String get updateAll => 'Update All';

  @override
  String get updateCheckFailed => 'Update check failed';

  @override
  String get noUpdate => 'No updates';

  @override
  String get allAppsUpToDate => 'All your apps are up to date';

  @override
  String get noMore => 'No more';

  @override
  String get appTitleShort => 'Linyaps Store';

  @override
  String get detectingEnv => 'Detecting Linyaps environment...';

  @override
  String get stepEnvCheck => 'Environment Check';

  @override
  String get stepAppLoad => 'Loading Apps';

  @override
  String get stepUpdateCheck => 'Checking Updates';

  @override
  String get stepQueueRecovery => 'Recovering Queue';

  @override
  String get launchFailedTitle => 'Launch failed';

  @override
  String get skip => 'Skip';

  @override
  String get cannotGetVersion => 'Cannot get version info';

  @override
  String newVersionAvailable(String version, String current) {
    return 'New version $version available!\nCurrent: $current';
  }

  @override
  String get languageZh => 'Chinese';

  @override
  String get languageSelfName => 'English';

  @override
  String get themeFollowSystem => 'Follow System';

  @override
  String get themeLight => 'Light Mode';

  @override
  String get themeDark => 'Dark Mode';

  @override
  String get clearingCache => 'Clearing...';

  @override
  String get clearCache => 'Clear Cache';

  @override
  String get clearCacheDesc =>
      'Clearing cache can free up storage space, but will re-download app icons and some data.';

  @override
  String get clearCacheConfirm => 'Confirm Clear Cache';

  @override
  String get clearCacheMessage => 'Clear all cache?';

  @override
  String get cacheCleared => 'Cache cleared';

  @override
  String get clearCacheFailed => 'Failed to clear cache';

  @override
  String get appVersion => 'App Version';

  @override
  String get appCount => 'Total Apps';

  @override
  String get operatingSystem => 'Operating System';

  @override
  String get systemArch => 'System Architecture';

  @override
  String get linglongVersion => 'Linyaps Version';

  @override
  String get checkNetwork => 'Please check network and retry';

  @override
  String get copyContainerCommand => 'Copy container command';

  @override
  String get commandCopiedToClipboard => 'Command copied to clipboard';

  @override
  String get copyAppId => 'Copy App ID';

  @override
  String stopSuccess(String name) {
    return '$name stopped';
  }

  @override
  String get stopFailed => 'Stop failed';

  @override
  String get processRefreshFailed => 'Process list refresh failed...';

  @override
  String get noRunningApps => 'No running apps';

  @override
  String get notRefreshed => 'Not refreshed';

  @override
  String get lastRefresh => 'Last refresh';

  @override
  String get refreshing => 'Refreshing';

  @override
  String get appName => 'App Name';

  @override
  String get versionNo => 'Version';

  @override
  String get source => 'Source';

  @override
  String get containerId => 'Container ID';

  @override
  String get appRunningTitle => 'App is running';

  @override
  String get appRunningMessage => 'App is running, close it first';

  @override
  String get downgradeConfirm => 'Confirm Downgrade';

  @override
  String get downgradeMessage => 'Target version is lower, confirm downgrade?';

  @override
  String get alreadyInstalledVersion => 'This version is installed';

  @override
  String get waiting => 'Waiting';

  @override
  String get completed => 'Completed';

  @override
  String get remove => 'Remove';

  @override
  String get feedbackCategories => 'Store Bug,App Update,App Issue';

  @override
  String get feedbackCategory => 'Category';

  @override
  String get overview => 'Overview';

  @override
  String get overviewHint => 'Briefly describe the issue';

  @override
  String get detailDescription => 'Detailed Description';

  @override
  String get none => 'None';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get minimize => 'Minimize';

  @override
  String get restore => 'Restore';

  @override
  String get maximize => 'Maximize';

  @override
  String get close => 'Close';

  @override
  String get goRecommend => 'Check recommendations';

  @override
  String get processRefreshFailedHint =>
      'Process list refresh failed, showing last successful data';

  @override
  String get moreActions => 'More Actions';

  @override
  String appRunningUninstallMessage(String name) {
    return '$name is currently running. All instances must be closed before uninstalling.\nForce close and uninstall?';
  }

  @override
  String get forceCloseAndUninstall => 'Force Close & Uninstall';

  @override
  String downgradeMessageWithVersion(
    String appName,
    String currentVersion,
    String targetVersion,
  ) {
    return '$appName v$currentVersion is installed, you\'re trying to install lower version v$targetVersion.\nDowngrade may cause issues, continue?';
  }

  @override
  String get confirmDowngrade => 'Confirm Downgrade';

  @override
  String reinstallMessage(String appName, String version) {
    return '$appName v$version is already installed.\nReinstall (will overwrite existing installation)?';
  }

  @override
  String get forceReinstall => 'Force Reinstall';

  @override
  String get installingLabel => 'Installing';

  @override
  String waitingCount(int count) {
    return 'Waiting ($count)';
  }

  @override
  String get detailDescriptionHint => 'Describe the issue in detail';

  @override
  String get linglongCommunity => 'Linyaps Community';

  @override
  String appDeveloperAttribution(String developerGroup) {
    return 'This application is developed by $developerGroup, a group of deepin community developers';
  }

  @override
  String get unknown => 'Unknown';

  @override
  String get copyPid => 'Copy PID';

  @override
  String get copyContainerId => 'Copy Container ID';

  @override
  String get refreshProcessList => 'Refresh Process List';

  @override
  String get stopProcess => 'Stop Process';

  @override
  String get checkUpdateNetworkError =>
      'Update check failed, please check network connection';

  @override
  String get pruneServiceTitle => 'Remove unused components?';

  @override
  String get pruneServiceMessage =>
      'Will execute ll-cli prune to remove all unused base runtime services.\n\nThis frees up disk space, but ongoing operations may need to re-download.';

  @override
  String get pruneServiceSuccess => 'Deprecated base services cleaned';

  @override
  String get pruneServiceFailed => 'Cleanup failed, please retry later';

  @override
  String get clearCacheHint =>
      'Clearing cache can free up storage space, but may require reloading app data.';

  @override
  String get pruneBaseServiceMessage =>
      'This frees up disk space by removing components your apps no longer use.\n\nIf you have several versions of the same app installed, only one may remain. Select Cancel to keep them all.';

  @override
  String get clean => 'Clean';

  @override
  String get baseServiceCleaned => 'Deprecated base services cleaned';

  @override
  String get cleanFailed => 'Cleanup failed, please retry later';

  @override
  String appCountValue(int count) {
    return '$count apps';
  }

  @override
  String get llCliVersionLabel => 'll-cli Version';

  @override
  String get rankingTabDownload => 'Downloads';

  @override
  String get rankingTabRising => 'New Apps';

  @override
  String get rankingTabUpdate => 'Updates';

  @override
  String get rankingTabHot => 'Trending';

  @override
  String get sidebarAllApps => 'All Apps';

  @override
  String get sidebarRanking => 'Ranking';

  @override
  String get installErrorGeneric => 'Installation failed';

  @override
  String get installErrorTimeout => 'Installation failed: Progress timeout';

  @override
  String get installCancelled => 'Installation cancelled';

  @override
  String get installErrorUnknown => 'Installation failed: Unknown error';

  @override
  String get installErrorAuthorizationCancelled =>
      'Administrator authorization is required. Authorization was cancelled.';

  @override
  String get installErrorHelperUnavailable =>
      'The authorization component is unavailable. Installation cannot proceed.';

  @override
  String get installErrorAuthorizationDenied =>
      'Installation requires administrator authorization, but the request was denied.';

  @override
  String get passwordFreeInstallTitle =>
      'Install without password confirmation';

  @override
  String get passwordFreeInstallSubtitle =>
      'Skip the password prompt when installing and updating apps; uninstalling and other operations keep the system authorization settings.';

  @override
  String get passwordFreeInstallConfirmTitle =>
      'Enable password-free confirmation?';

  @override
  String get passwordFreeInstallRiskDescription =>
      'Once enabled, active local users can install and update Linglong apps without a password, and this also applies to the terminal and other programs. Unverified programs may install or replace apps without your knowledge; updates may also remove old versions and related content. Uninstalling, manual cleanup and changing the system configuration still follow the existing authorization settings. This setting applies to the whole computer and remains after the store is uninstalled; turn it off here first if you no longer need it.';

  @override
  String get passwordFreeInstallConfirmAction =>
      'I understand the risks, enable';

  @override
  String get passwordFreeInstallCancelAction => 'Keep the current setting';

  @override
  String get passwordFreeInstallEnabled => 'Password-free installation enabled';

  @override
  String get passwordFreeInstallDisabled =>
      'Password-free setting for this feature disabled';

  @override
  String get passwordFreeInstallAuthCancelled =>
      'Authorization was not completed, the setting was not changed';

  @override
  String get passwordFreeInstallNeedsSync =>
      'Showing the last saved state; changing it will sync the system setting.';

  @override
  String get passwordFreeInstallRuleConflict =>
      'The system rule file conflicts with this feature template and was not modified';

  @override
  String get passwordFreeInstallUnsupported =>
      'This environment does not support modifying system authorization rules';

  @override
  String get passwordFreeInstallCacheSaveFailed =>
      'The system setting took effect, but the local state was not saved';

  @override
  String get passwordFreeInstallFailed => 'Operation failed';

  @override
  String get installErrorAppNotFoundRemote =>
      'Installation failed: App not found in remote repo';

  @override
  String get installErrorAppNotFoundLocal =>
      'Installation failed: App not found locally';

  @override
  String get installFailed => 'Installation failed';

  @override
  String get installErrorAppNotInRemote =>
      'Installation failed: App not in remote';

  @override
  String get installErrorSameVersion =>
      'Installation failed: Same version already installed';

  @override
  String get installErrorDowngrade => 'Installation failed: Downgrade required';

  @override
  String get installErrorModuleVersionNotAllowed =>
      'Installation failed: Version not allowed for module';

  @override
  String get installErrorModuleRequiresApp =>
      'Installation failed: Install app first before module';

  @override
  String get installErrorModuleExists =>
      'Installation failed: Module already exists';

  @override
  String get installErrorArchMismatch =>
      'Installation failed: Architecture mismatch';

  @override
  String get installErrorModuleNotInRemote =>
      'Installation failed: Module not in remote';

  @override
  String get installErrorMissingErofs =>
      'Installation failed: Missing erofs decompression command';

  @override
  String get installErrorUnsupportedFormat =>
      'Installation failed: Unsupported file format';

  @override
  String get installErrorNetwork => 'Installation failed: Network error';

  @override
  String get installErrorInvalidRef => 'Installation failed: Invalid reference';

  @override
  String get installErrorUnknownArch =>
      'Installation failed: Unknown architecture';

  @override
  String installErrorCode(int code) {
    return 'Installation failed: Error code $code';
  }

  @override
  String get installStatusStarting => 'Starting installation';

  @override
  String get installStatusInstallingApp => 'Installing application';

  @override
  String get installStatusInstallingRuntime => 'Installing runtime';

  @override
  String get installStatusInstallingBase => 'Installing base package';

  @override
  String get installStatusDownloadingMeta => 'Downloading metadata';

  @override
  String get installStatusDownloadingFiles => 'Downloading files';

  @override
  String get installStatusPostProcessing => 'Post-installation processing';

  @override
  String get installStatusCompleted => 'Installation complete';

  @override
  String get installStatusProcessing => 'Processing';

  @override
  String waitingForOperation(String operation) {
    return 'Waiting for $operation...';
  }

  @override
  String get operationInstall => 'Install';

  @override
  String get operationUpdate => 'Update';

  @override
  String operationPreparing(String operation, String appId) {
    return 'Preparing $operation $appId...';
  }

  @override
  String operationCancelled(String operation) {
    return '$operation cancelled';
  }

  @override
  String operationCompleted(String operation) {
    return '$operation completed';
  }

  @override
  String operationUnknown(String operation) {
    return '$operation status unknown';
  }

  @override
  String operationConfirmFailed(String operation) {
    return 'Cannot confirm $operation result';
  }

  @override
  String operationTimeout(String operation) {
    return '$operation timeout';
  }

  @override
  String operationFailed(String operation) {
    return '$operation failed';
  }

  @override
  String get taskCrashInterrupted => 'App crashed, task interrupted';

  @override
  String get taskCrashRetryHint => 'App crashed during execution, please retry';

  @override
  String uninstallFailedWithError(String error) {
    return 'Uninstall failed: $error';
  }

  @override
  String uninstallException(String error) {
    return 'Uninstall exception: $error';
  }

  @override
  String stopFailedWithError(String error) {
    return 'Stop failed: $error';
  }

  @override
  String stopException(String error) {
    return 'Stop exception: $error';
  }

  @override
  String shortcutCreatedWithPath(String path) {
    return 'Shortcut created: $path';
  }

  @override
  String shortcutCreateFailedWithError(String error) {
    return 'Creation failed: $error';
  }

  @override
  String pruneFailedWithError(String error) {
    return 'Cleanup failed: $error';
  }

  @override
  String pruneException(String error) {
    return 'Cleanup exception: $error';
  }

  @override
  String get getVersionFailed => 'Failed to get version';

  @override
  String get llCliNotInstalled => 'll-cli not installed';

  @override
  String get uosEnvInstallHint =>
      'On UOS, installing the Linyaps environment requires Developer Mode to be enabled and the current account to have root privileges (Settings > General > Developer Options > Enter Developer Mode). On managed office devices, please consult IT before proceeding.';

  @override
  String get uosAppInstallFailureHint =>
      'If you are using UOS, please confirm that Developer Mode is enabled (Settings > General > Developer Options > Enter Developer Mode). On managed office devices, please consult IT before proceeding.';

  @override
  String get appInfoUnavailable => 'Cannot get app info';

  @override
  String shortcutCreateException(String error) {
    return 'Failed to create shortcut: $error';
  }

  @override
  String get waitingForInstall => 'Waiting';

  @override
  String get cancelInstall => 'Cancel';

  @override
  String get uninstallBlockedTitle => 'Cannot Uninstall Now';

  @override
  String uninstallBlockedMessage(String activeTaskName) {
    return 'Installing/updating 「$activeTaskName」 is in progress. Linyaps does not support running install and uninstall at the same time. Please wait for the current task to finish, or cancel it first.';
  }

  @override
  String get iKnow => 'Got It';

  @override
  String get viewDownloadManager => 'View Downloads';

  @override
  String a11ySearchByTag(Object tag) {
    return 'Search by tag: $tag';
  }

  @override
  String a11yRemoveSearchTag(Object tag) {
    return 'Remove search tag: $tag';
  }

  @override
  String a11yInstallApp(Object appName) {
    return 'Install $appName';
  }

  @override
  String a11yUpdateApp(Object appName) {
    return 'Update $appName';
  }

  @override
  String a11yOpenApp(Object appName) {
    return 'Open $appName';
  }

  @override
  String a11yUninstallApp(Object appName) {
    return 'Uninstall $appName';
  }

  @override
  String get a11ySearchBox => 'Search apps';

  @override
  String get a11ySearchInputHint => 'Enter keywords to search';

  @override
  String get a11yCommentInputHint => 'Enter your comment';

  @override
  String get a11ySidebarNav => 'Sidebar navigation';

  @override
  String a11yAppCard(Object appName, Object version, Object status) {
    return '$appName, version $version, $status';
  }

  @override
  String a11yRankingItem(Object rank, Object appName) {
    return 'Rank #$rank, $appName';
  }

  @override
  String a11yProcessItem(Object name, Object pid) {
    return 'Process $name, PID $pid';
  }

  @override
  String a11yDownloadItem(Object appName, Object percent) {
    return 'Downloading $appName, $percent%';
  }

  @override
  String get a11yRecommendPage => 'Recommend';

  @override
  String get a11yAllAppsPage => 'All Apps';

  @override
  String get a11yRankingPage => 'Ranking';

  @override
  String get a11yMyAppsPage => 'My Apps';

  @override
  String get a11ySettingsPage => 'Settings';

  @override
  String get a11yAppDetailPage => 'App Details';

  @override
  String get a11yScreenshotArea => 'Screenshots';

  @override
  String get a11yCommentSection => 'Comments';

  @override
  String get a11yCarouselArea => 'Carousel';

  @override
  String get a11yAppListArea => 'App list';

  @override
  String get a11ySidebarArea => 'Sidebar';

  @override
  String get a11ySidebarResizeHandle => 'Resize sidebar width';

  @override
  String get a11ySidebarResizeHint =>
      'Drag or use the arrow keys to resize; double-click to reset';

  @override
  String get a11yMinimize => 'Minimize';

  @override
  String get a11yMaximize => 'Maximize';

  @override
  String get a11yRestore => 'Restore';

  @override
  String get a11yClose => 'Close';

  @override
  String get a11yPrevious => 'Previous';

  @override
  String get a11yNext => 'Next';

  @override
  String get a11yTabSelected => 'selected';

  @override
  String get a11yTabNotSelected => 'not selected';

  @override
  String get a11yStatusInstalled => 'installed';

  @override
  String get a11yStatusUpdatable => 'update available';

  @override
  String get a11yStatusNotInstalled => 'not installed';

  @override
  String get noAppsInCategory => 'No apps in this category';

  @override
  String get noRanking => 'No rankings available';

  @override
  String get noRecommend => 'No recommendations available';

  @override
  String get installTimeout =>
      'Installation timeout: No progress updates for an extended period';

  @override
  String get downloadManagerSlowInstallHint =>
      'If progress looks slow, required dependencies may still be installing. Please wait a little longer…';

  @override
  String get dependencyProcessingSteps => 'Dependency processing';

  @override
  String get dependencyCurrentlyProcessing => 'Processing';

  @override
  String get dependencyPreviouslyProcessed => 'Processed earlier';

  @override
  String get loadingInstalledApps => 'Loading installed apps...';

  @override
  String get appDescriptionPlaceholder => 'App description';

  @override
  String get rankingTabNewUpload => 'New Uploads';

  @override
  String get rankingTabDownloadCount => 'Downloads';

  @override
  String uploadedXHoursAgo(int count) {
    return 'Uploaded $count hours ago';
  }

  @override
  String uploadedXDaysAgo(int count) {
    return 'Uploaded $count days ago';
  }

  @override
  String uploadedOnDate(String date) {
    return 'Uploaded on $date';
  }

  @override
  String downloadedXTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString downloads',
      one: '$countString download',
    );
    return '$_temp0';
  }

  @override
  String get repoManagementHintTitle => 'Repository management only';

  @override
  String get repoManagementHintMessage =>
      'This store can only fetch app data from the official stable repository. Do not remove the stable repository, otherwise app installation will fail.';

  @override
  String get envManagementTitle => 'Linyaps Environment Management';

  @override
  String get envManagementDescription =>
      'Analyze the environment, manage repositories, repair the base environment, and move the storage location';

  @override
  String get envManagementAnalysisTab => 'Environment';

  @override
  String get envManagementRepositoryTab => 'Repositories';

  @override
  String get envManagementStorageTab => 'Storage';

  @override
  String get envManagementAnalyzing => 'Analyzing the Linyaps environment...';

  @override
  String get envManagementApplying => 'Applying operation...';

  @override
  String get envManagementNotAnalyzed =>
      'Environment analysis has not completed';

  @override
  String get envManagementHealthyTitle => 'No issues require attention';

  @override
  String get envManagementHealthyMessage =>
      'The Linyaps base environment, repositories, and local data are healthy.';

  @override
  String get envManagementBaseEnvironment => 'Base environment';

  @override
  String get envManagementRepositoryMetric => 'Repository';

  @override
  String get envManagementLocalData => 'Local data';

  @override
  String get envManagementStorageLocation => 'Storage location';

  @override
  String get envManagementNotDetected => 'Not detected';

  @override
  String get envManagementUnknown => 'Unknown';

  @override
  String envManagementUsagePercent(int percent) {
    return '$percent% used';
  }

  @override
  String get envManagementEnvironmentHealthyUpgrade =>
      'Healthy (upgrade recommended)';

  @override
  String get envManagementEnvironmentHealthy => 'Healthy';

  @override
  String get envManagementRepositoryReadFailed =>
      'Repository configuration could not be read';

  @override
  String get envManagementEnvironmentAbnormal => 'Environment issue';

  @override
  String get envRepoStatusNormal => 'Normal';

  @override
  String get envRepoStatusNotConfigured => 'Not configured';

  @override
  String get envRepoStatusMisconfigured => 'Misconfigured';

  @override
  String get envRepoStatusUnavailable => 'Unavailable';

  @override
  String get envRepoStatusUnknown => 'Unknown';

  @override
  String get envLocalDataDetectionFailed => 'Check failed';

  @override
  String get envLocalDataUnavailable => 'Unavailable';

  @override
  String get envLocalDataNormal => 'Normal';

  @override
  String get envIssueLlCliUnavailableTitle => 'll-cli is unavailable';

  @override
  String get envIssueLlCliUnavailableDescription =>
      'No usable Linyaps command-line environment was detected.';

  @override
  String get envIssueRepositoryNotConfiguredTitle =>
      'No Linyaps repository configured';

  @override
  String get envIssueRepositoryNotConfiguredDescription =>
      'No usable Linyaps repository is configured. Add or repair a repository first.';

  @override
  String get envIssueDataPermissionTitle =>
      'Linyaps data directory permissions are invalid';

  @override
  String envIssueDataPermissionDescription(String serviceUser) {
    return 'll-package-manager runs as $serviceUser, but the Linyaps data directory or key state files have incorrect ownership. Repository migration, object downloads, or layer creation might fail.';
  }

  @override
  String get envIssueLocalDataDetectionTitle =>
      'Linyaps local data check failed';

  @override
  String get envIssueLocalDataDetectionDescription =>
      'The linyaps local data read check could not run. Verify the ll-cli and package-manager service status.';

  @override
  String get envIssueLocalDataUnavailableTitle =>
      'Linyaps local data is unavailable';

  @override
  String get envIssueLocalDataUnavailableDescription =>
      'Installed app data cannot be read through the linyaps runtime path. App listing, installation, or launching might be affected. Check data directory permissions and the base environment before attempting a repair.';

  @override
  String get envIssueStorageSpaceTitle =>
      'The Linyaps storage location is low on space';

  @override
  String envIssueStorageSpaceDescription(String path, int percent) {
    return 'The filesystem containing $path is about $percent% full. Clean it up or move the storage location.';
  }

  @override
  String get envIssueRunningAppsTitle => 'Linyaps apps are running';

  @override
  String envIssueRunningAppsDescription(int count) {
    return '$count Linyaps apps are still running. Close them before moving the storage location.';
  }

  @override
  String get envRepairAction => 'Repair';

  @override
  String get envHandleAction => 'Resolve';

  @override
  String get envRepairLocalDataTitle => 'Repair Linyaps local data';

  @override
  String get envRepairLocalDataMessage =>
      'This will attempt to repair Linyaps local data with administrator privileges. If app or base environment data must be fetched again, downloads may occur and take a long time. Continue?';

  @override
  String get envRepairLocalDataConfirm => 'Run repair';

  @override
  String get envRepairPermissionTitle =>
      'Repair Linyaps data directory permissions';

  @override
  String envRepairPermissionMessage(String rootPath, String serviceUser) {
    return 'This will restore ownership of key directories and state files under $rootPath to $serviceUser with administrator privileges, then restart the Linyaps package-manager. Continue?';
  }

  @override
  String get envRepairPermissionConfirm => 'Repair permissions';

  @override
  String get envMoveStorageTitle => 'Move the Linyaps storage location';

  @override
  String envMoveStorageMessage(String rootPath, String targetPath) {
    return 'This will copy $rootPath to $targetPath and create a systemd bind mount. Make sure the target filesystem has enough space.';
  }

  @override
  String get envMoveStorageConfirm => 'Start moving';

  @override
  String get envAddRepositoryTitle => 'Add Linyaps repository';

  @override
  String get envRepositoryName => 'Repository name';

  @override
  String get envRepositoryAddress => 'Repository address';

  @override
  String get envRepositoryAliasOptional => 'Alias (optional)';

  @override
  String get envAddAction => 'Add';

  @override
  String get envSaveAction => 'Save';

  @override
  String get envDeleteAction => 'Delete';

  @override
  String envUpdateRepositoryTitle(String name) {
    return 'Edit repository address: $name';
  }

  @override
  String envSetPriorityTitle(String name) {
    return 'Set priority: $name';
  }

  @override
  String get envRepositoryPriority => 'Priority';

  @override
  String get envPriorityMustBeNumber => 'Priority must be a number';

  @override
  String get envRemoveRepositoryTitle => 'Delete repository';

  @override
  String envRemoveRepositoryMessage(String name) {
    return 'Delete repository $name?';
  }

  @override
  String get envRepositoryAdded => 'Repository added';

  @override
  String envRepositoryAddFailed(String error) {
    return 'Failed to add repository: $error';
  }

  @override
  String get envRepositoryUpdated => 'Repository updated';

  @override
  String envRepositoryUpdateFailed(String error) {
    return 'Failed to update repository: $error';
  }

  @override
  String get envPriorityUpdated => 'Priority updated';

  @override
  String envPriorityUpdateFailed(String error) {
    return 'Failed to set priority: $error';
  }

  @override
  String get envRepositoryRemoved => 'Repository deleted';

  @override
  String envRepositoryRemoveFailed(String error) {
    return 'Failed to delete repository: $error';
  }

  @override
  String get envDefaultRepositoryUpdated => 'Default repository updated';

  @override
  String envDefaultRepositoryUpdateFailed(String error) {
    return 'Failed to set the default repository: $error';
  }

  @override
  String get envMirrorEnabled => 'Mirror enabled';

  @override
  String get envMirrorDisabled => 'Mirror disabled';

  @override
  String envMirrorUpdateFailed(String error) {
    return 'Failed to change mirror status: $error';
  }

  @override
  String get envOpenLogDirectoryFailed => 'Failed to open the log folder';

  @override
  String get envRepositoryNotLoaded =>
      'Repository configuration has not loaded';

  @override
  String envRepositoryDefaultValue(String name) {
    return 'Default repository: $name';
  }

  @override
  String get envNotSet => 'Not set';

  @override
  String get envAddRepository => 'Add repository';

  @override
  String get envNoRepositories => 'No repositories configured';

  @override
  String get envDefaultBadge => 'Default';

  @override
  String envRepositoryDetails(String name, String priority) {
    return 'name=$name  priority=$priority';
  }

  @override
  String get envRepositoryActions => 'Repository actions';

  @override
  String get envEditAddress => 'Edit address';

  @override
  String get envSetDefault => 'Set as default';

  @override
  String get envSetPriority => 'Set priority';

  @override
  String get envEnableMirror => 'Enable mirror';

  @override
  String get envDisableMirror => 'Disable mirror';

  @override
  String get envCurrentStorageLocation => 'Current storage location';

  @override
  String get envStorageNotAnalyzed =>
      'Storage location analysis has not completed';

  @override
  String envStorageSummary(String path, int percent) {
    return '$path  $percent% used';
  }

  @override
  String get envNewStorageLocation => 'New storage location';

  @override
  String get envStorageMoveMethod => 'Move method';

  @override
  String envStorageMoveMethodDescription(String rootPath) {
    return 'Linyaps does not currently support changing the installation directory directly. This operation copies the data and creates a systemd bind mount at $rootPath.';
  }

  @override
  String get envMoveStorageAction => 'Move storage location';

  @override
  String get envCloseAppsBeforeMoveTitle => 'Close apps before moving';

  @override
  String envCloseAppsBeforeMoveMessage(int count) {
    return '$count Linyaps apps are still running.';
  }

  @override
  String get envResultDataPermissionCompleted =>
      'Linyaps data directory permissions were repaired';

  @override
  String get envResultDataPermissionFailed =>
      'Failed to repair Linyaps data directory permissions';

  @override
  String get envResultLocalDataUnsupported =>
      'The current system components cannot automatically remove problematic objects. Upgrade the relevant components or use your distribution\'s tools to repair Linyaps local data.';

  @override
  String get envResultLocalDataCompleted =>
      'Linyaps local data repair completed';

  @override
  String get envResultLocalDataCompletedLegacy =>
      'Linyaps local data repair completed using legacy system parameters';

  @override
  String get envResultLocalDataFailed => 'Linyaps local data repair failed';

  @override
  String get envResultLocalDataChecksumMismatch =>
      'Verification still found object checksum mismatches after automatic cleanup. If they reappear after fetching the data again, the upstream repository data or linyaps local storage compatibility may need to be fixed.';

  @override
  String get envPartialCommitsUnknown => 'some partial commits';

  @override
  String envPartialCommitsCount(int count) {
    return '$count partial commits';
  }

  @override
  String envResultLocalDataRepullCompleted(String partialCommits) {
    return 'Problematic objects were removed, $partialCommits were fetched again, and verification passed.';
  }

  @override
  String envResultLocalDataRepullCompletedLegacy(String partialCommits) {
    return 'Problematic objects were removed, $partialCommits were fetched again, and verification passed using legacy system parameters.';
  }

  @override
  String envResultLocalDataRepullFailed(String partialCommits) {
    return 'Automatically repairable objects were removed and $partialCommits were fetched again, but verification still failed. Check the log for the ref that failed to fetch or verify.';
  }

  @override
  String envResultLocalDataRepullFailedLegacy(String partialCommits) {
    return 'Automatically repairable objects were removed and $partialCommits were fetched again using legacy system parameters, but verification still failed. Check the log for the ref that failed to fetch or verify.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatch(String partialCommits) {
    return 'Automatically repairable objects were removed and $partialCommits were fetched again, but verification still found checksum mismatches. The upstream repository data might be incompatible with the linyaps local storage mode.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatchLegacy(String partialCommits) {
    return 'Automatically repairable objects were removed and $partialCommits were fetched again using legacy system parameters, but verification still found checksum mismatches. The upstream repository data might be incompatible with the linyaps local storage mode.';
  }

  @override
  String envResultStorageBlockedRunningApps(int count) {
    return '$count Linyaps apps are still running. Close them before moving the storage location.';
  }

  @override
  String get envResultStorageBlockedActiveTask =>
      'An installation or update is still active in Download Manager. Wait for it to finish or cancel it before moving the Linyaps storage location.';

  @override
  String envResultStorageBlockedNamedTask(String name) {
    return '$name is currently being processed. Wait for it to finish or cancel it before moving the Linyaps storage location.';
  }

  @override
  String envResultStorageAlreadyBindMounted(String path) {
    return '$path is already a bind mount. Review the existing mount configuration before migrating.';
  }

  @override
  String envResultStorageFilesystemUnavailable(String path) {
    return 'Could not read filesystem space for the target path: $path';
  }

  @override
  String get envResultStorageSpaceUnknown =>
      'Could not determine free space for the current or target directory. Check it and try again.';

  @override
  String envResultStorageInsufficientSpace(
    String requiredSpace,
    String availableSpace,
  ) {
    return 'The target path needs at least $requiredSpace, but only $availableSpace is available.';
  }

  @override
  String get envResultStorageTargetNotAbsolute =>
      'The target path must be absolute.';

  @override
  String get envResultStorageTargetContainsLineBreak =>
      'The target path cannot contain line breaks.';

  @override
  String get envResultStorageTargetUnsafeSystemPath =>
      'The target path cannot be a system root directory or the current Linyaps directory.';

  @override
  String get envResultStorageTargetInsideCurrentRoot =>
      'The target path cannot be inside the current Linyaps directory.';

  @override
  String get envResultStorageMoveCompleted =>
      'The Linyaps storage location was moved';

  @override
  String get envResultStorageMoveFailed =>
      'Failed to move the Linyaps storage location';

  @override
  String envResultUnexpectedFailure(String error) {
    return 'Operation failed: $error';
  }

  @override
  String get errorSolutionHelpTooltip => 'View solution';

  @override
  String get a11yErrorSolutionHelp =>
      'Find a solution for this installation error';

  @override
  String get errorSolutionNoSolution => 'No solution is available';

  @override
  String get errorSolutionQueryFailed => 'Query failed. Please try again';

  @override
  String get errorSolutionRetry => 'Try again';

  @override
  String get errorSolutionCommunityPost => 'Post in community';

  @override
  String get errorSolutionRepair => 'Repair now';

  @override
  String get errorSolutionClose => 'Close solution';

  @override
  String get errorSolutionRemoteImage => 'Remote solution image';

  @override
  String get errorSolutionImageBlocked => 'A non-network image was blocked';

  @override
  String get errorSolutionImageLoadFailed =>
      'The remote image could not be loaded';

  @override
  String get scriptReviewTitle => 'Script content preview';

  @override
  String get scriptReviewSemanticLabel =>
      'Complete repair script to be executed';

  @override
  String get executeRepairScript => 'Confirm and run';

  @override
  String get repairExecutionTitle => 'Repair';

  @override
  String get repairExecuting => 'Running the repair script…';

  @override
  String get repairOutputTitle => 'Live output';

  @override
  String get repairOutputEmpty => 'Waiting for script output…';

  @override
  String repairOutputTruncated(int count) {
    return '$count earlier lines are hidden. Open the log for the complete output.';
  }

  @override
  String get repairCompleteRetry =>
      'Repair completed. Please try the installation again.';

  @override
  String repairFailedWithExitCode(int exitCode) {
    return 'The repair script failed with exit code $exitCode.';
  }

  @override
  String get repairTimedOut =>
      'The repair script exceeded 30 minutes. Check the log to confirm the system state.';

  @override
  String repairExecutionError(String message) {
    return 'The repair script could not run: $message';
  }

  @override
  String get repairInvalidSignature =>
      'The repair script signature is invalid. Execution was blocked.';

  @override
  String get openRepairLog => 'Open log folder';

  @override
  String get copyRepairOutput => 'Copy current output';

  @override
  String repairElapsedTime(String elapsed) {
    return 'Elapsed $elapsed';
  }

  @override
  String get envBrowseNotice =>
      'You can continue browsing the store, searching for apps, and viewing details. Installing, running, and managing local apps or app updates requires a working Linglong environment.';

  @override
  String get continueBrowsing => 'Continue browsing';

  @override
  String get envRequiredTitle => 'Linglong environment required';

  @override
  String get envRequiredDescription =>
      'This feature requires a local Linglong environment. Install or repair it to manage installed apps and app updates. You can still browse the store, search for apps, and view details.';

  @override
  String get configureLinglongEnvironment => 'Install or repair environment';

  @override
  String get envInstallationInProgressNotice =>
      'Installation is in progress. Please wait until it finishes. This notice cannot be closed during installation.';

  @override
  String get a11yContinueBrowsing =>
      'Close the environment notice and continue browsing the store';

  @override
  String get a11yConfigureLinglongEnvironment =>
      'Install or repair the Linglong environment';

  @override
  String get a11yManualLinglongEnvironmentInstallation =>
      'Open the manual Linglong installation guide';

  @override
  String get a11yRecheckLinglongEnvironment =>
      'Check the Linglong environment again';

  @override
  String get a11yCopyLinglongEnvironmentDiagnostic =>
      'Copy Linglong environment diagnostics';

  @override
  String get a11yOpenLinglongInstallLogDirectory =>
      'Open the Linglong installation log folder';

  @override
  String get a11yRestartLinglongPackageManagerService =>
      'Restart the Linglong package manager service';

  @override
  String get analysisStorage => 'Storage';

  @override
  String get analysisEntryHint =>
      'View disk usage and dependencies for the installed version';

  @override
  String get analysisFootprint => 'Estimated disk usage';

  @override
  String get analysisApplication => 'Application';

  @override
  String get analysisExtension => 'Extension';

  @override
  String get localFiles => 'Local data';

  @override
  String get localCache => 'App cache';

  @override
  String get localPrefs => 'Preferences';

  @override
  String get localState => 'Saved state';

  @override
  String get localContent => 'App data';

  @override
  String get localHistory => 'Data from uninstalled apps';

  @override
  String get localEmpty => 'No private data eligible for cleanup';

  @override
  String get localKeep => 'Local data is kept by default.';

  @override
  String get localSelect => 'Select what to move to Trash';

  @override
  String get localPrivateWarning =>
      'Selected items may include sign-ins, personal files or chats.';

  @override
  String get localTrash => 'Move to Trash';

  @override
  String get localUninstall => 'Uninstall and clean up';

  @override
  String get localForce => 'Force quit, uninstall and clean up';

  @override
  String get localMoved => 'Moved to Trash. Empty Trash to free up space.';

  @override
  String get localPartial =>
      'Some items were moved to Trash. The rest were kept.';

  @override
  String get localRetained =>
      'Data kept. Refresh and try moving it to Trash again.';

  @override
  String get localBusy => 'App in use or installation changed. Data kept.';

  @override
  String get localVersions =>
      'Local data is shared and kept for other versions.';

  @override
  String get localUnavailable => 'Unable to check local data';

  @override
  String get localClosed =>
      'Close the app first. Only its private cache can be cleared while installed.';

  @override
  String localAsk(String name) {
    return 'Uninstall $name?';
  }

  @override
  String get upgradeDepsOnly => 'Update dependencies only';

  @override
  String get upgradeAllDeps => 'Update all app dependencies';

  @override
  String get upgradeAllDepsConfirmTitle => 'Update all app dependencies';

  @override
  String get upgradeAllDepsConfirmMessage =>
      'This will check and update shared dependencies (such as Base and Runtime) for all installed Linglong apps while keeping each app\'s own version unchanged.\n\nNote: Updating shared dependencies may affect other apps using the same runtime. Continue?';

  @override
  String get upgradeAllDepsTaskName => 'Dependencies of all installed apps';

  @override
  String get upgradeDepsActionLabel => 'Dependency update';

  @override
  String get favoritesTab => 'Favorites';

  @override
  String get favoriteAdd => 'Add to favorites';

  @override
  String get favoriteRemove => 'Remove from favorites';

  @override
  String favoriteAddedMessage(String name) {
    return 'Added \"$name\" to favorites';
  }

  @override
  String favoriteRemovedMessage(String name) {
    return 'Removed \"$name\" from favorites';
  }

  @override
  String get favoriteSaveFailed =>
      'Failed to save favorites. Please try again.';

  @override
  String get favoritesEmptyTitle => 'No favorite apps yet';

  @override
  String get favoritesEmptyDescription =>
      'Favorite frequently used apps from their details page or by right-clicking an app card.';

  @override
  String get searchFavoriteApps => 'Search favorite apps...';
}
