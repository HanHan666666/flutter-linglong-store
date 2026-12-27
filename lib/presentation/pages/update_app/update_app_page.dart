import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers/app_collection_sync_provider.dart';
import '../../../application/providers/app_operation_queue_provider.dart';
import '../../../application/providers/ignored_updates_provider.dart';
import '../../../application/providers/install_queue_provider.dart';
import '../../../application/providers/installed_apps_provider.dart';
import '../../../application/providers/launch_provider.dart';
import '../../../application/providers/linglong_cli_capabilities_provider.dart';
import '../../../application/providers/linglong_env_provider.dart';
import '../../../application/providers/network_speed_provider.dart';
import '../../../application/providers/update_all_controller.dart';
import '../../../application/providers/update_apps_provider.dart';
import '../../../application/services/ignored_update_service.dart';
// 更新页位于 presentation/pages/update_app，下列跨层依赖必须回退到 lib 根目录，
// 否则 clean checkout / CI 构建时会错误解析到 lib/presentation/** 虚假路径。
import '../../../core/config/routes.dart';
import '../../../core/config/theme.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../core/utils/app_notification_helpers.dart';
import '../../../domain/models/install_progress.dart';
import '../../../domain/models/install_queue_state.dart';
import '../../../domain/models/install_task.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_anchored_menu.dart';
import '../../widgets/confirm_dialog.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/ignored_updates_dialog.dart';
import '../../widgets/install_to_download_flyout.dart';
import '../../widgets/install_button.dart';
import '../../widgets/linglong_environment_required_view.dart';

/// 应用更新页
class UpdateAppPage extends ConsumerStatefulWidget {
  const UpdateAppPage({super.key});

  @override
  ConsumerState<UpdateAppPage> createState() => _UpdateAppPageState();
}

class _UpdateAppPageState extends ConsumerState<UpdateAppPage> {
  @override
  void initState() {
    super.initState();
    // 关闭启动自动检查的用户仍会主动打开更新页；等待本机初始化完成再补检查。
    // 已有启动检查结果时不补发，也不重复刷新刚由启动流程加载的已安装快照。
    ref.listenManual(
      launchSequenceProvider.select((launch) => launch.isBrowseOnly),
      (previous, browseOnly) {
        if (previous == true && !browseOnly) {
          unawaited(Future.microtask(_checkUpdatesAfterEnvironmentRecovery));
        }
      },
    );
    // 页面加载时检查更新
    unawaited(Future.microtask(_syncUpdates));
  }

  /// 环境修复期间停留在更新页的用户需要一次主动检查，避免空快照被当成最新。
  Future<void> _checkUpdatesAfterEnvironmentRecovery() async {
    if (!mounted || ref.read(linglongEnvProvider).isUnavailable) return;
    final updates = ref.read(updateAppsProvider);
    if (!updates.hasLoadedOnce && !updates.isLoading) {
      await ref.read(updateAppsProvider.notifier).checkUpdates();
    }
  }

  /// 同步已安装快照后重新检查更新。
  ///
  /// 更新页属于用户主动核对本机状态的入口，必须先刷新 `ll-cli list --json`
  /// 对应的已安装应用快照，再计算远端可更新列表，避免更新完成后继续使用旧版本。
  Future<void> _syncUpdates() {
    // 未配置玲珑时不读取本机版本，也不触发远端更新比较；修复后由启动流程同步。
    if (ref.read(linglongEnvProvider).isUnavailable) {
      return Future<void>.value();
    }
    return ref
        .read(appCollectionSyncServiceProvider)
        .syncAfterSuccessfulOperation();
  }

  /// 全部更新
  void _updateAll() {
    final taskIds = ref.read(updateAllControllerProvider).enqueue();
    if (taskIds.isNotEmpty) {
      InstallToDownloadFlyoutLayer.maybeOf(context)?.pulseDownloadCenter();
    }
  }

  /// 更新单个应用
  String _updateApp(UpdatableApp app) {
    final installState = ref.read(installQueueProvider);
    final installTask = installState.getAppInstallStatus(app.appId);
    if (_shouldDisableUpdateAction(installState, installTask)) {
      return '';
    }

    return ref
        .read(appOperationQueueControllerProvider)
        .enqueueAppOperation(
          EnqueueAppOperationParams(
            kind: InstallTaskKind.update,
            appId: app.appId,
            appName: app.name,
            icon: app.icon,
            target: createUpdateTargetSnapshot(app),
          ),
        );
  }

