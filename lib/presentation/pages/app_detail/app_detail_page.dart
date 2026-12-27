/// 应用详情页公共入口和 Provider 容器。
///
/// 该文件只管理页面生命周期、全局状态聚合、评论版本选择和区域组合。
/// 纯派生规则、异步动作以及头部、内容、评论和版本区域位于独立文件。
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers/app_detail_provider.dart';
import '../../../application/providers/app_operation_queue_provider.dart';
import '../../../application/providers/favorite_apps_provider.dart';
import '../../../application/providers/installed_apps_provider.dart';
import '../../../application/providers/linglong_cli_capabilities_provider.dart';
import '../../widgets/install_to_download_flyout.dart';
import '../../widgets/linglong_app_analysis_dialog.dart';
import '../../../application/providers/install_queue_provider.dart';
import '../../../application/providers/linglong_env_provider.dart';
import '../../../application/providers/network_speed_provider.dart';
import '../../../application/providers/update_apps_provider.dart';
import '../../../core/config/routes.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../core/utils/app_notification_helpers.dart';
import '../../../domain/models/install_button_state.dart';
import '../../../domain/models/install_task.dart';
import '../../../domain/models/installed_app.dart';
import '../../../domain/models/linux_distribution.dart';
import 'app_detail_comments_panel.dart';
import 'app_detail_content_sections.dart';
import 'app_detail_header_section.dart';
import 'app_detail_page_actions.dart';
import 'app_detail_page_logic.dart';
import 'app_detail_screenshots_section.dart';
import 'app_detail_version_section.dart';

export 'app_detail_content_sections.dart'
    show shouldShowDescriptionExpandButton;

/// 展示指定玲珑应用的完整详情。
class AppDetailPage extends ConsumerStatefulWidget {
  /// 创建应用详情页。
  const AppDetailPage({required this.appId, this.appInfo, super.key});

  /// 应用 ID。
  final String appId;

  /// 列表页可选传入的应用摘要，用于首屏快速展示。
  final InstalledApp? appInfo;

  @override
  ConsumerState<AppDetailPage> createState() => _AppDetailPageState();
}

class _AppDetailPageState extends ConsumerState<AppDetailPage> {
  String? _selectedCommentVersion;

  /// 只在大标题滚出视口时切换导航标题，避免滚动帧触发整页重建。
  final _showAppName = ValueNotifier(false);
  final GlobalKey _installSourceKey = GlobalKey(
    debugLabel: 'app-detail-install-source',
  );
  late final AppDetailPageActions _actions;
  double _lastDevicePixelRatio = 1.0;
  List<String> _loadedScreenshotUrls = const [];

  @override
  void initState() {
    super.initState();
    _actions = AppDetailPageActions(ref);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(appDetailProvider(widget.appId).notifier)
          .loadDetail(widget.appInfo);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _lastDevicePixelRatio = MediaQuery.devicePixelRatioOf(context);
  }

