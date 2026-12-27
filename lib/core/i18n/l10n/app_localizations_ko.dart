// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get a11yMirrorAddRepository => '저장소 추가';

  @override
  String get a11yMirrorActions => '저장소 작업';

  @override
  String get a11yMirrorCopyDiagnostic => '오류 메시지 복사';

  @override
  String get a11yMirrorConfirm => '확인';

  @override
  String get a11yMirrorCancel => '취소';

  @override
  String get a11yMirrorRepositories => '저장소 미러 설정 목록';

  @override
  String get mirrorRegionTitle => '미러 지역';

  @override
  String get mirrorRegionAuto => '자동 선택';

  @override
  String get mirrorRegionChina => '중국 (CN)';

  @override
  String get mirrorRegionUnitedStates => '미국 (US)';

  @override
  String get mirrorRegionEurope => '유럽 (EU)';

  @override
  String get mirrorRegionCustom => '사용자 지정 지역';

  @override
  String get mirrorRegionCode => '지역 코드';

  @override
  String get mirrorRegionInvalid => '문자 또는 숫자로 시작하고 문자, 숫자, 하이픈, 밑줄만 사용하세요.';

  @override
  String get mirrorConfigurationUnconfirmed => '설정을 제출했지만 상태는 아직 확인되지 않았습니다';

  @override
  String get mirrorStatusUnknown => '미러 상태 알 수 없음';

  @override
  String get mirrorCustomRegionTitle => '미러 지역 설정';

  @override
  String a11yMirrorToggle(String repository) {
    return '$repository의 미러 전환';
  }

  @override
  String a11yMirrorRegion(String repository) {
    return '$repository의 미러 지역';
  }

  @override
  String get a11yMirrorDiagnostic => '미러 설정 진단';

  @override
  String get a11yAnalysisRefresh => '새로 고침';

  @override
  String get a11yAnalysisRetry => '재시도';

  @override
  String get a11yAnalysisCopy => '복사';

  @override
  String get a11yAnalysisSort => '모듈 정렬';

  @override
  String get a11yAnalysisVersion => '설치된 버전';

  @override
  String get analysisSpace => '공간 분석';

  @override
  String get analysisApp => '공간 및 의존성';

  @override
  String get analysisRepository => '저장소 사용량';

  @override
  String get analysisModulesTotal => '설치된 모듈 합계';

  @override
  String get analysisActual => '분담 추정치';

  @override
  String get analysisExclusive => '독점';

  @override
  String get analysisShared => '공유';

  @override
  String get analysisLogical => '논리';

  @override
  String get analysisDependencies => '실행 환경';

  @override
  String get analysisEmpty => '분석 데이터 없음';

  @override
  String get analysisSearch => '모듈 검색';

  @override
  String get analysisSort => '모듈 정렬';

  @override
  String get analysisAllocationNotice =>
      '공유 블록은 모듈 간에 분담됩니다. 이 값은 제거 시 확보할 수 있는 공간을 나타내지 않습니다.';

  @override
  String get analysisInstalledVersion => '설치된 버전';

  @override
  String get analysisNoMatches => '일치하는 모듈 없음';

  @override
  String get analysisDescending => '큰 순서';

  @override
  String get a11yAnalysisArea => '공간 분석';

  @override
  String get a11yAnalysisApp => '공간 및 의존성';

  @override
  String get appTitle => 'Linyaps 스토어 커뮤니티 에디션';

  @override
  String get linuxDesktopNameNightly => 'Linyaps 스토어 커뮤니티 에디션 Nightly';

  @override
  String get linuxDesktopGenericName => '앱 스토어';

  @override
  String get linuxDesktopComment => 'Linyaps 앱 탐색, 설치 및 관리';

  @override
  String get linuxDesktopCommentNightly =>
      'Linyaps 앱을 탐색, 설치, 관리하기 위한 Nightly 빌드';

  @override
  String get linuxDesktopKeywords => 'linyaps;스토어;앱;패키지;';

  @override
  String get linuxAppStreamDescription =>
      'Linyaps 앱을 탐색, 설치, 관리하는 데스크톱 앱 스토어입니다.';

  @override
  String get recommend => '추천';

  @override
  String get allApps => '전체 앱';

  @override
  String get ranking => '순위';

  @override
  String get myApps => '내 앱';

  @override
  String get update => '업데이트';

  @override
  String get settings => '설정';

  @override
  String get category => '카테고리';

  @override
  String get office => '오피스';

  @override
  String get system => '시스템';

  @override
  String get develop => '개발';

  @override
  String get entertainment => '엔터테인먼트';

  @override
  String get searchPlaceholder => '여기에 검색할 앱을 입력하세요';

  @override
  String get search => '검색';

  @override
  String get refresh => '새로 고침';

  @override
  String get linglongRecommend => 'Linyaps 추천';

  @override
  String get loading => '불러오는 중...';

  @override
  String get installing => '설치 중...';

  @override
  String get success => '성공';

  @override
  String get failed => '실패';

  @override
  String get cancel => '취소';

  @override
  String get noMoreData => '더 이상 데이터가 없습니다';

  @override
  String get install => '설치';

  @override
  String get uninstall => '제거';

  @override
  String get open => '열기';

  @override
  String get update_action => '업데이트';

  @override
  String get run => '실행';

  @override
  String get confirm => '확인';

  @override
  String get viewDetail => '상세 보기';

  @override
  String get screenShots => '스크린샷';

  @override
  String get versionSelect => '버전 선택';

  @override
  String get versionNumber => '버전 번호';

  @override
  String get appType => '앱 유형';

  @override
  String get channel => '채널';

  @override
  String get mode => '모드';

  @override
  String get repoSource => '저장소 소스';

  @override
  String get fileSize => '파일 크기';

  @override
  String get downloadCount => '다운로드 수';

  @override
  String get operation => '작업';

  @override
  String get linglongProcess => 'Linyaps 프로세스';

  @override
  String get baseSetting => '기본 설정';

  @override
  String get about => '정보';

  @override
  String get envMissing => '현재 시스템에 Linyaps 환경이 없습니다';

  @override
  String get envMissingDetail =>
      '시스템에 Linyaps 구성 요소가 없거나 버전이 낮아, 먼저 설치해야 스토어를 사용할 수 있습니다.';

  @override
  String get autoInstall => '자동 설치';

  @override
  String get manualInstall => '수동 설치';

  @override
  String get recheck => '다시 검사';

  @override
  String get exitStore => '스토어 종료';

  @override
  String get errorNetwork => '네트워크 연결에 실패했습니다';

  @override
  String get errorNetworkDetail => '네트워크 연결을 확인한 후 다시 시도하세요';

  @override
  String get errorInstallFailed => '설치 실패';

  @override
  String get errorUninstallFailed => '제거 실패';

  @override
  String get errorUpdateFailed => '업데이트 실패';

  @override
  String get errorUnknown => '알 수 없는 오류';

  @override
  String get retry => '재시도';

  @override
  String get downloading => '다운로드 중...';

  @override
  String get downloadComplete => '다운로드 완료';

  @override
  String get installComplete => '설치 완료';

  @override
  String get uninstallComplete => '제거 완료';

  @override
  String get updateComplete => '업데이트 완료';

  @override
  String get noApps => '앱이 없습니다';

  @override
  String get noInstalledApps => '설치된 앱이 없습니다';

  @override
  String get noInstalledAppsHint => '아직 Linyaps 앱을 설치하지 않았습니다. 추천 페이지를 둘러보세요';

  @override
  String get noUpdateApps => '사용 가능한 업데이트가 없습니다';

  @override
  String get version => '버전';

  @override
  String get size => '크기';

  @override
  String get description => '소개';

  @override
  String get developer => '개발자';

  @override
  String get confirmDelete => '삭제 확인';

  @override
  String get confirmDeleteMessage => '이 항목을 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get confirmUninstall => '제거 확인';

  @override
  String get confirmUninstallMessage => '이 앱을 제거하시겠습니까?';

  @override
  String get noData => '데이터가 없습니다';

  @override
  String get noDataDescription => '아직 표시할 내용이 없습니다';

  @override
  String get pageNotFound => '페이지를 찾을 수 없음';

  @override
  String get pageNotFoundDescription => '죄송합니다. 페이지를 찾을 수 없습니다';

  @override
  String get backToHome => '홈으로 돌아가기';

  @override
  String get searchApps => '앱 검색...';

  @override
  String get languageSettings => '언어 설정';

  @override
  String get themeSettings => '테마 설정';

  @override
  String get fontSettings => '글꼴 설정';

  @override
  String get cacheManagement => '캐시 관리';

  @override
  String get storeOptions => '스토어 옵션';

  @override
  String get fontSettingsHint => '시스템 글꼴 설정이 기본값이며, 아래 조정은 그 위에 더해집니다.';

  @override
  String get fontSizeAdjustment => '글꼴 크기';

  @override
  String get fontWeightAdjustmentLabel => '글꼴 굵기';

  @override
  String get fontWeightLighter => '가늘게';

  @override
  String get fontWeightNormal => '표준';

  @override
  String get fontWeightBolder => '굵게';

  @override
  String fontScalePercent(int percent) {
    return '$percent%';
  }

  @override
  String get checkUpdate => '업데이트 확인';

  @override
  String currentVersion(String version) {
    return '현재 버전: $version';
  }

  @override
  String newVersionFound(String tagName, String currentVersion) {
    return '새 버전 $tagName 발견, 현재 버전 $currentVersion';
  }

  @override
  String alreadyLatest(String version) {
    return '현재 $version (은)는 최신 버전입니다';
  }

  @override
  String get checkingUpdate => '업데이트 확인 중...';

  @override
  String get goDownload => '다운로드로 이동';

  @override
  String get updateNow => '지금 업데이트';

  @override
  String get updateDetectingInstallation => '설치 방식을 감지하는 중...';

  @override
  String get updateResolvingAsset => '설치 패키지를 선택하는 중...';

  @override
  String get updateDownloading => '업데이트 패키지를 다운로드하는 중...';

  @override
  String get updateVerifying => '업데이트 패키지를 검증하는 중...';

  @override
  String get updateInstalling => '업데이트를 설치하는 중...';

  @override
  String get updateSucceeded => '업데이트가 설치되었습니다. 새 버전을 사용하려면 앱을 닫았다가 다시 열어 주세요';

  @override
  String get updateFailed => '업데이트 실패';

  @override
  String get updateCancelled => '업데이트가 취소되었습니다';

  @override
  String get updateRetry => '재시도';

  @override
  String get updateManualInstallHint =>
      '자동 업데이트가 불가능합니다. 다운로드 페이지에서 수동으로 설치해 주세요';

  @override
  String get updateUnsupportedArch => '현재 아키텍처는 자동 설치를 지원하지 않습니다';

  @override
  String get updateChecksumMissing => '업데이트 패키지의 체크섬 정보가 없어 설치를 중단했습니다';

  @override
  String get updateChecksumFailed => '업데이트 패키지 검증에 실패하여 설치를 중단했습니다';

  @override
  String get cacheSize => '캐시 크기';

  @override
  String get startupCheckUpdate => '시작 시 스토어 업데이트 확인';

  @override
  String get startupCheckUpdateDesc => '시작할 때마다 새 버전 여부를 확인합니다';

  @override
  String get systemNotifications => '시스템 알림';

  @override
  String get systemNotificationsDescription =>
      '일괄 업데이트 완료 후 데스크톱 알림으로 결과를 표시합니다';

  @override
  String get userExperienceProgram => '사용자 경험 개선 프로그램';

  @override
  String get userExperienceProgramDesc => '익명 사용 통계를 보내 스토어 개선에 도움을 주세요';

  @override
  String get userExperienceProgramDialogIntro =>
      '사용자 경험 개선 프로그램에 참여하면 Linyaps 스토어가 더 나아지는 데 도움이 됩니다. 수집하는 정보는 소량의 익명 정보뿐이며, 앱 추천과 다운로드 경험 개선에 사용됩니다:';

  @override
  String get userExperienceProgramDialogItemIdentity =>
      '익명 기기 식별자(무작위 문자열로 신원을 식별할 수 없음)';

  @override
  String get userExperienceProgramDialogItemSystem =>
      '시스템 아키텍처, 시스템 버전과 커널 정보, 호스트명, Linyaps 환경 버전';

  @override
  String get userExperienceProgramDialogItemApps =>
      '설치된 Linyaps 앱 목록과 앱의 설치·업데이트·제거 기록';

  @override
  String get userExperienceProgramDialogItemNetwork => '네트워크 주소(지역 통계에만 사용)';

  @override
  String get userExperienceProgramDialogFooter =>
      '이 정보는 실제 신원과 연결되지 않으며 신원 확인에도 사용되지 않습니다. 스위치는 언제든 끌 수 있으며, 끄면 어떠한 데이터도 전송되지 않습니다.';

  @override
  String get a11yUserExperienceProgramInfo => '사용자 경험 개선 프로그램의 수집 정보 설명 보기';

  @override
  String updateBatchAllSucceededTitle(int count) {
    return '$count개 앱이 업데이트되었습니다';
  }

  @override
  String get updateBatchFinishedTitle => '일괄 업데이트가 종료되었습니다';

  @override
  String get updateBatchNoSuccessTitle => '앱 업데이트가 완료되지 않았습니다';

  @override
  String updateBatchResultSummary(String summary) {
    return '결과: $summary';
  }

  @override
  String get updateBatchResultSeparator => ', ';

  @override
  String updateBatchSucceededCount(int count) {
    return '성공 $count개';
  }

  @override
  String updateBatchFailedCount(int count) {
    return '실패 $count개';
  }

  @override
  String updateBatchCancelledCount(int count) {
    return '취소 $count개';
  }

  @override
  String updateBatchInterruptedCount(int count) {
    return '중단 $count개';
  }

  @override
  String get updateBatchAppNameSeparator => ', ';

  @override
  String updateBatchUpdatedApps(String names) {
    return '업데이트됨: $names';
  }

  @override
  String updateBatchUpdatedAppsOverflow(String names, int remainingCount) {
    return '업데이트됨: $names 외 $remainingCount개';
  }

  @override
  String get softwareRendering => '소프트웨어 렌더링';

  @override
  String get softwareRenderingEnabled => '소프트웨어 렌더링';

  @override
  String get hardwareRenderingEnabled => '하드웨어 렌더링';

  @override
  String get rendererModeDetecting => '현재 렌더링 상태를 감지하는 중…';

  @override
  String get rendererModeDetectFailed =>
      '현재 렌더링 상태를 가져올 수 없지만, 다음 시작에 사용할 렌더링 방식은 저장할 수 있습니다.';

  @override
  String rendererModeCurrentStatus(Object mode, Object reason) {
    return '현재 $mode 사용 중. $reason';
  }

  @override
  String rendererModeReasonEnvironment(Object value) {
    return '현재 렌더링 모드는 환경 변수 $value 에 의해 제어됩니다.';
  }

  @override
  String get rendererModeReasonUserPreference => '저장된 설정에 따라 적용되었습니다.';

  @override
  String get rendererModeReasonCpuFallback =>
      '호환성을 높이기 위해 이 기기에서는 기본적으로 소프트웨어 렌더링을 사용합니다.';

  @override
  String get rendererModeReasonDefault => '이 기기에서는 기본적으로 하드웨어 렌더링을 사용합니다.';

  @override
  String rendererModeEnvLocked(Object value) {
    return '환경 변수 $value 이(가) 감지되었습니다. 현재 렌더링 모드는 시스템 환경이 제어하므로 여기서 변경할 수 없습니다.';
  }

  @override
  String rendererModeNextLaunchStatus(Object mode) {
    return '다음 시작부터 $mode을(를) 사용합니다.';
  }

  @override
  String get rendererModeWhitelistHint =>
      '보다 안정적인 화면 표시를 위해 이 기기에서는 소프트웨어 렌더링을 유지하는 것이 좋습니다.';

  @override
  String get rendererModeHardwareRiskHint =>
      '다음 시작부터 하드웨어 렌더링을 사용합니다. 화면이 정상적으로 표시되지 않으면 아래 명령으로 복구할 수 있습니다.';

  @override
  String get rendererModeDisableWarningTitle => '소프트웨어 렌더링 해제 확인';

  @override
  String get rendererModeDisableWarningMessage =>
      '이 기기에서 소프트웨어 렌더링을 해제하면 앱이 정상적으로 표시되지 않을 수 있습니다. 보다 안정적인 화면 표시를 위해 소프트웨어 렌더링을 유지하는 것이 좋습니다.';

  @override
  String rendererModeDetectedCpu(Object cpu) {
    return '이 기기의 프로세서: $cpu';
  }

  @override
  String get rendererModeDisableBlackScreenHint =>
      '다음 시작 후 앱이 정상적으로 표시되지 않으면 터미널에서 아래 명령을 실행한 후 앱을 다시 열어 주세요.';

  @override
  String get rendererModeDataDirectoryLabel => '데이터 디렉터리';

  @override
  String get rendererModeDeleteCommandLabel => '삭제 명령';

  @override
  String get rendererModeSaveCommandHint =>
      '앱이 정상적으로 표시되지 않을 경우에 대비해 이 명령을 복사해 두는 것이 좋습니다.';

  @override
  String get rendererModeDisableConfirm => '계속 해제';

  @override
  String get rendererModeSavedSoftware => '소프트웨어 렌더링으로 전환되었습니다. 다음 시작 시 적용됩니다.';

  @override
  String get rendererModeSavedHardware => '하드웨어 렌더링으로 전환되었습니다. 다음 시작 시 적용됩니다.';

  @override
  String get rendererModeSaveFailed => '렌더링 설정 저장에 실패했습니다. 잠시 후 다시 시도하세요.';

  @override
  String get showBaseServices => '기반 런타임 서비스 표시';

  @override
  String get autoPruneDependencies => '사용하지 않는 의존성 자동 정리';

  @override
  String get autoPruneDependenciesDescription =>
      '업데이트 또는 제거 후 사용하지 않는 의존성을 정리합니다. 끄면 의존성은 유지되지만 이전 앱 버전 보존은 보장되지 않습니다.';

  @override
  String get a11yAutoPruneDependencies => '사용하지 않는 의존성 자동 정리';

  @override
  String get showBaseServicesDesc => '설치된 목록에 기반 런타임 서비스를 표시합니다';

  @override
  String get cleanDeprecatedServices => '폐기된 기반 서비스 정리';

  @override
  String get cleanDeprecatedServicesDesc =>
      '더 이상 사용되지 않는 기반 런타임 서비스를 제거하여 디스크 공간을 확보합니다';

  @override
  String get checkNewVersion => '새 버전 확인';

  @override
  String get feedbackMenu => '피드백';

  @override
  String get officialWebsite => '공식 웹사이트';

  @override
  String get communityExchange => '커뮤니티';

  @override
  String get aboutDevelopers => '개발자 정보';

  @override
  String get feedbackTitle => '피드백';

  @override
  String get uploadLog => '로그 파일 함께 전송';

  @override
  String get noPrivacyInfo => '로그에는 개인정보가 포함되어 있지 않습니다';

  @override
  String get submitFeedback => '제출';

  @override
  String get feedbackHint => '문제 개요 또는 설명을 입력해 주세요';

  @override
  String get feedbackSuccess => '피드백 감사합니다!';

  @override
  String get feedbackFailed => '피드백 제출에 실패했습니다. 잠시 후 다시 시도하세요';

  @override
  String get confirmExit => '종료 확인';

  @override
  String get exitWithInstalling => '진행 중인 설치 작업이 있습니다. 종료하시겠습니까?';

  @override
  String get exitBtn => '종료';

  @override
  String get downloadManager => '다운로드 관리';

  @override
  String get downloadTaskStatusPending => '대기 중';

  @override
  String get downloadTaskStatusDownloading => '다운로드 중';

  @override
  String get downloadTaskStatusInstalling => '설치 중';

  @override
  String get downloadTaskStatusSuccess => '완료';

  @override
  String get downloadTaskStatusFailed => '실패';

  @override
  String get downloadTaskStatusCancelled => '취소됨';

  @override
  String get downloadTaskStatusInterrupted => '중단됨';

  @override
  String get downloadTaskStatusCurrent => '현재 작업';

  @override
  String get downloadWaitingForTask => '다운로드 작업 시작 대기 중';

  @override
  String downloadRealtimeSpeed(String speed) {
    return '실시간 속도 $speed';
  }

  @override
  String downloadHistoryCount(int count) {
    return '기록 $count건';
  }

  @override
  String ogInstallRequestReceived(String appName) {
    return '웹에서 온 설치 요청을 받았습니다: $appName';
  }

  @override
  String ogInstallEnqueued(String appName) {
    return '다운로드 관리에 추가되었습니다: $appName';
  }

  @override
  String get ogInstallInvalidLink => '웹 설치 링크를 인식할 수 없습니다. og://appId 만 지원합니다';

  @override
  String get ogInstallEnvironmentUnavailable =>
      'Linyaps 실행 환경을 사용할 수 없어 웹 자동 설치가 현재 불가능합니다';

  @override
  String ogInstallDuplicate(String appName) {
    return '$appName 은(는) 이미 다운로드 관리에 있습니다';
  }

  @override
  String get ogInstallDetailFailed => '앱 정보를 가져올 수 없어 설치를 시작하지 않았습니다';

  @override
  String ogInstallDetailFailedWithError(String error) {
    return '앱 정보를 가져올 수 없어 설치를 시작하지 않았습니다: $error';
  }

  @override
  String get clearRecords => '기록 비우기';

  @override
  String get noDownloadTasks => '다운로드 작업이 없습니다';

  @override
  String cannotOpenLink(String url) {
    return '링크를 열 수 없습니다: $url';
  }

  @override
  String get envCheckPassed => '설치 완료, 환경 검사 통과';

  @override
  String get envCheckFailed => '설치는 완료되었지만 환경에 여전히 문제가 있습니다. 확인해 주세요';

  @override
  String launching(String appName) {
    return '$appName 실행 중...';
  }

  @override
  String launchFailed(String error) {
    return '실행 실패: $error';
  }

  @override
  String copied(String value) {
    return '복사됨: $value';
  }

  @override
  String get shareLink => '공유';

  @override
  String shareMessage(String name) {
    return '\"$name\" 앱을 한번 보세요';
  }

  @override
  String get linkCopied => '링크가 복사되었습니다. 공유해 보세요';

  @override
  String get shareFailed => '공유 실패';

  @override
  String get createDesktopShortcut => '바탕화면 바로 가기 만들기';

  @override
  String get appDetailTitle => '앱 상세';

  @override
  String get appNotFound => '앱 정보를 찾을 수 없습니다';

  @override
  String get noVersionHistory => '버전 기록이 없습니다';

  @override
  String get installedBadge => '설치됨';

  @override
  String get versionInstallTargetMissing =>
      '해당 설치 버전을 찾을 수 없습니다. 새로 고친 후 다시 시도하세요';

  @override
  String uninstallFailed(String result) {
    return '제거 실패: $result';
  }

  @override
  String uninstallSuccess(String name) {
    return '$name 제거됨';
  }

  @override
  String uninstallError(String error) {
    return '제거 이상: $error';
  }

  @override
  String get commandCopied => '명령이 클립보드에 복사되었습니다. 터미널에 붙여넣어 실행하세요';

  @override
  String get copy => '복사';

  @override
  String get copyLog => '로그 복사';

  @override
  String get copySucceeded => '복사 성공';

  @override
  String get copyErrorMessage => '오류 메시지 복사';

  @override
  String get skipCheck => '검사 건너뛰기';

  @override
  String get loadFailed => '불러오기 실패';

  @override
  String get shortcutCreated => '바로 가기가 생성되었습니다';

  @override
  String get appComments => '댓글';

  @override
  String get appCommentsEmpty => '아직 댓글이 없습니다. 첫 댓글을 남겨 보세요';

  @override
  String get commentInputHint => '이 앱의 사용 경험을 이야기해 보세요';

  @override
  String get submitComment => '댓글 달기';

  @override
  String get commentVersionLabel => '관련 버전';

  @override
  String get anonymousComment => '익명 방문자';

  @override
  String get commentHelpful => '도움돼요';

  @override
  String get commentNotHelpful => '도움 안 돼요';

  @override
  String get commentAnonymousHint => '익명 댓글이며 최신 순으로 표시됩니다';

  @override
  String get commentSubmitSuccess => '댓글이 제출되었습니다';

  @override
  String commentSubmitFailed(String error) {
    return '댓글 제출 실패: $error';
  }

  @override
  String shortcutCreateFailed(String error) {
    return '생성 실패: $error';
  }

  @override
  String get envCheckTitle => '환경 검사';

  @override
  String get checkingLinglongEnv => 'Linyaps 환경을 검사하는 중...';

  @override
  String get unknownStatus => '알 수 없는 상태';

  @override
  String get llCliVersion => 'll-cli 버전';

  @override
  String get notDetected => '감지되지 않음';

  @override
  String get errorMessage => '오류 메시지';

  @override
  String get repoShowFailureTitle => '저장소 읽기 명령 실행 실패';

  @override
  String repoShowFailureCommand(String command) {
    return '$command 을(를) 실행해 Linyaps 저장소 설정을 읽는 데 실패했습니다.';
  }

  @override
  String get repoShowFailureReason =>
      '이 명령은 시스템 서비스 org.deepin.linglong.PackageManager.service 를 통해 저장소 설정을 읽습니다. 서비스가 실행 중이 아니면 실패를 반환합니다.';

  @override
  String get repoShowFailureInstalledQuestion => '앱 환경을 이미 설치하셨나요?';

  @override
  String get repoShowFailureRestartHint =>
      'll-cli 와 앱 환경이 설치되어 있다면 해당 시스템 서비스를 재시작한 후 다시 검사해 보세요.';

  @override
  String get restartPackageManagerService =>
      'org.deepin.linglong.PackageManager.service 재시작 시도';

  @override
  String get restartingPackageManagerService =>
      'org.deepin.linglong.PackageManager.service 재시작 중...';

  @override
  String get packageManagerServiceRestartPassed => '서비스가 재시작되었으며 환경 검사를 통과했습니다';

  @override
  String get packageManagerServiceRestartStillFailed =>
      '서비스는 재시작되었지만 환경에 여전히 문제가 있습니다. 오류 메시지를 확인하세요';

  @override
  String packageManagerServiceRestartFailed(String error) {
    return '서비스 재시작 실패: $error';
  }

  @override
  String get installingLinglong => '설치 중...';

  @override
  String get openInstallLogDirectory => '로그 디렉터리 열기';

  @override
  String cannotOpenDirectory(String path) {
    return '디렉터리를 열 수 없습니다: $path';
  }

  @override
  String get appIntroduction => '앱 소개';

  @override
  String get collapse => '접기';

  @override
  String get expandAll => '모두 펼치기';

  @override
  String get collapseCategories => '카테고리 접기';

  @override
  String get expandCategories => '카테고리 펼치기';

  @override
  String get packageName => '패키지 이름';

  @override
  String get architecture => '아키텍처';

  @override
  String get channelLabel => '채널';

  @override
  String get runtime => '런타임';

  @override
  String get license => '라이선스';

  @override
  String get homepage => '홈페이지';

  @override
  String get appInfo => '앱 정보';

  @override
  String get versionHistory => '버전 기록';

  @override
  String get versionListLoadFailed => '버전 목록을 불러오지 못했습니다. 다시 시도하세요';

  @override
  String get versionListUpdateFailed => '버전 목록 갱신에 실패하여 마지막 결과를 표시합니다';

  @override
  String get uninstallApp => '앱 제거';

  @override
  String uninstallConfirmMessage(String name) {
    return '$name 을(를) 제거하시겠습니까?\n제거 후 앱 데이터가 삭제되며 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get noDescription => '설명 없음';

  @override
  String get categoryLabel => '카테고리';

  @override
  String get searchNotFound => '관련 앱을 찾을 수 없습니다';

  @override
  String get searchTryOtherKeywords => '다른 키워드로 검색해 보세요';

  @override
  String get searchInputHint => '상단 검색창에 키워드 입력';

  @override
  String get searchPressEnter => 'Enter 키로 앱 검색 시작';

  @override
  String searchResultCount(int count) {
    return '$count개의 결과를 찾았습니다';
  }

  @override
  String get searchInstalledApps => '설치된 앱 검색';

  @override
  String get noMatchingApp => '일치하는 앱을 찾을 수 없습니다';

  @override
  String noMatchingAppHint(String query) {
    return '\"$query\" 관련 앱을 찾지 못했습니다';
  }

  @override
  String updateCount(int count) {
    return '총 $count개의 앱을 업데이트할 수 있습니다';
  }

  @override
  String ignoredUpdatesCount(int count) {
    return '제외됨 ($count)';
  }

  @override
  String get ignoredUpdatesTitle => '제외된 업데이트';

  @override
  String get ignoredUpdatesEmptyTitle => '제외된 앱이 없습니다';

  @override
  String get ignoredUpdatesEmptyDescription =>
      '업데이트 가능한 앱의 더보기 메뉴에서 업그레이드를 원하지 않는 앱을 계속 제외할 수 있습니다.';

  @override
  String get ignoreAppUpdates => '이 앱의 업데이트 제외';

  @override
  String get restoreUpdateNotifications => '업데이트 알림 복원';

  @override
  String ignoredVersion(String version) {
    return '제외 시 버전: $version';
  }

  @override
  String ignoreUpdateSuccess(String appName) {
    return '$appName 의 이후 업데이트를 제외했습니다. \'제외됨\'에서 복원할 수 있습니다';
  }

  @override
  String ignoreUpdateActiveTask(String appName) {
    return '$appName 이(가) 업데이트 대기열에 있어 지금은 제외할 수 없습니다';
  }

  @override
  String get ignoreUpdateFailed => '업데이트 제외 설정 저장에 실패했습니다. 다시 시도하세요';

  @override
  String get ignoreUpdateInvalidApp => '이 앱은 제외할 수 없습니다: 앱 식별자가 잘못되었습니다';

  @override
  String restoreUpdateSuccess(String appName) {
    return '$appName 의 업데이트 알림을 복원했습니다';
  }

  @override
  String get restoreUpdateFailed => '업데이트 알림 복원에 실패했습니다. 다시 시도하세요';

  @override
  String get restoreUpdateRefreshFailed =>
      '업데이트 알림은 복원되었지만 업데이트 확인에 실패했습니다. 나중에 다시 시도할 수 있습니다';

  @override
  String a11yManageIgnoredUpdates(int count) {
    return '제외된 업데이트 관리, 총 $count개 앱';
  }

  @override
  String a11yIgnoreAppUpdates(String appName) {
    return '$appName 의 이후 업데이트 제외';
  }

  @override
  String a11yUpdateAppMoreActions(String appName) {
    return '$appName 의 기타 업데이트 작업';
  }

  @override
  String a11yRestoreAppUpdates(String appName) {
    return '$appName 의 업데이트 알림 복원';
  }

  @override
  String a11yIgnoredUpdateItem(String appName, String appId, String version) {
    return '$appName, 앱 ID $appId, 제외 시 버전 $version';
  }

  @override
  String get updating => '업데이트 중...';

  @override
  String get updateAll => '모두 업데이트';

  @override
  String get updateCheckFailed => '업데이트 확인 실패';

  @override
  String get noUpdate => '업데이트 없음';

  @override
  String get allAppsUpToDate => '모든 앱이 최신 버전입니다';

  @override
  String get noMore => '더 이상 없습니다';

  @override
  String get appTitleShort => 'Linyaps 스토어';

  @override
  String get detectingEnv => 'Linyaps 환경을 감지하는 중...';

  @override
  String get stepEnvCheck => '환경 검사';

  @override
  String get stepAppLoad => '앱 불러오기';

  @override
  String get stepUpdateCheck => '업데이트 확인';

  @override
  String get stepQueueRecovery => '대기열 복구';

  @override
  String get launchFailedTitle => '실행 실패';

  @override
  String get skip => '건너뛰기';

  @override
  String get cannotGetVersion => '버전 정보를 가져올 수 없습니다';

  @override
  String newVersionAvailable(String version, String current) {
    return '새 버전 $version 발견!\n현재 버전: $current';
  }

  @override
  String get languageZh => '中文';

  @override
  String get languageSelfName => '한국어';

  @override
  String get themeFollowSystem => '시스템 따르기';

  @override
  String get themeLight => '라이트 모드';

  @override
  String get themeDark => '다크 모드';

  @override
  String get clearingCache => '지우는 중...';

  @override
  String get clearCache => '캐시 지우기';

  @override
  String get clearCacheDesc =>
      '캐시를 지우면 저장 공간을 확보할 수 있지만, 앱 아이콘과 일부 데이터를 다시 다운로드하게 됩니다.';

  @override
  String get clearCacheConfirm => '캐시 지우기 확인';

  @override
  String get clearCacheMessage => '모든 캐시를 지우시겠습니까?';

  @override
  String get cacheCleared => '캐시가 지워졌습니다';

  @override
  String get clearCacheFailed => '캐시 지우기 실패';

  @override
  String get appVersion => '앱 버전';

  @override
  String get appCount => '수록된 앱 수';

  @override
  String get operatingSystem => '운영체제';

  @override
  String get systemArch => '시스템 아키텍처';

  @override
  String get linglongVersion => 'Linyaps 버전';

  @override
  String get checkNetwork => '네트워크 연결을 확인한 후 다시 시도하세요';

  @override
  String get copyContainerCommand => '컨테이너 진입 명령 복사';

  @override
  String get commandCopiedToClipboard => '명령이 클립보드에 복사되었습니다';

  @override
  String get copyAppId => '앱 ID 복사';

  @override
  String stopSuccess(String name) {
    return '$name 이(가) 중지되었습니다';
  }

  @override
  String get stopFailed => '중지 실패';

  @override
  String get processRefreshFailed => '프로세스 목록 새로 고침 실패...';

  @override
  String get noRunningApps => '현재 실행 중인 Linyaps 앱이 없습니다';

  @override
  String get notRefreshed => '아직 새로 고치지 않음';

  @override
  String get lastRefresh => '마지막 새로 고침';

  @override
  String get refreshing => '새로 고치는 중';

  @override
  String get appName => '앱 이름';

  @override
  String get versionNo => '버전 번호';

  @override
  String get source => '출처';

  @override
  String get containerId => '컨테이너 ID';

  @override
  String get appRunningTitle => '앱이 실행 중입니다';

  @override
  String get appRunningMessage => '이 앱이 실행 중이므로 제거하려면 먼저 종료해야 합니다';

  @override
  String get downgradeConfirm => '다운그레이드 확인';

  @override
  String get downgradeMessage => '대상 버전이 현재 버전보다 낮습니다. 다운그레이드하시겠습니까?';

  @override
  String get alreadyInstalledVersion => '이 버전은 이미 설치되어 있습니다';

  @override
  String get waiting => '대기 중';

  @override
  String get completed => '완료';

  @override
  String get remove => '삭제';

  @override
  String get feedbackCategories => '스토어 결함,앱 업데이트,앱 장애';

  @override
  String get feedbackCategory => '문제 분류';

  @override
  String get overview => '개요';

  @override
  String get overviewHint => '문제를 간략히 설명해 주세요';

  @override
  String get detailDescription => '상세 설명';

  @override
  String get none => '없음';

  @override
  String get clearSearch => '검색어 지우기';

  @override
  String get minimize => '최소화';

  @override
  String get restore => '복원';

  @override
  String get maximize => '최대화';

  @override
  String get close => '닫기';

  @override
  String get goRecommend => '추천 페이지를 둘러보세요';

  @override
  String get processRefreshFailedHint =>
      '프로세스 목록 새로 고침에 실패했습니다. 현재 표시된 것은 마지막 성공 시점의 데이터입니다';

  @override
  String get moreActions => '더보기';

  @override
  String appRunningUninstallMessage(String name) {
    return '$name 이(가) 현재 실행 중이므로 제거 전에 실행 중인 모든 인스턴스를 강제 종료해야 합니다.\n강제 종료 후 제거하시겠습니까?';
  }

  @override
  String get forceCloseAndUninstall => '강제 종료 후 제거';

  @override
  String downgradeMessageWithVersion(
    String appName,
    String currentVersion,
    String targetVersion,
  ) {
    return '현재 $appName v$currentVersion 이(가) 설치되어 있으며, 더 낮은 버전 v$targetVersion 을(를) 설치하려 합니다.\n다운그레이드 시 기능 이상이 발생할 수 있습니다. 계속하시겠습니까?';
  }

  @override
  String get confirmDowngrade => '다운그레이드 확인';

  @override
  String reinstallMessage(String appName, String version) {
    return '$appName v$version 이(가) 이미 설치되어 있습니다.\n다시 설치하시겠습니까(기존 설치를 덮어씁니다)?';
  }

  @override
  String get forceReinstall => '강제 재설치';

  @override
  String get installingLabel => '설치 중';

  @override
  String waitingCount(int count) {
    return '대기 중 ($count)';
  }

  @override
  String get detailDescriptionHint => '겪은 문제를 자세히 설명해 주세요';

  @override
  String get linglongCommunity => 'Linyaps 커뮤니티';

  @override
  String appDeveloperAttribution(String developerGroup) {
    return '이 앱은 deepin 커뮤니티 개발자 그룹 $developerGroup에서 개발합니다';
  }

  @override
  String get unknown => '알 수 없음';

  @override
  String get copyPid => 'PID 복사';

  @override
  String get copyContainerId => '컨테이너 ID 복사';

  @override
  String get refreshProcessList => '프로세스 목록 새로 고침';

  @override
  String get stopProcess => '프로세스 중지';

  @override
  String get checkUpdateNetworkError => '업데이트 확인에 실패했습니다. 네트워크 연결을 확인하세요';

  @override
  String get pruneServiceTitle => '폐기된 기반 서비스 정리';

  @override
  String get pruneServiceMessage =>
      'll-cli prune 명령을 실행하여 어떤 앱에도 더 이상 의존되지 않는 기반 런타임 서비스를 모두 제거합니다.\n\n정리 후 디스크 공간을 절약할 수 있지만, 다른 작업이 진행 중이면 다시 다운로드해야 할 수 있습니다.';

  @override
  String get pruneServiceSuccess => '폐기된 기반 서비스가 정리되었습니다';

  @override
  String get pruneServiceFailed => '정리에 실패했습니다. 잠시 후 다시 시도하세요';

  @override
  String get clearCacheHint =>
      '캐시를 지우면 저장 공간을 확보할 수 있지만 앱이 데이터를 다시 불러와야 할 수 있습니다.';

  @override
  String get pruneBaseServiceMessage =>
      'll-cli prune 명령을 실행하여 어떤 앱에도 더 이상 의존되지 않는 기반 런타임 서비스를 모두 제거합니다.\n\n정리 후 디스크 공간을 절약할 수 있지만, 다른 작업이 진행 중이면 다시 다운로드해야 할 수 있습니다.';

  @override
  String get clean => '정리';

  @override
  String get baseServiceCleaned => '폐기된 기반 서비스가 정리되었습니다';

  @override
  String get cleanFailed => '정리에 실패했습니다. 잠시 후 다시 시도하세요';

  @override
  String appCountValue(int count) {
    return '$count개';
  }

  @override
  String get llCliVersionLabel => 'll-cli 버전';

  @override
  String get rankingTabDownload => '다운로드 순위';

  @override
  String get rankingTabRising => '신인 순위';

  @override
  String get rankingTabUpdate => '업데이트 순위';

  @override
  String get rankingTabHot => '인기 순위';

  @override
  String get sidebarAllApps => '전체';

  @override
  String get sidebarRanking => '순위';

  @override
  String get installErrorGeneric => '설치 실패';

  @override
  String get installErrorTimeout => '설치 실패: 진행률 시간 초과';

  @override
  String get installCancelled => '설치가 취소되었습니다';

  @override
  String get installErrorUnknown => '설치 실패: 알 수 없는 오류';

  @override
  String get installErrorAuthorizationCancelled =>
      '설치에는 관리자 인증이 필요합니다. 인증이 취소되었습니다.';

  @override
  String get installErrorHelperUnavailable =>
      '인증 구성 요소를 사용할 수 없어 설치를 완료할 수 없습니다.';

  @override
  String get installErrorAuthorizationDenied =>
      '설치에 관리자 인증이 필요하지만 이번 요청은 거부되었습니다';

  @override
  String get passwordFreeInstallTitle => '설치 시 비밀번호 확인 생략';

  @override
  String get passwordFreeInstallSubtitle =>
      '앱 설치 및 업데이트 시 비밀번호 입력을 생략합니다. 제거 등 다른 작업은 시스템 인증 설정을 따릅니다.';

  @override
  String get passwordFreeInstallConfirmTitle => '비밀번호 확인을 생략할까요?';

  @override
  String get passwordFreeInstallRiskDescription =>
      '활성화하면 이 컴퓨터의 활성 로그인 사용자가 비밀번호 없이 Linglong 앱을 설치·업데이트할 수 있으며, 터미널과 다른 프로그램에도 적용됩니다. 출처를 알 수 없는 프로그램이 사용자 모르게 앱을 설치하거나 교체할 수 있습니다. 업데이트로 이전 버전과 관련 콘텐츠가 정리될 수도 있습니다. 개별 제거, 수동 정리, 시스템 설정 변경은 기존 시스템 인증 설정을 그대로 따릅니다. 이 설정은 컴퓨터 전체에 적용되며 스토어를 제거해도 유지됩니다. 더 이상 필요하지 않다면 먼저 여기에서 끄십시오.';

  @override
  String get passwordFreeInstallConfirmAction => '위험을 이해했습니다. 활성화';

  @override
  String get passwordFreeInstallCancelAction => '현재 설정 유지';

  @override
  String get passwordFreeInstallEnabled => '비밀번호 없는 설치를 활성화했습니다';

  @override
  String get passwordFreeInstallDisabled => '이 기능의 비밀번호 없는 설정을 비활성화했습니다';

  @override
  String get passwordFreeInstallAuthCancelled => '인증이 완료되지 않아 설정이 변경되지 않았습니다';

  @override
  String get passwordFreeInstallNeedsSync =>
      '마지막으로 저장된 상태를 표시합니다. 변경 시 시스템 설정을 동기화합니다.';

  @override
  String get passwordFreeInstallRuleConflict =>
      '시스템 규칙 파일이 이 기능의 템플릿과 충돌하여 변경하지 않았습니다';

  @override
  String get passwordFreeInstallUnsupported => '현재 환경은 시스템 인증 규칙 변경을 지원하지 않습니다';

  @override
  String get passwordFreeInstallCacheSaveFailed =>
      '시스템 설정은 적용되었지만 로컬 상태가 저장되지 않았습니다';

  @override
  String get passwordFreeInstallFailed => '작업에 실패했습니다';

  @override
  String get installErrorAppNotFoundRemote => '설치 실패: 원격 저장소에서 앱을 찾을 수 없습니다';

  @override
  String get installErrorAppNotFoundLocal => '설치 실패: 로컬에서 앱을 찾을 수 없습니다';

  @override
  String get installFailed => '설치 실패';

  @override
  String get installErrorAppNotInRemote => '설치 실패: 원격에 해당 앱이 없습니다';

  @override
  String get installErrorSameVersion => '설치 실패: 같은 버전이 이미 설치되어 있습니다';

  @override
  String get installErrorDowngrade => '설치 실패: 다운그레이드가 필요합니다';

  @override
  String get installErrorModuleVersionNotAllowed =>
      '설치 실패: 모듈 설치 시 버전을 지정할 수 없습니다';

  @override
  String get installErrorModuleRequiresApp => '설치 실패: 모듈 설치에는 먼저 앱 설치가 필요합니다';

  @override
  String get installErrorModuleExists => '설치 실패: 모듈이 이미 존재합니다';

  @override
  String get installErrorArchMismatch => '설치 실패: 아키텍처가 일치하지 않습니다';

  @override
  String get installErrorModuleNotInRemote => '설치 실패: 원격에 해당 모듈이 없습니다';

  @override
  String get installErrorMissingErofs => '설치 실패: erofs 해제 명령이 없습니다';

  @override
  String get installErrorUnsupportedFormat => '설치 실패: 지원하지 않는 파일 형식입니다';

  @override
  String get installErrorNetwork => '설치 실패: 네트워크 오류';

  @override
  String get installErrorInvalidRef => '설치 실패: 잘못된 참조입니다';

  @override
  String get installErrorUnknownArch => '설치 실패: 알 수 없는 아키텍처입니다';

  @override
  String installErrorCode(int code) {
    return '설치 실패: 오류 코드 $code';
  }

  @override
  String get installStatusStarting => '설치 시작';

  @override
  String get installStatusInstallingApp => '앱 설치 중';

  @override
  String get installStatusInstallingRuntime => '런타임 설치 중';

  @override
  String get installStatusInstallingBase => '베이스 패키지 설치 중';

  @override
  String get installStatusDownloadingMeta => '메타데이터 다운로드 중';

  @override
  String get installStatusDownloadingFiles => '파일 다운로드 중';

  @override
  String get installStatusPostProcessing => '설치 후 처리';

  @override
  String get installStatusCompleted => '설치 완료';

  @override
  String get installStatusProcessing => '처리 중';

  @override
  String waitingForOperation(String operation) {
    return '$operation 대기 중...';
  }

  @override
  String get operationInstall => '설치';

  @override
  String get operationUpdate => '업데이트';

  @override
  String operationPreparing(String operation, String appId) {
    return '$operation 준비 중 $appId...';
  }

  @override
  String operationCancelled(String operation) {
    return '$operation 취소됨';
  }

  @override
  String operationCompleted(String operation) {
    return '$operation 완료';
  }

  @override
  String operationUnknown(String operation) {
    return '$operation 상태 알 수 없음';
  }

  @override
  String operationConfirmFailed(String operation) {
    return '$operation 결과를 확인할 수 없습니다';
  }

  @override
  String operationTimeout(String operation) {
    return '$operation 시간 초과';
  }

  @override
  String operationFailed(String operation) {
    return '$operation 실패';
  }

  @override
  String get taskCrashInterrupted => '앱 크래시로 작업이 중단되었습니다';

  @override
  String get taskCrashRetryHint => '실행 중 앱이 크래시했습니다. 다시 시도하세요';

  @override
  String uninstallFailedWithError(String error) {
    return '제거 실패: $error';
  }

  @override
  String uninstallException(String error) {
    return '제거 이상: $error';
  }

  @override
  String stopFailedWithError(String error) {
    return '종료 실패: $error';
  }

  @override
  String stopException(String error) {
    return '종료 이상: $error';
  }

  @override
  String shortcutCreatedWithPath(String path) {
    return '바로 가기 생성됨: $path';
  }

  @override
  String shortcutCreateFailedWithError(String error) {
    return '생성 실패: $error';
  }

  @override
  String pruneFailedWithError(String error) {
    return '정리 실패: $error';
  }

  @override
  String pruneException(String error) {
    return '정리 이상: $error';
  }

  @override
  String get getVersionFailed => '버전 가져오기 실패';

  @override
  String get llCliNotInstalled => 'll-cli 가 설치되어 있지 않습니다';

  @override
  String get uosEnvInstallHint =>
      'UOS 시스템에 Linyaps 환경을 설치하기 전에 먼저 시스템의 개발자 모드를 켜고, 현재 계정이 root 권한을 얻을 수 있는지 확인하세요(설정-일반-개발자 옵션-개발자 모드로 이동. 업무용 시스템은 IT 부서에 문의하여 신중히 진행하는 것을 권장).';

  @override
  String get uosAppInstallFailureHint =>
      'UOS 시스템이라면 시스템의 개발자 모드가 켜져 있는지 확인하세요(설정-일반-개발자 옵션-개발자 모드로 이동. 업무용 시스템은 IT 부서에 문의하여 신중히 진행하는 것을 권장).';

  @override
  String get appInfoUnavailable => '앱 정보를 가져올 수 없습니다';

  @override
  String shortcutCreateException(String error) {
    return '바로 가기 생성 실패: $error';
  }

  @override
  String get waitingForInstall => '설치 대기 중';

  @override
  String get cancelInstall => '설치 취소';

  @override
  String get uninstallBlockedTitle => '지금은 제거할 수 없습니다';

  @override
  String uninstallBlockedMessage(String activeTaskName) {
    return '현재 \"$activeTaskName\" 의 설치/업데이트가 진행 중입니다. Linyaps 는 설치와 제거의 동시 실행을 지원하지 않습니다. 현재 작업이 완료되기를 기다리거나 먼저 현재 작업을 취소한 후 제거하세요.';
  }

  @override
  String get iKnow => '확인';

  @override
  String get viewDownloadManager => '다운로드 관리 보기';

  @override
  String a11ySearchByTag(Object tag) {
    return '태그로 검색: $tag';
  }

  @override
  String a11yRemoveSearchTag(Object tag) {
    return '검색 태그 제거: $tag';
  }

  @override
  String a11yInstallApp(Object appName) {
    return '$appName 설치';
  }

  @override
  String a11yUpdateApp(Object appName) {
    return '$appName 업데이트';
  }

  @override
  String a11yOpenApp(Object appName) {
    return '$appName 열기';
  }

  @override
  String a11yUninstallApp(Object appName) {
    return '$appName 제거';
  }

  @override
  String get a11ySearchBox => '앱 검색';

  @override
  String get a11ySearchInputHint => '키워드를 입력해 검색';

  @override
  String get a11yCommentInputHint => '댓글 내용 입력';

  @override
  String get a11ySidebarNav => '사이드바 내비게이션';

  @override
  String a11yAppCard(Object appName, Object version, Object status) {
    return '$appName, 버전 $version, $status';
  }

  @override
  String a11yRankingItem(Object rank, Object appName) {
    return '$rank위, $appName';
  }

  @override
  String a11yProcessItem(Object name, Object pid) {
    return '프로세스 $name, PID $pid';
  }

  @override
  String a11yDownloadItem(Object appName, Object percent) {
    return '$appName 다운로드, 진행률 $percent%';
  }

  @override
  String get a11yRecommendPage => '추천';

  @override
  String get a11yAllAppsPage => '전체 앱';

  @override
  String get a11yRankingPage => '순위';

  @override
  String get a11yMyAppsPage => '내 앱';

  @override
  String get a11ySettingsPage => '설정';

  @override
  String get a11yAppDetailPage => '앱 상세';

  @override
  String get a11yScreenshotArea => '스크린샷 영역';

  @override
  String get a11yCommentSection => '댓글 영역';

  @override
  String get a11yCarouselArea => '캐러셀 영역';

  @override
  String get a11yAppListArea => '앱 목록';

  @override
  String get a11ySidebarArea => '사이드바';

  @override
  String get a11ySidebarResizeHandle => '사이드바 너비 조정';

  @override
  String get a11ySidebarResizeHint =>
      '드래그하거나 좌우 방향키로 너비를 조정하고, 두 번 클릭하면 기본 너비로 돌아갑니다';

  @override
  String get a11yMinimize => '최소화';

  @override
  String get a11yMaximize => '최대화';

  @override
  String get a11yRestore => '복원';

  @override
  String get a11yClose => '닫기';

  @override
  String get a11yPrevious => '이전';

  @override
  String get a11yNext => '다음';

  @override
  String get a11yTabSelected => '선택됨';

  @override
  String get a11yTabNotSelected => '선택 안 됨';

  @override
  String get a11yStatusInstalled => '설치됨';

  @override
  String get a11yStatusUpdatable => '업데이트 가능';

  @override
  String get a11yStatusNotInstalled => '설치 안 됨';

  @override
  String get noAppsInCategory => '이 카테고리에는 앱이 없습니다';

  @override
  String get noRanking => '순위가 없습니다';

  @override
  String get noRecommend => '추천이 없습니다';

  @override
  String get installTimeout => '설치 시간 초과: 오랫동안 진행률 갱신이 없었습니다';

  @override
  String get downloadManagerSlowInstallHint =>
      '진행률이 느려 보이면 소프트웨어에 필요한 의존성을 설치하고 있을 수 있습니다. 조금만 더 기다려 주세요……';

  @override
  String get dependencyProcessingSteps => '의존성 처리 기록';

  @override
  String get dependencyCurrentlyProcessing => '처리 중';

  @override
  String get dependencyPreviouslyProcessed => '이전에 처리됨';

  @override
  String get loadingInstalledApps => '설치된 앱을 불러오는 중...';

  @override
  String get appDescriptionPlaceholder => '앱 설명';

  @override
  String get rankingTabNewUpload => '최신 등록 순위';

  @override
  String get rankingTabDownloadCount => '다운로드 수 순위';

  @override
  String uploadedXHoursAgo(int count) {
    return '$count시간 전 등록';
  }

  @override
  String uploadedXDaysAgo(int count) {
    return '$count일 전 등록';
  }

  @override
  String uploadedOnDate(String date) {
    return '$date 등록';
  }

  @override
  String downloadedXTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '다운로드 $countString회';
  }

  @override
  String get repoManagementHintTitle => '저장소 관리 기능만 제공';

  @override
  String get repoManagementHintMessage =>
      '이 스토어는 공식 stable 저장소의 앱 데이터만 가져올 수 있습니다. stable 저장소는 삭제하지 마세요. 삭제하면 앱을 설치할 수 없게 됩니다.';

  @override
  String get envManagementTitle => 'Linyaps 환경 관리';

  @override
  String get envManagementDescription => '환경 분석, 저장소 관리, 기반 환경 복구 및 저장 위치 이동';

  @override
  String get envManagementAnalysisTab => '환경 분석';

  @override
  String get envManagementRepositoryTab => '저장소 관리';

  @override
  String get envManagementStorageTab => '저장 위치';

  @override
  String get envManagementAnalyzing => 'Linyaps 환경을 분석하는 중...';

  @override
  String get envManagementApplying => '작업을 실행하는 중...';

  @override
  String get envManagementNotAnalyzed => '환경 분석이 아직 완료되지 않았습니다';

  @override
  String get envManagementHealthyTitle => '처리가 필요한 문제를 찾지 못했습니다';

  @override
  String get envManagementHealthyMessage =>
      'Linyaps 기반 환경, 저장소, 로컬 데이터 모두 현재 정상 상태입니다.';

  @override
  String get envManagementBaseEnvironment => '기반 환경';

  @override
  String get envManagementRepositoryMetric => '저장소';

  @override
  String get envManagementLocalData => '로컬 데이터';

  @override
  String get envManagementStorageLocation => '저장 위치';

  @override
  String get envManagementNotDetected => '감지되지 않음';

  @override
  String get envManagementUnknown => '알 수 없음';

  @override
  String envManagementUsagePercent(int percent) {
    return '사용률 $percent%';
  }

  @override
  String get envManagementEnvironmentHealthyUpgrade => '환경 정상(업그레이드 권장)';

  @override
  String get envManagementEnvironmentHealthy => '환경 정상';

  @override
  String get envManagementRepositoryReadFailed => '저장소 설정 읽기 실패';

  @override
  String get envManagementEnvironmentAbnormal => '환경 이상';

  @override
  String get envRepoStatusNormal => '정상';

  @override
  String get envRepoStatusNotConfigured => '미설정';

  @override
  String get envRepoStatusMisconfigured => '설정 이상';

  @override
  String get envRepoStatusUnavailable => '사용 불가';

  @override
  String get envRepoStatusUnknown => '알 수 없음';

  @override
  String get envLocalDataDetectionFailed => '감지 실패';

  @override
  String get envLocalDataUnavailable => '사용 불가';

  @override
  String get envLocalDataNormal => '정상';

  @override
  String get envIssueLlCliUnavailableTitle => 'll-cli 사용 불가';

  @override
  String get envIssueLlCliUnavailableDescription =>
      '사용 가능한 Linyaps 명령줄 환경이 감지되지 않았습니다.';

  @override
  String get envIssueRepositoryNotConfiguredTitle => 'Linyaps 저장소 미설정';

  @override
  String get envIssueRepositoryNotConfiguredDescription =>
      '현재 사용 가능한 Linyaps 저장소 설정이 없습니다. 먼저 저장소를 추가하거나 복구해야 합니다.';

  @override
  String get envIssueDataPermissionTitle => 'Linyaps 데이터 디렉터리 권한 이상';

  @override
  String envIssueDataPermissionDescription(String serviceUser) {
    return 'll-package-manager 는 $serviceUser 사용자로 실행되지만, Linyaps 데이터 디렉터리 또는 핵심 상태 파일의 소유자가 비정상이어서 저장소 마이그레이션, 다운로드 객체 또는 layer 생성이 실패할 수 있습니다.';
  }

  @override
  String get envIssueLocalDataDetectionTitle => 'Linyaps 로컬 데이터 감지 실패';

  @override
  String get envIssueLocalDataDetectionDescription =>
      'linyaps 로컬 데이터 읽기 검사를 실행할 수 없습니다. ll-cli 와 package-manager 서비스 상태를 확인하세요.';

  @override
  String get envIssueLocalDataUnavailableTitle => 'Linyaps 로컬 데이터 사용 불가';

  @override
  String get envIssueLocalDataUnavailableDescription =>
      'linyaps 실행 경로에 따라 설치된 앱 데이터를 읽을 수 없습니다. 앱 목록, 설치 또는 실행에 영향을 줄 수 있습니다. 먼저 Linyaps 데이터 디렉터리 권한과 기반 환경 상태를 확인한 후 필요에 따라 복구를 진행하세요.';

  @override
  String get envIssueStorageSpaceTitle => 'Linyaps 저장 위치 공간 부족';

  @override
  String envIssueStorageSpaceDescription(String path, int percent) {
    return '현재 $path 가 있는 파일 시스템 사용률이 약 $percent% 입니다. 정리하거나 저장 위치를 이동하는 것이 좋습니다.';
  }

  @override
  String get envIssueRunningAppsTitle => '실행 중인 Linyaps 앱이 있습니다';

  @override
  String envIssueRunningAppsDescription(int count) {
    return '현재 $count개의 Linyaps 앱이 실행 중입니다. 저장 위치를 이동하기 전에 반드시 종료하세요.';
  }

  @override
  String get envRepairAction => '복구';

  @override
  String get envHandleAction => '처리';

  @override
  String get envRepairLocalDataTitle => 'Linyaps 로컬 데이터 복구';

  @override
  String get envRepairLocalDataMessage =>
      '관리자 권한으로 Linyaps 로컬 데이터 복구를 시도합니다. 다시 가져와야 하는 앱이나 기반 환경 데이터가 감지되면 다운로드가 발생하고 시간이 오래 걸릴 수 있습니다. 계속하시겠습니까?';

  @override
  String get envRepairLocalDataConfirm => '복구 실행';

  @override
  String get envRepairPermissionTitle => 'Linyaps 데이터 디렉터리 권한 복구';

  @override
  String envRepairPermissionMessage(String rootPath, String serviceUser) {
    return '관리자 권한으로 $rootPath 의 핵심 디렉터리와 상태 파일 소유자를 $serviceUser 로 되돌리고, Linyaps package-manager 를 재시작합니다. 계속하시겠습니까?';
  }

  @override
  String get envRepairPermissionConfirm => '권한 복구';

  @override
  String get envMoveStorageTitle => 'Linyaps 저장 위치 이동';

  @override
  String envMoveStorageMessage(String rootPath, String targetPath) {
    return '$rootPath 을(를) $targetPath 로 복사하고 systemd bind mount 를 생성합니다. 대상 파티션의 여유 공간이 충분한지 확인하세요.';
  }

  @override
  String get envMoveStorageConfirm => '이동 시작';

  @override
  String get envAddRepositoryTitle => 'Linyaps 저장소 추가';

  @override
  String get envRepositoryName => '저장소 이름';

  @override
  String get envRepositoryAddress => '저장소 주소';

  @override
  String get envRepositoryAliasOptional => '별칭(선택)';

  @override
  String get envAddAction => '추가';

  @override
  String get envSaveAction => '저장';

  @override
  String get envDeleteAction => '삭제';

  @override
  String envUpdateRepositoryTitle(String name) {
    return '저장소 주소 변경: $name';
  }

  @override
  String envSetPriorityTitle(String name) {
    return '우선순위 설정: $name';
  }

  @override
  String get envRepositoryPriority => '우선순위';

  @override
  String get envPriorityMustBeNumber => '우선순위는 숫자여야 합니다';

  @override
  String get envRemoveRepositoryTitle => '저장소 삭제';

  @override
  String envRemoveRepositoryMessage(String name) {
    return '저장소 $name 을(를) 삭제하시겠습니까?';
  }

  @override
  String get envRepositoryAdded => '저장소가 추가되었습니다';

  @override
  String envRepositoryAddFailed(String error) {
    return '저장소 추가 실패: $error';
  }

  @override
  String get envRepositoryUpdated => '저장소가 업데이트되었습니다';

  @override
  String envRepositoryUpdateFailed(String error) {
    return '저장소 업데이트 실패: $error';
  }

  @override
  String get envPriorityUpdated => '우선순위가 업데이트되었습니다';

  @override
  String envPriorityUpdateFailed(String error) {
    return '우선순위 설정 실패: $error';
  }

  @override
  String get envRepositoryRemoved => '저장소가 삭제되었습니다';

  @override
  String envRepositoryRemoveFailed(String error) {
    return '저장소 삭제 실패: $error';
  }

  @override
  String get envDefaultRepositoryUpdated => '기본 저장소가 업데이트되었습니다';

  @override
  String envDefaultRepositoryUpdateFailed(String error) {
    return '기본 저장소 설정 실패: $error';
  }

  @override
  String get envMirrorEnabled => '미러가 활성화되었습니다';

  @override
  String get envMirrorDisabled => '미러가 비활성화되었습니다';

  @override
  String envMirrorUpdateFailed(String error) {
    return '미러 상태 변경 실패: $error';
  }

  @override
  String get envOpenLogDirectoryFailed => '로그 디렉터리 열기 실패';

  @override
  String get envRepositoryNotLoaded => '저장소 설정이 아직 불러와지지 않았습니다';

  @override
  String envRepositoryDefaultValue(String name) {
    return '기본 저장소: $name';
  }

  @override
  String get envNotSet => '미설정';

  @override
  String get envAddRepository => '저장소 추가';

  @override
  String get envNoRepositories => '저장소 설정이 없습니다';

  @override
  String get envDefaultBadge => '기본';

  @override
  String envRepositoryDetails(String name, String priority) {
    return 'name=$name  priority=$priority';
  }

  @override
  String get envRepositoryActions => '저장소 작업';

  @override
  String get envEditAddress => '주소 변경';

  @override
  String get envSetDefault => '기본으로 설정';

  @override
  String get envSetPriority => '우선순위 설정';

  @override
  String get envEnableMirror => '미러 활성화';

  @override
  String get envDisableMirror => '미러 비활성화';

  @override
  String get envCurrentStorageLocation => '현재 저장 위치';

  @override
  String get envStorageNotAnalyzed => '저장 위치 분석이 아직 완료되지 않았습니다';

  @override
  String envStorageSummary(String path, int percent) {
    return '$path  사용률 $percent%';
  }

  @override
  String get envNewStorageLocation => '새 저장 위치';

  @override
  String get envStorageMoveMethod => '이동 방식';

  @override
  String envStorageMoveMethodDescription(String rootPath) {
    return 'Linyaps 는 현재 설치 디렉터리 직접 변경을 지원하지 않습니다. 여기서는 데이터를 복사한 후 systemd bind mount 를 생성하여 새 디렉터리를 $rootPath 에 마운트합니다.';
  }

  @override
  String get envMoveStorageAction => '저장 위치 이동';

  @override
  String get envCloseAppsBeforeMoveTitle => '이동 전에 앱을 종료해야 합니다';

  @override
  String envCloseAppsBeforeMoveMessage(int count) {
    return '현재 $count개의 Linyaps 앱이 실행 중입니다.';
  }

  @override
  String get envResultDataPermissionCompleted => 'Linyaps 데이터 디렉터리 권한이 복구되었습니다';

  @override
  String get envResultDataPermissionFailed => 'Linyaps 데이터 디렉터리 권한 복구 실패';

  @override
  String get envResultLocalDataUnsupported =>
      '현재 시스템 구성 요소는 문제 객체 자동 정리를 지원하지 않아 Linyaps 로컬 데이터를 자동 복구할 수 없습니다. 시스템 관련 구성 요소를 업그레이드하거나 배포판 도구로 처리하세요.';

  @override
  String get envResultLocalDataCompleted => 'Linyaps 로컬 데이터 복구가 실행되었습니다';

  @override
  String get envResultLocalDataCompletedLegacy =>
      'Linyaps 로컬 데이터 복구가 실행되었습니다(구버전 시스템 파라미터 호환)';

  @override
  String get envResultLocalDataFailed => 'Linyaps 로컬 데이터 복구 실패';

  @override
  String get envResultLocalDataChecksumMismatch =>
      'Linyaps 로컬 데이터 재검증에서 객체 checksum 불일치가 발견되었고 자동 정리 후에도 복구가 완료되지 않았습니다. 다시 가져온 후에도 재현되면 보통 상위 저장소 데이터 또는 linyaps 로컬 스토리지 호환성 수정이 필요합니다.';

  @override
  String get envPartialCommitsUnknown => '일부 partial commits';

  @override
  String envPartialCommitsCount(int count) {
    return 'partial commits $count개';
  }

  @override
  String envResultLocalDataRepullCompleted(String partialCommits) {
    return 'Linyaps 로컬 데이터의 문제 객체를 정리하고 $partialCommits 을(를) 다시 가져와 재검증을 통과했습니다.';
  }

  @override
  String envResultLocalDataRepullCompletedLegacy(String partialCommits) {
    return 'Linyaps 로컬 데이터의 문제 객체를 정리하고 $partialCommits 을(를) 다시 가져와 재검증을 통과했습니다(구버전 시스템 파라미터 호환).';
  }

  @override
  String envResultLocalDataRepullFailed(String partialCommits) {
    return 'Linyaps 로컬 데이터에서 자동 처리 가능한 문제 객체를 정리하고 $partialCommits 재가져오기를 시도했지만, 재가져온 후에도 재검증을 통과하지 못했습니다. 로그에서 각 ref 의 가져오기 또는 재검증 실패 원인을 확인하세요.';
  }

  @override
  String envResultLocalDataRepullFailedLegacy(String partialCommits) {
    return 'Linyaps 로컬 데이터에서 자동 처리 가능한 문제 객체를 정리하고 $partialCommits 재가져오기를 시도했지만, 재가져온 후에도 재검증을 통과하지 못했습니다. 로그에서 각 ref 의 가져오기 또는 재검증 실패 원인을 확인하세요.(구버전 시스템 파라미터 호환)';
  }

  @override
  String envResultLocalDataRepullChecksumMismatch(String partialCommits) {
    return 'Linyaps 로컬 데이터에서 자동 처리 가능한 문제 객체를 정리하고 $partialCommits 재가져오기를 시도했지만, 재검증에서 여전히 checksum 불일치가 발견되었습니다. 상위 저장소 데이터와 linyaps 로컬 스토리지 모드의 비호환 가능성이 있습니다.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatchLegacy(String partialCommits) {
    return 'Linyaps 로컬 데이터에서 자동 처리 가능한 문제 객체를 정리하고 $partialCommits 재가져오기를 시도했지만, 재검증에서 여전히 checksum 불일치가 발견되었습니다. 상위 저장소 데이터와 linyaps 로컬 스토리지 모드의 비호환 가능성이 있습니다.(구버전 시스템 파라미터 호환)';
  }

  @override
  String envResultStorageBlockedRunningApps(int count) {
    return '아직 $count개의 Linyaps 앱이 실행 중입니다. 종료한 후 저장 위치를 이동하세요.';
  }

  @override
  String get envResultStorageBlockedActiveTask =>
      '다운로드 관리에 아직 설치 또는 업데이트 작업이 있습니다. 완료를 기다리거나 작업을 취소한 후 Linyaps 저장 위치를 이동하세요.';

  @override
  String envResultStorageBlockedNamedTask(String name) {
    return '현재 \"$name\" 처리 중입니다. 완료를 기다리거나 작업을 취소한 후 Linyaps 저장 위치를 이동하세요.';
  }

  @override
  String envResultStorageAlreadyBindMounted(String path) {
    return '$path 은(는) 이미 bind mount 되어 있습니다. 기존 마운트 설정을 먼저 확인한 후 마이그레이션하세요.';
  }

  @override
  String envResultStorageFilesystemUnavailable(String path) {
    return '대상 경로가 있는 파일 시스템 공간을 읽을 수 없습니다: $path';
  }

  @override
  String get envResultStorageSpaceUnknown =>
      '현재 디렉터리 또는 대상 경로의 디스크 공간을 확인할 수 없습니다. 확인 후 다시 시도하세요.';

  @override
  String envResultStorageInsufficientSpace(
    String requiredSpace,
    String availableSpace,
  ) {
    return '대상 경로의 사용 가능 공간이 부족합니다. 최소 $requiredSpace 이 필요하며, 현재 사용 가능한 공간은 $availableSpace 입니다.';
  }

  @override
  String get envResultStorageTargetNotAbsolute => '대상 경로는 절대 경로여야 합니다.';

  @override
  String get envResultStorageTargetContainsLineBreak =>
      '대상 경로에 줄바꿈 문자를 포함할 수 없습니다.';

  @override
  String get envResultStorageTargetUnsafeSystemPath =>
      '대상 경로는 시스템 루트 디렉터리나 현재 Linyaps 디렉터리일 수 없습니다.';

  @override
  String get envResultStorageTargetInsideCurrentRoot =>
      '대상 경로는 현재 Linyaps 디렉터리 내부에 있을 수 없습니다.';

  @override
  String get envResultStorageMoveCompleted => 'Linyaps 저장 위치가 이동되었습니다';

  @override
  String get envResultStorageMoveFailed => 'Linyaps 저장 위치 이동 실패';

  @override
  String envResultUnexpectedFailure(String error) {
    return '작업 실패: $error';
  }

  @override
  String get errorSolutionHelpTooltip => '해결 방법 보기';

  @override
  String get a11yErrorSolutionHelp => '이 설치 오류의 해결 방법 조회';

  @override
  String get errorSolutionNoSolution => '해결 방법이 아직 없습니다';

  @override
  String get errorSolutionQueryFailed => '조회 실패. 다시 시도하세요';

  @override
  String get errorSolutionRetry => '다시 조회';

  @override
  String get errorSolutionCommunityPost => '커뮤니티에 글쓰기';

  @override
  String get errorSolutionRepair => '원클릭 복구';

  @override
  String get errorSolutionClose => '해결 방법 닫기';

  @override
  String get errorSolutionRemoteImage => '해결 방법 원격 이미지';

  @override
  String get errorSolutionImageBlocked => '비네트워크 이미지를 차단했습니다';

  @override
  String get errorSolutionImageLoadFailed => '원격 이미지 불러오기 실패';

  @override
  String get scriptReviewTitle => '스크립트 내용 미리 보기';

  @override
  String get scriptReviewSemanticLabel => '곧 실행될 복구 스크립트 전문';

  @override
  String get executeRepairScript => '확인 및 실행';

  @override
  String get repairExecutionTitle => '원클릭 복구';

  @override
  String get repairExecuting => '복구 스크립트 실행 중…';

  @override
  String get repairOutputTitle => '실시간 출력';

  @override
  String get repairOutputEmpty => '스크립트 출력 대기 중…';

  @override
  String repairOutputTruncated(int count) {
    return '화면에서 앞의 $count줄은 생략했습니다. 전체 내용은 로그를 확인하세요.';
  }

  @override
  String get repairCompleteRetry => '복구가 완료되었습니다. 설치를 다시 시도하세요.';

  @override
  String repairFailedWithExitCode(int exitCode) {
    return '복구 스크립트 실행 실패(종료 코드 $exitCode).';
  }

  @override
  String get repairTimedOut =>
      '복구 스크립트 실행이 30분을 초과하여 대기를 중지했습니다. 로그에서 시스템 상태를 확인하세요.';

  @override
  String repairExecutionError(String message) {
    return '복구 스크립트를 실행할 수 없습니다: $message';
  }

  @override
  String get repairInvalidSignature => '복구 스크립트 서명이 유효하지 않아 실행을 차단했습니다.';

  @override
  String get openRepairLog => '로그 디렉터리 열기';

  @override
  String get copyRepairOutput => '현재 출력 복사';

  @override
  String repairElapsedTime(String elapsed) {
    return '실행 시간 $elapsed';
  }

  @override
  String get envBrowseNotice =>
      '스토어 둘러보기, 앱 검색 및 상세 정보 확인은 계속 이용할 수 있습니다. 로컬 앱을 설치, 실행, 관리하거나 업데이트하려면 정상적인 Linglong 환경이 필요합니다.';

  @override
  String get continueBrowsing => '계속 둘러보기';

  @override
  String get envRequiredTitle => 'Linglong 환경 필요';

  @override
  String get envRequiredDescription =>
      '이 기능에는 로컬 Linglong 환경이 필요합니다. 환경을 설치하거나 복구하면 설치된 앱과 앱 업데이트를 관리할 수 있습니다. 스토어 둘러보기, 앱 검색 및 상세 정보 확인은 계속 이용할 수 있습니다.';

  @override
  String get configureLinglongEnvironment => '환경 설치 또는 복구';

  @override
  String get envInstallationInProgressNotice =>
      '설치 중입니다. 완료될 때까지 기다려 주세요. 설치 중에는 이 알림을 닫을 수 없습니다.';

  @override
  String get a11yContinueBrowsing => '환경 알림을 닫고 스토어 계속 둘러보기';

  @override
  String get a11yConfigureLinglongEnvironment => 'Linglong 환경 설치 또는 복구';

  @override
  String get a11yManualLinglongEnvironmentInstallation =>
      'Linglong 수동 설치 안내 열기';

  @override
  String get a11yRecheckLinglongEnvironment => 'Linglong 환경 다시 확인';

  @override
  String get a11yCopyLinglongEnvironmentDiagnostic => 'Linglong 환경 진단 정보 복사';

  @override
  String get a11yOpenLinglongInstallLogDirectory => 'Linglong 설치 로그 폴더 열기';

  @override
  String get a11yRestartLinglongPackageManagerService =>
      'Linglong 패키지 관리자 서비스 다시 시작';

  @override
  String get analysisStorage => '저장 공간';

  @override
  String get analysisEntryHint => '설치된 버전의 디스크 사용량 및 의존성 확인';

  @override
  String get analysisFootprint => '예상 디스크 사용량';

  @override
  String get analysisApplication => '앱';

  @override
  String get analysisExtension => '확장 기능';

  @override
  String get localFiles => '로컬 데이터';

  @override
  String get localCache => '앱 캐시';

  @override
  String get localPrefs => '환경 설정';

  @override
  String get localState => '저장된 상태';

  @override
  String get localContent => '앱 데이터';

  @override
  String get localHistory => '삭제한 앱의 데이터';

  @override
  String get localEmpty => '안전하게 정리할 전용 데이터가 없습니다';

  @override
  String get localKeep => '기본적으로 로컬 데이터를 유지합니다.';

  @override
  String get localSelect => '휴지통으로 이동할 항목 선택';

  @override
  String get localPrivateWarning =>
      '선택 항목에 로그인 정보, 개인 파일 또는 대화 기록이 포함될 수 있습니다.';

  @override
  String get localTrash => '휴지통으로 이동';

  @override
  String get localUninstall => '삭제 및 정리';

  @override
  String get localForce => '강제 종료 후 삭제 및 정리';

  @override
  String get localMoved => '휴지통으로 이동했습니다. 휴지통을 비우면 공간이 확보됩니다.';

  @override
  String get localPartial => '일부만 휴지통으로 이동하고 나머지는 유지했습니다.';

  @override
  String get localRetained => '데이터를 유지했습니다. 새로 고침 후 다시 시도하세요.';

  @override
  String get localBusy => '사용 중이거나 설치 상태가 바뀌어 데이터를 유지했습니다.';

  @override
  String get localVersions => '다른 버전과 공유하는 데이터를 유지합니다.';

  @override
  String get localUnavailable => '로컬 데이터를 확인할 수 없습니다';

  @override
  String get localClosed => '앱을 먼저 닫으세요. 설치된 앱은 전용 캐시만 정리할 수 있습니다.';

  @override
  String localAsk(String name) {
    return '$name 앱을 삭제할까요?';
  }

  @override
  String get upgradeDepsOnly => '의존성만 업데이트';

  @override
  String get upgradeAllDeps => '모든 앱 의존성 업데이트';

  @override
  String get upgradeAllDepsConfirmTitle => '모든 앱 의존성 업데이트';

  @override
  String get upgradeAllDepsConfirmMessage =>
      '설치된 모든 Linglong 앱의 본체 버전은 유지한 채 Base 및 Runtime 등 공유 의존성을 확인하고 업데이트합니다.\n\n참고: 공유 의존성 업데이트는 같은 런타임을 사용하는 다른 앱에 영향을 줄 수 있습니다. 계속하시겠습니까?';

  @override
  String get upgradeAllDepsTaskName => '설치된 모든 앱의 의존성';

  @override
  String get upgradeDepsActionLabel => '의존성 업데이트';

  @override
  String get favoritesTab => '즐겨찾기';

  @override
  String get favoriteAdd => '즐겨찾기 추가';

  @override
  String get favoriteRemove => '즐겨찾기 해제';

  @override
  String favoriteAddedMessage(String name) {
    return '\"$name\"을(를) 즐겨찾기에 추가했습니다';
  }

  @override
  String favoriteRemovedMessage(String name) {
    return '\"$name\"을(를) 즐겨찾기에서 제거했습니다';
  }

  @override
  String get favoriteSaveFailed => '즐겨찾기 저장에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get favoritesEmptyTitle => '즐겨찾기한 앱이 없습니다';

  @override
  String get favoritesEmptyDescription =>
      '앱 상세 페이지나 앱 카드 우클릭 메뉴에서 자주 쓰는 앱을 추가할 수 있습니다';

  @override
  String get searchFavoriteApps => '즐겨찾기 앱 검색...';
}
