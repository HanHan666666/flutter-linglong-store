import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers/application_card_state_provider.dart';
import '../../../application/providers/installed_apps_provider.dart';
import '../../../application/providers/linglong_env_provider.dart';
import '../../../application/providers/running_process_provider.dart';
import '../../../core/config/routes.dart';
import '../../../core/config/shell_primary_route.dart';
import '../../../core/config/shell_branch_visibility.dart';
import '../../../core/config/theme.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../core/utils/version_compare.dart';
import '../../../domain/models/installed_app.dart';
import '../../helpers/app_uninstall_flow.dart';
import '../../widgets/app_card_actions.dart';
import '../../widgets/linglong_process_panel.dart';
import '../../widgets/linglong_environment_required_view.dart';
import '../../widgets/widgets.dart';
import 'favorite_apps_panel.dart';

enum _MyAppsTab { app, favorites, process }

/// 我的应用页
class MyAppsPage extends ConsumerStatefulWidget {
  const MyAppsPage({super.key});

  @override
  ConsumerState<MyAppsPage> createState() => _MyAppsPageState();
}

class _MyAppsPageState extends ConsumerState<MyAppsPage>
    with ShellBranchVisibilityMixin<MyAppsPage> {
  /// 搜索关键词
  String _searchQuery = '';

  /// 搜索控制器
  final _searchController = TextEditingController();

  /// 缓存 Provider notifier，避免在 dispose 阶段再通过 ref.read 访问已卸载的上下文。
  late final InstalledApps _installedAppsNotifier;
  late final RunningProcess _runningProcessNotifier;

  _MyAppsTab _activeTab = _MyAppsTab.app;

  @override
  ShellPrimaryRoute get watchedPrimaryRoute => ShellPrimaryRoute.myApps;

  @override
  void initState() {
    super.initState();
    _installedAppsNotifier = ref.read(installedAppsProvider.notifier);
    _runningProcessNotifier = ref.read(runningProcessProvider.notifier);
    Future.microtask(() {
      // 缺环境页无需请求本机应用；环境修复后的初始化统一由启动流程负责。
      if (!mounted || ref.read(linglongEnvProvider).isUnavailable) return;
      _installedAppsNotifier.refresh();
    });
  }

  @override
  void dispose() {
    _runningProcessNotifier.setProcessTabActive(false);
    _searchController.dispose();
    super.dispose();
  }

  @override
  void onPrimaryRouteVisibilityChanged({
    required bool isActive,
    required bool isInitial,
  }) {
    _runningProcessNotifier.setPageVisible(isActive);
  }

  /// 过滤应用列表
  List<InstalledApp> _filterApps(List<InstalledApp> apps) {
    if (_searchQuery.isEmpty) {
      return apps;
    }

    final query = _searchQuery.toLowerCase();
    return apps.where((app) {
      final name = app.name.toLowerCase();
      final appId = app.appId.toLowerCase();
      return name.contains(query) || appId.contains(query);
    }).toList();
  }

  /// 合并同 appId 的多版本安装记录，只保留最高版本用于卡片展示。
  List<InstalledApp> _mergeApps(List<InstalledApp> apps) {
    final merged = <String, InstalledApp>{};

    for (final app in apps) {
      final current = merged[app.appId];
      if (current == null ||
          VersionCompare.greaterThan(app.version, current.version)) {
        merged[app.appId] = app;
      }
    }

    return merged.values.toList();
  }

  void _setActiveTab(_MyAppsTab tab) {
    if (_activeTab == tab) {
      return;
    }

    setState(() {
      _activeTab = tab;
    });

    ref
        .read(runningProcessProvider.notifier)
        .setProcessTabActive(tab == _MyAppsTab.process);
  }

  /// 卸载应用（使用统一的卸载流程）
  Future<void> _uninstallApp(InstalledApp app) async {
    await AppUninstallFlow.run(context, app, ref: ref);
  }

  @override
  Widget build(BuildContext context) {
    // 缺环境仍保留页面与标签导航，避免订阅本机卡片状态或挂载进程轮询面板。
    final unavailable = ref.watch(
      linglongEnvProvider.select((env) => env.isUnavailable),
    );
    if (unavailable) {
      final l10n = AppLocalizations.of(context)!;
      return Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: _activeTab == _MyAppsTab.favorites
                ? const FavoriteAppsPanel()
                : LinglongEnvironmentRequiredView(
                    featureName: _activeTab == _MyAppsTab.app
                        ? l10n.myApps
                        : l10n.linglongProcess,
                  ),
          ),
        ],
      );
    }
    final state = ref.watch(installedAppsProvider);
    final cardStateIndex = ref.watch(applicationCardStateIndexProvider);
    final filteredApps = _filterApps(_mergeApps(state.apps));

    return Column(
      children: [
        _buildHeader(context),
        Expanded(
          child: switch (_activeTab) {
            _MyAppsTab.app => Column(
              children: [
                // 只渲染当前激活的 Tab，避免多个复杂子树同时挂载时触发
                // 重复 GlobalKey 和生命周期断言。
                _buildSearchBar(context),
                Expanded(
                  child: _buildAppsContent(
                    context,
                    state,
                    filteredApps,
                    cardStateIndex,
                  ),
                ),
              ],
            ),
            _MyAppsTab.favorites => const FavoriteAppsPanel(),
            _MyAppsTab.process => const LinglongProcessPanel(),
          },
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      // Tab 标题区随文本方向镜像（RTL 下从右排起）
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        children: [
          Semantics(
            label: l10n.a11yMyAppsPage,
            child: _TabTitle(
              label: l10n.myApps,
              isActive: _activeTab == _MyAppsTab.app,
              onTap: () => _setActiveTab(_MyAppsTab.app),
            ),
          ),
          const SizedBox(width: 24),
          _TabTitle(
            key: const Key('my-apps-favorites-tab'),
            label: l10n.favoritesTab,
            isActive: _activeTab == _MyAppsTab.favorites,
            onTap: () => _setActiveTab(_MyAppsTab.favorites),
          ),
          const SizedBox(width: 24),
          _TabTitle(
            label: l10n.linglongProcess,
            isActive: _activeTab == _MyAppsTab.process,
            onTap: () => _setActiveTab(_MyAppsTab.process),
          ),
        ],
      ),
    );
  }

  /// 构建搜索框
  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.searchInstalledApps,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: context.appColors.surfaceContainerLow,
        ),
      ),
    );
  }

  Widget _buildAppsContent(
    BuildContext context,
    InstalledAppsState state,
    List<InstalledApp> filteredApps,
    ApplicationCardStateIndex cardStateIndex,
  ) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return EmptyState(
        icon: Icons.error_outline,
        title: AppLocalizations.of(context)!.loadFailed,
        description: state.error,
        retryText: AppLocalizations.of(context)!.retry,
        onRetry: () {
          ref.read(installedAppsProvider.notifier).refresh();
        },
      );
    }

    if (state.apps.isEmpty) {
      return EmptyState(
        icon: Icons.apps_outage,
        title: AppLocalizations.of(context)!.noInstalledApps,
        description: AppLocalizations.of(context)!.noInstalledAppsHint,
      );
    }

    if (filteredApps.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return EmptyState(
        icon: Icons.search_off,
        title: l10n.noMatchingApp,
        description: l10n.noMatchingAppHint(_searchQuery),
        retryText: l10n.clearSearch,
        onRetry: () {
          _searchController.clear();
          setState(() {
            _searchQuery = '';
          });
        },
      );
    }

    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.a11yAppListArea,
      child: RefreshIndicator(
        onRefresh: () => ref.read(installedAppsProvider.notifier).refresh(),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: filteredApps.length,
          // 为卡片 hover 阴影和圆角留出稳定呼吸感，避免视觉上像上下粘连。
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, index) {
            final app = filteredApps[index];
            final cardState = cardStateIndex.resolve(appId: app.appId);
            return AppCard(
              appId: app.appId,
              name: app.name,
              description: app.description ?? 'v${app.version}',
              iconUrl: app.icon,
              buttonState: cardState.buttonState,
              progress: cardState.progress,
              isInstalling: cardState.isInstalling,
              onTap: () => context.goToAppDetail(app.appId, appInfo: app),
              onPrimaryPressed: (sourceIconKey) => handleAppCardPrimaryAction(
                context: context,
                ref: ref,
                buttonState: cardState.buttonState,
                appId: app.appId,
                appName: app.name,
                sourceIconKey: sourceIconKey,
                icon: app.icon,
              ),
              menuActions: [
                AppCardMenuAction(
                  value: 'uninstall',
                  label: l10n.uninstall,
                  icon: Icons.delete_outline,
                  onSelected: () => _uninstallApp(app),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TabTitle extends StatelessWidget {
  const _TabTitle({
    required this.label,
    required this.isActive,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: isActive
                  ? context.appColors.textPrimary
                  : context.appColors.textSecondary,
              fontWeight: context.appFontWeight(
                isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: AppAnimation.fast,
            width: isActive ? 56 : 0,
            height: 3,
            decoration: BoxDecoration(
              // 活动 Tab 的 indicator 竖条迁移到 scheme.primary（docs/48 §7.5）
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }
}