  @override
  void dispose() {
    _showAppName.dispose();
    if (_loadedScreenshotUrls.isNotEmpty) {
      evictDetailScreenshotThumbnails(
        _loadedScreenshotUrls,
        devicePixelRatio: _lastDevicePixelRatio,
      );
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final detailState = ref.watch(appDetailProvider(widget.appId));
    if (detailState.screenshots.isNotEmpty) {
      _loadedScreenshotUrls = detailState.screenshotUrls;
    }

    // 已安装版本按当前应用 select：Set 需要值相等包装，避免 installedApps
    // 每次刷新都因新建集合而触发重建。
    final installedVersions = ref.watch(
      installedAppsProvider.select(
        (state) => _InstalledVersions(
          state.apps
              .where((app) => app.appId == widget.appId)
              .map((app) => app.version)
              .toSet(),
        ),
      ),
    );

    // 队列只取本应用的“头部任务 + 版本行活跃任务”切片。进度 tick 会使
    // 切片内容变化（仅本应用安装时），详情页需要重建以刷新头部进度；
    // 其他应用的高频队列事件则因值相等被 select 抑制。
    final installView = ref.watch(
      installQueueProvider.select(
        (state) => _AppDetailInstallView(
          statusTask: state.getAppInstallStatus(widget.appId),
          activeTasks: state.getActiveTasksForApp(widget.appId),
        ),
      ),
    );

    // 更新列表只订阅“本应用是否在列表内”这一布尔事实，列表加载/顺序变化
    // 不会重建详情页。
    final hasUpdateInList = ref.watch(
      updateAppsProvider.select(
        (state) => state.apps.any((app) => app.appId == widget.appId),
      ),
    );

    final installedVersionsSnapshot = installedVersions.values;
    final hasInstalledInstance = installedVersionsSnapshot.isNotEmpty;
    final installTask = installView.statusTask;
    final hasUpdate = AppDetailPageLogic.hasAvailableUpdate(
      appId: widget.appId,
      hasInstalledInstance: hasInstalledInstance,
      updateAppIds: hasUpdateInList ? {widget.appId} : const <String>{},
      remoteVersion: detailState.appDetail?.version ?? detailState.app?.version,
      highestInstalledVersion: AppDetailPageLogic.highestInstalledVersion(
        installedVersionsSnapshot,
      ),
    );
    final buttonState = AppDetailPageLogic.installButtonState(
      installTask,
      hasInstalledInstance: hasInstalledInstance,
      hasUpdate: hasUpdate,
    );
    final distribution = ref.watch(
      linglongEnvProvider.select(
        (state) => state.result?.distribution ?? LinuxDistribution.unknown,
      ),
    );
    final statusMessage = installTask == null
        ? null
        : ref.watch(
            installMessagesProvider.select(
              (messages) => messages.messageForTask(
                installTask,
                distribution: distribution,
              ),
            ),
          );
    final downloadSpeed = buttonState == InstallButtonState.installing
        ? (installTask?.cliSpeed ?? ref.watch(networkSpeedProvider).formatted)
        : '';
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 48,
        titleSpacing: Navigator.canPop(context) ? 4 : 24,
        scrolledUnderElevation: 0,
        title: ValueListenableBuilder<bool>(
          valueListenable: _showAppName,
          builder: (context, showName, _) => Semantics(
            label: l10n.a11yAppDetailPage,
            child: Text(
              showName
                  ? detailState.app?.name ?? l10n.appDetailTitle
                  : l10n.appDetailTitle,
              style: Theme.of(context).textTheme.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
      body: _buildBody(
        context,
        detailState: detailState,
        installTask: installTask,
        activeTasksForApp: installView.activeTasks,
        installedVersions: installedVersionsSnapshot,
        installTaskStatusMessage: statusMessage,
        buttonState: buttonState,
        downloadSpeed: downloadSpeed,
        hasInstalledInstance: hasInstalledInstance,
      ),
    );
  }

  /// 根据详情加载状态组合页面各区域。
  Widget _buildBody(
    BuildContext context, {
    required AppDetailState detailState,
    required InstallTask? installTask,
    required List<InstallTask> activeTasksForApp,
    required Set<String> installedVersions,
    required String? installTaskStatusMessage,
    required InstallButtonState buttonState,
    required String downloadSpeed,
    required bool hasInstalledInstance,
  }) {
    if (detailState.isLoading && detailState.app == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (detailState.error != null && detailState.app == null) {
      return AppDetailErrorView(
        error: detailState.error!,
        onRetry: () {
          ref
              .read(appDetailProvider(widget.appId).notifier)
              .loadDetail(widget.appInfo);
        },
      );
    }
    if (detailState.app == null) {
      return Center(child: Text(AppLocalizations.of(context)!.appNotFound));
    }

    final app = detailState.app!;
    final commentVersionOptions = AppDetailPageLogic.commentVersionOptions(
      currentVersion: app.version,
      versions: detailState.versions,
    );
    final selectedCommentVersion = AppDetailPageLogic.selectedCommentVersion(
      requestedVersion: _selectedCommentVersion,
      versionOptions: commentVersionOptions,
      fallbackVersion: app.version,
    );

    // 限制超宽窗口的阅读行长，各区域和细分隔线共用内容边距。
    const separator = Divider(height: 1, indent: 16, endIndent: 16);
    final contents = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppDetailHeaderSection(
          app: app,
          installSourceKey: _installSourceKey,
          buttonState: buttonState,
          installTask: installTask,
          downloadSpeed: downloadSpeed,
          showInstalledActions: hasInstalledInstance,
          description: detailState.appDetail?.description,
          category: detailState.appDetail?.categoryName,
          developer: detailState.appDetail?.developerName,
          tags: detailState.appDetail?.tags ?? const [],
          statusMessage: installTaskStatusMessage,
          onTagPressed: context.goToTagSearch,
          onPrimaryPressed: () {
            _actions.handlePrimaryAction(
              context,
              app: app,
              buttonState: buttonState,
              installSourceKey: _installSourceKey,
            );
          },
          onCancel: () => _actions.cancelInstall(app),
          onCreateShortcut: () => _actions.createShortcut(context, app),
          onUninstall: () {
            _actions.showHeaderUninstallDialog(context, app);
          },
          onShare: () => _actions.shareApp(context, app),
          onUpgradeDependencies:
              hasInstalledInstance &&
                  ref.watch(
                    linglongCliCapabilitiesProvider.select(
                      (caps) => caps.supportsUpgradeDepsOnly,
                    ),
                  )
              ? () {
                  final taskId = ref
                      .read(appOperationQueueControllerProvider)
                      .enqueueUpgradeAppDependencies(app);
                  if (taskId.isNotEmpty) {
                    InstallToDownloadFlyoutLayer.maybeOf(
                      context,
                    )?.pulseDownloadCenter();
                  }
                }
              : null,
          isUpgradeDependenciesEnabled:
              installTask == null || installTask.isCompleted,
          isFavorite: ref.watch(isFavoriteAppProvider(app.appId)),
          onToggleFavorite: () async {
            final result = await ref
                .read(favoriteAppsProvider.notifier)
                .toggleFavorite(
                  app.copyWith(
                    description:
                        detailState.appDetail?.description ?? app.description,
                  ),
                );
            if (!context.mounted) return;
            final l10n = AppLocalizations.of(context)!;
            switch (result) {
              case FavoriteToggleResult.added:
                showAppNotification(context, l10n.favoriteAddedMessage(app.name));
              case FavoriteToggleResult.removed:
                showAppNotification(
                  context,
                  l10n.favoriteRemovedMessage(app.name),
                );
              case FavoriteToggleResult.failed:
                showAppError(context, l10n.favoriteSaveFailed);
            }
          },
        ),
        if (detailState.screenshots.isNotEmpty) ...[
          AppDetailScreenshotsSection(
            screenshots: detailState.screenshots,
            onOpenPreview: (initialIndex) {
              _actions.showScreenshotPreview(
                context,
                screenshots: detailState.screenshotUrls,
                initialIndex: initialIndex,
              );
            },
          ),
          separator,
        ],
        AppDetailDescriptionSection(
          app: app,
          detail: detailState.appDetail,
          isExpanded: detailState.isDescriptionExpanded,
          onToggleExpanded: () {
            ref
                .read(appDetailProvider(widget.appId).notifier)
                .toggleDescription();
          },
        ),
        separator,
        AppDetailMetadataSection(
          app: app,
          detail: detailState.appDetail,
          // 查询时从本地安装列表取全部真实版本，不复用远端详情身份。
          onShowAnalysis:
              hasInstalledInstance &&
                  ref
                      .watch(linglongCliCapabilitiesProvider)
                      .supportsDiskAnalysis
              ? () {
                  final localApps = ref
                      .read(installedAppsProvider)
                      .apps
                      .where((installed) => installed.appId == app.appId)
                      .toList();
                  if (localApps.isNotEmpty) {
                    // 图标沿用详情页缓存，版本与查询标识始终来自本地列表。
                    showLinglongAppAnalysisDialog(
                      context,
                      localApps,
                      iconUrl: app.icon,
                    );
                  }
                }
              : null,
        ),
        separator,
        AppDetailCommentsPanel(
          comments: detailState.comments,
          versionOptions: commentVersionOptions,
          selectedVersion: selectedCommentVersion,
          isLoading: detailState.isLoadingComments,
          canSubmitComment: hasInstalledInstance,
          errorMessage: detailState.commentsError,
          onVersionChanged: (value) {
            setState(() {
              _selectedCommentVersion = value;
            });
          },
          onRetry: () {
            ref.read(appDetailProvider(widget.appId).notifier).retryComments();
          },
          onSubmit: (remark, version) => _actions.submitComment(
            context,
            appId: widget.appId,
            remark: remark,
            version: version,
          ),
        ),
        separator,
        AppDetailVersionSection(
          app: app,
          versions: detailState.versions,
          isLoading: detailState.isLoadingVersions,
          errorMessage: detailState.versionsError,
          isExpanded: detailState.isVersionListExpanded,
          activeTasksForApp: activeTasksForApp,
          installedVersions: installedVersions,
          onToggleExpanded: () {
            ref
                .read(appDetailProvider(widget.appId).notifier)
                .toggleVersionList();
          },
          onRetry: () {
            ref.read(appDetailProvider(widget.appId).notifier).retryVersions();
          },
          onInstallVersion: (version) {
            _actions.installVersion(
              context,
              app: app,
              version: version,
              installSourceKey: _installSourceKey,
            );
          },
          onUninstallVersion: (version) {
            _actions.uninstallVersion(
              context,
              currentApp: app,
              detail: detailState.appDetail,
              version: version,
            );
          },
        ),
        const SizedBox(height: 24),
      ],
    );
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: (notification) {
        if (notification.depth == 0 &&
            notification.metrics.axis == Axis.vertical) {
          _showAppName.value = notification.metrics.pixels > 64;
        }
        return false;
      },
      child: SingleChildScrollView(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1328),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: contents,
            ),
          ),
        ),
      ),
    );
  }
}

