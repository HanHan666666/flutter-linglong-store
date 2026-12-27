/// 全部应用目录。分类导航常驻，标题、数量和应用条目始终对应同一批结果。
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/config/routes.dart';
import '../../../application/providers/all_apps_provider.dart';
import '../../../core/config/shell_primary_route.dart';
import '../../../core/config/shell_branch_visibility.dart';
import '../../../core/config/theme.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../domain/models/recommend_models.dart';
import '../../widgets/app_card_actions.dart';
import '../../widgets/widgets.dart';

/// 全部应用页
class AllAppsPage extends ConsumerStatefulWidget {
  const AllAppsPage({super.key});

  @override
  ConsumerState<AllAppsPage> createState() => _AllAppsPageState();
}

class _AllAppsPageState extends ConsumerState<AllAppsPage>
    with ShellBranchVisibilityMixin<AllAppsPage>, AutoLoadWhenNotScrollable {
  final ScrollController _scrollController = ScrollController();
  bool _isCategoryExpanded = false;

  /// 页面是否可见（用于控制副作用）
  bool _isPageVisible = true;

  @override
  ShellPrimaryRoute get watchedPrimaryRoute => ShellPrimaryRoute.allApps;

  // ==================== AutoLoadWhenNotScrollable 实现 ====================

  @override
  ScrollController get scrollController => _scrollController;

  @override
  bool get isPageVisible => _isPageVisible;

  @override
  bool get isLoading => ref.read(allAppsProvider).isLoading;

  @override
  bool get isLoadingMore => ref.read(allAppsProvider).isLoadingMore;

  @override
  bool get hasMore {
    final state = ref.read(allAppsProvider);
    return state.error == null && (state.data?.apps.hasMore ?? false);
  }

  @override
  VoidCallback get onLoadMore =>
      () => ref.read(allAppsProvider.notifier).loadMore();

  @override
  void initState() {
    super.initState();
    initAutoLoad();
    _scrollController.addListener(onScroll);
  }

  @override
  void dispose() {
    disposeAutoLoad();
    _scrollController.removeListener(onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  /// 可见性变更回调：隐藏时暂停滚动加载
  @override
  void onPrimaryRouteVisibilityChanged({
    required bool isActive,
    required bool isInitial,
  }) {
    if (isActive) {
      _isPageVisible = true;
      onVisibilityChanged(true);
      return;
    }
    _isPageVisible = false;
    onVisibilityChanged(false);
  }

  /// 展开时吸顶栏会变成普通 sliver，先回到顶部防止面板落在可视区外。
  void _backToTop() {
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final state = ref.watch(allAppsProvider);

    return RefreshIndicator(
      onRefresh: () => ref.read(allAppsProvider.notifier).refresh(),
      child: _buildBody(state, l10n),
    );
  }

  Widget _buildBody(AllAppsState state, AppLocalizations l10n) {
    final data = state.data;
    if (state.isLoading && data == null) {
      return const CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: CategoryFilterSkeleton(itemCount: 8)),
          _DirectorySkeleton(),
        ],
      );
    }

    // 错误状态
    if (state.error != null && data == null) {
      return ErrorState.generic(
        description: state.error,
        onRetry: () => ref.read(allAppsProvider.notifier).loadData(),
      );
    }

    // 空数据状态
    if (data == null) {
      return EmptyState.noData(
        title: l10n.noApps,
        description: l10n.errorNetworkDetail,
      );
    }

    // 数据渲染完成后，安排自动补页检查
    scheduleAutoLoadCheckAfterLayout();

    // 正常显示
    return Semantics(
      label: l10n.a11yAppListArea,
      child: NotificationListener<ScrollMetricsNotification>(
        onNotification: onScrollMetricsNotification,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // 分类筛选栏
            CategoryFilterSection(
              categories: data.categories,
              selectedIndex: state.selectedCategoryIndex,
              onSelected: (index) {
                _backToTop();
                ref.read(allAppsProvider.notifier).selectCategory(index);
              },
              showCount: true,
              isExpanded: _isCategoryExpanded,
              onToggleExpand: () {
                _backToTop();
                setState(() => _isCategoryExpanded = !_isCategoryExpanded);
              },
            ),
            if (state.isLoading)
              const _DirectorySkeleton()
            else if (state.error != null)
              SliverToBoxAdapter(
                child: ErrorState.generic(
                  description: state.error,
                  onRetry: () => ref.read(allAppsProvider.notifier).loadData(),
                ),
              )
            else ...[
              SliverToBoxAdapter(
                child: _ResultHeading(
                  title: state.selectedCategoryIndex == 0
                      ? l10n.allApps
                      : data.categories[state.selectedCategoryIndex].name,
                  total: data.apps.total,
                ),
              ),
              SliverPadding(
                padding: _gridPadding,
                sliver: _AppsGrid(apps: data.apps.items),
              ),
              PaginationFooterSliver(
                isLoadingMore: state.isLoadingMore,
                hasMore: data.apps.hasMore,
                hasItems: data.apps.items.isNotEmpty,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 空出两行文字的高度，系统大字号下网格和加载占位一起增长。
double _rowHeight(BuildContext context) {
  final scaler = MediaQuery.textScalerOf(context);
  return math.max(88, (scaler.scale(16) + scaler.scale(13)) * 1.5 + 26);
}

const _gridPadding = EdgeInsets.symmetric(horizontal: AppSpacing.lg);
const _columnSpacing = AppSpacing.lg;

/// 数量来自当前搜索结果的总数，不随补页跳动。
class _ResultHeading extends StatelessWidget {
  const _ResultHeading({required this.title, required this.total});

  final String title;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          0,
        ),
        child: Row(
          children: [
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.appTextStyles.title3.copyWith(
                  color: context.appColors.textPrimary,
                ),
              ),
            ),
            if (total > 0) ...[
              const SizedBox(width: AppSpacing.md),
              Flexible(
                child: Text(
                  AppLocalizations.of(context)!.appCountValue(total),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.appTextStyles.caption.copyWith(
                    color: context.appColors.textSecondary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 占位与正常网格使用相同断点、列距和图标大小，切换分类时保留可操作导航。
class _DirectorySkeleton extends StatelessWidget {
  const _DirectorySkeleton();

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: _gridPadding,
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final columns = ResponsiveAppGrid.calculateCrossAxisCount(
            constraints.crossAxisExtent,
          );
          return SliverToBoxAdapter(
            child: Semantics(
              label: AppLocalizations.of(context)!.loading,
              child: Shimmer.fromColors(
                baseColor: context.appColors.skeletonBackground,
                highlightColor: context.appColors.skeletonHighlight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const _Placeholder(width: 128, height: 20),
                    const SizedBox(height: 4),
                    GridView.builder(
                      primary: false,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: _columnSpacing,
                        mainAxisExtent: _rowHeight(context),
                      ),
                      itemCount: columns * 5,
                      itemBuilder: (_, _) => const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                        ),
                        child: Row(
                          children: [
                            _Placeholder(width: 52, height: 52),
                            SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _Placeholder(width: 76, height: 14),
                                  SizedBox(height: 8),
                                  FractionallySizedBox(
                                    widthFactor: .85,
                                    child: _Placeholder(height: 12),
                                  ),
                                ],
                              ),
                            ),
                            _Placeholder(width: 60, height: 30),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// 骨架各部分共享同一个渐变动画。
class _Placeholder extends StatelessWidget {
  const _Placeholder({this.width, required this.height});
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: AppRadius.mdRadius,
    ),
  );
}

/// 应用网格（已迁移到共享 ResponsiveAppGrid）
class _AppsGrid extends StatelessWidget {
  const _AppsGrid({required this.apps});

  final List<RecommendAppInfo> apps;

  @override
  Widget build(BuildContext context) {
    return ResponsiveAppGrid<RecommendAppInfo>(
      items: apps,
      mainAxisSpacing: 0,
      mainAxisExtent: _rowHeight(context),
      crossAxisSpacing: _columnSpacing,
      itemBuilder: (ref, index, app, cardState) {
        return AppCard(
          type: AppCardType.grid,
          appId: app.appId,
          name: app.name,
          description: app.description,
          iconUrl: app.icon,
          buttonState: cardState.buttonState,
          progress: cardState.progress,
          isInstalling: cardState.isInstalling,
          onTap: () =>
              context.goToAppDetail(app.appId, appInfo: app.toInstalledApp()),
          onPrimaryPressed: (sourceIconKey) => handleAppCardPrimaryAction(
            context: context,
            ref: ref,
            buttonState: cardState.buttonState,
            appId: app.appId,
            appName: app.name,
            sourceIconKey: sourceIconKey,
            icon: app.icon,
          ),
        );
      },
    );
  }
}