  /// 取消应用安装/更新
  Future<void> _cancelAppInstall(String appId) async {
    await ref.read(installQueueProvider.notifier).cancelTask(appId);
  }

  /// 持续忽略指定应用的后续更新。
  ///
  /// 页面只负责反馈结果，持久化、任务校验和更新状态移除统一由服务层完成。
  Future<void> _ignoreAppUpdates(UpdatableApp app) async {
    final result = await ref.read(ignoredUpdateServiceProvider).ignore(app);
    if (!mounted) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    switch (result) {
      case IgnoreUpdateResult.success:
        showAppNotification(context, l10n.ignoreUpdateSuccess(app.name));
        break;
      case IgnoreUpdateResult.invalidApp:
        showAppError(context, l10n.ignoreUpdateInvalidApp);
        break;
      case IgnoreUpdateResult.activeTask:
        showAppWarning(context, l10n.ignoreUpdateActiveTask(app.name));
        break;
      case IgnoreUpdateResult.persistenceFailed:
        showAppError(context, l10n.ignoreUpdateFailed);
        break;
    }
  }

  /// 打开低强调度入口对应的已忽略更新管理弹窗。
  void _showIgnoredUpdates() {
    unawaited(showIgnoredUpdatesDialog(context));
  }

  /// 确认并入队「更新全部应用的依赖」（保留应用本体版本，#43）。
  Future<void> _confirmAndUpgradeAllDependencies() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDialog.show(
      context,
      title: l10n.upgradeAllDepsConfirmTitle,
      message: l10n.upgradeAllDepsConfirmMessage,
      confirmText: l10n.confirm,
      cancelText: l10n.cancel,
    );
    if (confirmed != true || !mounted) {
      return;
    }
    final taskId = ref
        .read(appOperationQueueControllerProvider)
        .enqueueUpgradeAllDependencies(taskName: l10n.upgradeAllDepsTaskName);
    if (taskId.isNotEmpty) {
      InstallToDownloadFlyoutLayer.maybeOf(context)?.pulseDownloadCenter();
    }
  }

  @override
  Widget build(BuildContext context) {
    // 缺环境不能显示「全部为最新版本」的空结果，提供明确说明与统一修复入口。
    final unavailable = ref.watch(
      linglongEnvProvider.select((env) => env.isUnavailable),
    );
    if (unavailable) {
      return LinglongEnvironmentRequiredView(
        featureName: AppLocalizations.of(context)!.update,
      );
    }
    final state = ref.watch(updateAppsProvider);
    // 页面级只订阅“是否存在活跃任务”这一布尔事实；进度 tick 不会改变它。
    // 每行的任务与入队状态由 _UpdatableAppItem 自行 select，安装进度
    // 因此只重建状态真实变化的那一行，不再让整页随队列高频更新重算。
    final hasActiveTasks = ref.watch(
      installQueueProvider.select(
        (installState) => installState.hasActiveTasks(),
      ),
    );
    final ignoredUpdatesCount = ref.watch(ignoredUpdatesCountProvider);
    final supportsUpgradeDepsOnly = ref.watch(
      linglongCliCapabilitiesProvider.select(
        (caps) => caps.supportsUpgradeDepsOnly,
      ),
    );
    final hasInstalledApps = ref.watch(
      installedAppsProvider.select(
        (installedState) => installedState.apps.isNotEmpty,
      ),
    );
    final showUpgradeAllDepsEntry = supportsUpgradeDepsOnly && hasInstalledApps;

    return Column(
      children: [
        // 头部区域：更新按钮
        _buildHeader(
          context,
          state,
          hasActiveTasks,
          ignoredUpdatesCount,
          showUpgradeAllDepsEntry: showUpgradeAllDepsEntry,
        ),

        // 内容区域
        Expanded(child: _buildContent(context, state, hasActiveTasks)),
      ],
    );
  }

  /// 构建头部区域
  Widget _buildHeader(
    BuildContext context,
    UpdateAppsState state,
    bool hasActiveTasks,
    int ignoredUpdatesCount, {
    bool showUpgradeAllDepsEntry = false,
  }) {
    final isUpdating = hasActiveTasks;
    final isChecking = state.isLoading;
    final l10n = AppLocalizations.of(context)!;
    final ignoredUpdatesL10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.appColors.surface,
        border: Border(
          bottom: BorderSide(
            color: context.appColors.borderSecondary,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // 更新数量提示
          Expanded(
            child: Text(
              _buildHeaderSummaryText(context, state),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),

          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                button: true,
                label: ignoredUpdatesL10n.a11yManageIgnoredUpdates(
                  ignoredUpdatesCount,
                ),
                onTap: _showIgnoredUpdates,
                excludeSemantics: true,
                child: TextButton(
                  key: const ValueKey('ignored-updates-entry'),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(
                      context,
                    ).colorScheme.onSurfaceVariant,
                    minimumSize: const Size(0, 48),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                  onPressed: _showIgnoredUpdates,
                  child: Text(
                    ignoredUpdatesL10n.ignoredUpdatesCount(ignoredUpdatesCount),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              OutlinedButton.icon(
                onPressed: isChecking ? null : () => unawaited(_syncUpdates()),
                icon: const Icon(Icons.refresh, size: 18),
                label: Text(
                  isChecking ? (l10n.checkingUpdate) : (l10n.checkUpdate),
                ),
              ),
              if (state.apps.isNotEmpty) ...[
                const SizedBox(width: 8),
                // 全部更新按钮
                FilledButton.icon(
                  onPressed: isUpdating ? null : _updateAll,
                  icon: isUpdating
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.update, size: 18),
                  label: Text(isUpdating ? (l10n.updating) : (l10n.updateAll)),
                ),
              ],
              if (showUpgradeAllDepsEntry) ...[
                const SizedBox(width: 4),
                // 低频依赖更新入口收敛到三点菜单，避免干扰主更新流程（#43）。
                AppAnchoredMenuButton<String>(
                  buttonKey: const ValueKey('update-page-more-actions'),
                  icon: Icons.more_horiz,
                  tooltip: l10n.moreActions,
                  semanticsLabel: l10n.moreActions,
                  entries: [
                    AppAnchoredMenuItem<String>(
                      key: const ValueKey('upgrade-all-deps-entry'),
                      value: 'upgrade_all_deps',
                      label: l10n.upgradeAllDeps,
                      icon: Icons.layers_outlined,
                      enabled: !isUpdating,
                    ),
                  ],
                  onSelected: (value) {
                    if (value == 'upgrade_all_deps') {
                      unawaited(_confirmAndUpgradeAllDependencies());
                    }
                  },
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  String _buildHeaderSummaryText(BuildContext context, UpdateAppsState state) {
    final l10n = AppLocalizations.of(context)!;
    if (state.apps.isNotEmpty) {
      return l10n.updateCount(state.count);
    }

    if (state.error != null) {
      return l10n.updateCheckFailed;
    }

    if (!state.hasLoadedOnce &&
        (state.isLoading || ref.read(linglongEnvProvider).isReady)) {
      return l10n.checkingUpdate;
    }

    return l10n.noUpdate;
  }

  /// 构建内容区域
  Widget _buildContent(
    BuildContext context,
    UpdateAppsState state,
    bool hasActiveTasks,
  ) {
    final l10n = AppLocalizations.of(context)!;

    // 首次无可信结果时等待启动恢复或主动检查，避免刚修复环境就展示「全部最新」。
    if (state.apps.isEmpty &&
        !state.hasLoadedOnce &&
        (state.isLoading || ref.read(linglongEnvProvider).isReady)) {
      return const Center(child: CircularProgressIndicator());
    }

    // 错误状态 — 仅在列表为空时显示
    if (state.error != null && state.apps.isEmpty) {
      return _buildRefreshOverlay(
        isRefreshing: state.isLoading,
        child: EmptyState(
          icon: Icons.error_outline,
          title: l10n.updateCheckFailed,
          description: state.error,
          retryText: l10n.retry,
          onRetry: () {
            unawaited(_syncUpdates());
          },
        ),
      );
    }

    // 空状态
    if (state.apps.isEmpty) {
      return _buildRefreshOverlay(
        isRefreshing: state.isLoading,
        child: EmptyState(
          icon: Icons.update,
          title: l10n.noUpdate,
          description: l10n.allAppsUpToDate,
        ),
      );
    }

    // 可更新应用列表
    return _buildRefreshOverlay(
      isRefreshing: state.isLoading,
      child: RefreshIndicator(
        onRefresh: _syncUpdates,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: state.apps.length,
          itemBuilder: (context, index) {
            final app = state.apps[index];
            return _UpdatableAppItem(
              key: ValueKey(app.appId),
              app: app,
              hasActiveTasks: hasActiveTasks,
              onTap: () =>
                  context.goToAppDetail(app.appId, appInfo: app.installedApp),
              onUpdate: () => _updateApp(app),
              onCancel: () => _cancelAppInstall(app.appId),
              onIgnore: () => _ignoreAppUpdates(app),
            );
          },
        ),
      ),
    );
  }

  Widget _buildRefreshOverlay({
    required bool isRefreshing,
    required Widget child,
  }) {
    if (!isRefreshing) {
      return child;
    }

    return Stack(
      children: [
        Positioned.fill(child: child),
        const PositionedDirectional(
          top: 0,
          start: 0,
          end: 0,
          child: LinearProgressIndicator(minHeight: 2),
        ),
      ],
    );
  }

  bool _shouldDisableUpdateAction(
    InstallQueueState installState,
    InstallTask? installTask,
  ) {
    // 队列仍在处理其他任务时，如果当前列表项只是历史成功任务残留，
    // 说明这是一条等待后台刷新剔除的脏数据，必须阻止再次入队。
    return installState.hasActiveTasks() && (installTask?.isSuccess ?? false);
  }
}

/// 更新列表行级更多菜单动作。
enum _UpdateAppMenuAction {
  /// 持续忽略当前应用的后续更新。
  ignoreUpdates,
}

/// 可更新应用列表项
class _UpdatableAppItem extends ConsumerStatefulWidget {
  const _UpdatableAppItem({
    super.key,
    required this.app,
    required this.hasActiveTasks,
    required this.onTap,
    required this.onUpdate,
    required this.onCancel,
    required this.onIgnore,
  });

  final UpdatableApp app;

  /// 队列当前是否存在活跃任务。
  ///
  /// 该布尔值只随队列结构变化；行内还需要结合自己的任务终态判断
  /// 是否禁止重复入队（见 [_UpdatableAppItemState.build]）。
  final bool hasActiveTasks;

  final VoidCallback onTap;
  final String Function() onUpdate;
  final VoidCallback onCancel;

  /// 触发统一忽略更新服务的回调。
  final Future<void> Function() onIgnore;

  @override
  ConsumerState<_UpdatableAppItem> createState() => _UpdatableAppItemState();
}

class _UpdatableAppItemState extends ConsumerState<_UpdatableAppItem> {
  bool _isHovered = false;
  final GlobalKey _iconKey = GlobalKey(debugLabel: 'update-app-icon');

  @override
  Widget build(BuildContext context) {
    // 行级订阅：只有本应用的任务状态（含进度）或入队占用发生变化时，
    // 这一行才重建；其他任务的进度 tick 返回相等值，不会触发本行 build。
    final installTask = ref.watch(
      installQueueProvider.select(
        (state) => state.getAppInstallStatus(widget.app.appId),
      ),
    );
    final canIgnore = !ref.watch(
      installQueueProvider.select(
        (state) => state.isAppInQueue(widget.app.appId),
      ),
    );

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final itemRadius = AppRadius.mdRadius;
    // hover 边框是品牌蓝的半透明弱高亮，按 docs/48 §7.6 改为对
    // scheme.primary 做同样的透明度运算，随系统强调色流动。
    final itemBorderColor = _isHovered
        ? theme.colorScheme.primary.withValues(alpha: isDark ? 0.34 : 0.18)
        : context.appColors.cardBorder;

    // 确定按钮状态：仅处理活跃任务，其余均显示"更新"
    final buttonState = _getButtonState(installTask);
    final progress = installTask?.progress ?? 0.0;
    final isUpdateDisabled =
        widget.hasActiveTasks && (installTask?.isSuccess ?? false);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Card(
        margin: const EdgeInsets.all(4.0),
        elevation: 0,
        color: Colors.transparent,
        clipBehavior: Clip.none,
        shape: RoundedRectangleBorder(borderRadius: itemRadius),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: itemRadius,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              decoration: BoxDecoration(
                color: context.appColors.cardBackground,
                borderRadius: itemRadius,
                border: Border.all(color: itemBorderColor),
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.18 : 0.05,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    // 应用图标
                    SizedBox(
                      key: _iconKey,
                      width: 48,
                      height: 48,
                      child: AppIcon(
                        iconUrl: widget.app.icon,
                        size: 48,
                        borderRadius: AppRadius.sm,
                        appName: widget.app.name,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),

                    // 应用信息（名称 + 版本）
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.app.name,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: context.appFontWeight(
                                FontWeight.w500,
                              ),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            '${widget.app.currentVersion} → ${widget.app.latestVersion}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),

                    // 更新按钮
                    InstallButton(
                      appName: widget.app.name,
                      state: buttonState,
                      progress: progress,
                      // 优先使用 CLI 返回的精确下载速度，回退到系统级网速
                      downloadSpeed:
                          buttonState == InstallButtonState.installing
                          ? (installTask?.cliSpeed ??
                                ref.watch(networkSpeedProvider).formatted)
                          : null,
                      onPressed: isUpdateDisabled
                          ? () {}
                          : _handleUpdatePressed,
                      onCancel: installTask != null ? widget.onCancel : null,
                      size: ButtonSize.small,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _buildOverflowMenu(context, canIgnore: canIgnore),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 构建行级低强调度更多菜单。
  ///
  /// 菜单按钮保持可发现；当前应用有活跃任务时只禁用忽略菜单项，
  /// 让用户仍能理解该能力存在但此刻不可用。
  Widget _buildOverflowMenu(BuildContext context, {required bool canIgnore}) {
    final l10n = AppLocalizations.of(context)!;
    return AppAnchoredMenuButton<_UpdateAppMenuAction>(
      buttonKey: ValueKey('update-app-more-${widget.app.appId}'),
      tooltip: l10n.moreActions,
      semanticsLabel: l10n.a11yUpdateAppMoreActions(widget.app.name),
      onSelected: (action) {
        switch (action) {
          case _UpdateAppMenuAction.ignoreUpdates:
            unawaited(widget.onIgnore());
            break;
        }
      },
      entries: [
        AppAnchoredMenuItem<_UpdateAppMenuAction>(
          key: ValueKey('ignore-updates-${widget.app.appId}'),
          value: _UpdateAppMenuAction.ignoreUpdates,
          label: l10n.ignoreAppUpdates,
          semanticsLabel: l10n.a11yIgnoreAppUpdates(widget.app.name),
          icon: Icons.notifications_off_outlined,
          enabled: canIgnore,
        ),
      ],
    );
  }

  /// 获取按钮状态
  ///
  /// 仅处理活跃任务状态（pending/installing），其余情况均显示"更新"。
  /// 已完成的任务会通过乐观移除从列表中清除，不会走到这里。
  InstallButtonState _getButtonState(InstallTask? installTask) {
    final status = installTask?.status;
    if (status == InstallStatus.pending) {
      return InstallButtonState.pending;
    }
    if (status == InstallStatus.downloading ||
        status == InstallStatus.installing) {
      return InstallButtonState.installing;
    }
    return InstallButtonState.update;
  }

  void _handleUpdatePressed() {
    final taskId = widget.onUpdate();
    if (taskId.isEmpty) {
      return;
    }

    final flyoutController = InstallToDownloadFlyoutLayer.maybeOf(context);
    final launched = flyoutController?.launch(
      sourceKey: _iconKey,
      appId: widget.app.appId,
      appName: widget.app.name,
      iconUrl: widget.app.icon,
    );
    if (launched != true) {
      flyoutController?.pulseDownloadCenter();
    }
  }
}