/// 已安装版本集合的值相等包装。
///
/// Riverpod `select` 用 `==` 判断选中值是否变化；普通 `Set` 的相等性是
/// 引用相等，每次新建集合都会误判为变化。这里显式实现集合内容相等，
/// 让 `installedAppsProvider` 的刷新只有在本应用版本集合真正变化时重建页面。
class _InstalledVersions {
  const _InstalledVersions(this.values);

  final Set<String> values;

  @override
  bool operator ==(Object other) {
    return other is _InstalledVersions && setEquals(values, other.values);
  }

  @override
  int get hashCode => Object.hashAllUnordered(values);
}

/// 详情页从安装队列 select 出的本应用任务切片。
///
/// 任务列表每次状态变更都会重新生成，必须实现值相等；否则 `select`
/// 无法抑制与本应用无关的队列进度事件。
class _AppDetailInstallView {
  const _AppDetailInstallView({
    required this.statusTask,
    required this.activeTasks,
  });

  /// 头部状态区使用的任务（含历史失败记录）。
  final InstallTask? statusTask;

  /// 版本行使用的活跃任务（当前 + 排队中）。
  final List<InstallTask> activeTasks;

  @override
  bool operator ==(Object other) {
    return other is _AppDetailInstallView &&
        other.statusTask == statusTask &&
        listEquals(other.activeTasks, activeTasks);
  }

  @override
  int get hashCode => Object.hash(statusTask, Object.hashAll(activeTasks));
}
