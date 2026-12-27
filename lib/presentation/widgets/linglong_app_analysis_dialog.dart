/// 以真实已安装版本展示空间分摊与上游环境树。
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/providers/linglong_app_analysis_provider.dart';
import '../../application/providers/app_data_provider.dart';
import '../../core/accessibility/accessibility.dart';
import '../../core/config/theme.dart';
import '../../core/i18n/l10n/app_localizations.dart';
import '../../domain/models/installed_app.dart';
import '../../domain/models/linglong_app_analysis.dart';
import 'app_detail_info_section.dart';
import 'app_icon.dart';
import 'app_anchored_menu.dart';
import 'linglong_environment_management/disk_analysis_tab.dart';

/// 不猜测本地缺失字段；降级查询仍固定已安装版本，歧义由 CLI 报错。
String installedAnalysisReference(InstalledApp app) {
  final channel = app.channel;
  final arch = app.arch;
  return '${channel == null || channel.isEmpty ? '' : '$channel:'}${app.appId}/${app.version}${arch == null || arch.isEmpty ? '' : '/$arch'}';
}

/// 入口只接受本地列表，远端详情模型不能替代安装身份。
Future<void> showLinglongAppAnalysisDialog(
  BuildContext context,
  List<InstalledApp> installedApps, {
  String? iconUrl,
}) => showDialog<void>(
  context: context,
  builder: (_) =>
      LinglongAppAnalysisDialog(installedApps: installedApps, iconUrl: iconUrl),
);

/// 多个本地版本可切换，空间和依赖分别加载并呈现诊断。
class LinglongAppAnalysisDialog extends ConsumerStatefulWidget {
  /// 调用方必须保证至少有一个真实已安装版本。
  const LinglongAppAnalysisDialog({
    required this.installedApps,
    this.iconUrl,
    super.key,
  });

  /// 复用详情页图标，避免把本地文件路径作为网络地址。
  final String? iconUrl;

  /// 真实本地身份列表，包含版本和架构。
  final List<InstalledApp> installedApps;
  @override
  ConsumerState<LinglongAppAnalysisDialog> createState() =>
      _LinglongAppAnalysisDialogState();
}

/// 页签是局部状态，缓存快照仍由统一 Provider 所有。
class _LinglongAppAnalysisDialogState
    extends ConsumerState<LinglongAppAnalysisDialog> {
  /// 默认展示空间，依赖仅切换后读取。
  int _tab = 0, _selected = 0;

  /// 选择变更后仅对可见依赖页发起查询。
  void _loadDependencies() {
    if (_tab != 1) return;
    ref
        .read(
          linglongAppDependenciesProvider(
            installedAnalysisReference(widget.installedApps[_selected]),
          ).notifier,
        )
        .load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // 调用入口只传非空本地列表；开发期在使用边界验证此约束。
    assert(widget.installedApps.isNotEmpty);
    final app = widget.installedApps[_selected];
    final appRef = installedAnalysisReference(app);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final name = app.name.isEmpty ? app.appId : app.name;
    final dependencies = linglongAppDependenciesProvider(appRef);
    // 仅订阅当前页的忙碌状态，刷新期间不替换已有内容。
    final busy = _tab == 0
        ? ref.watch(linglongDiskAnalysisProvider.select((s) => s.isLoading))
        : ref.watch(dependencies.select((s) => s.isLoading));
    // 以内嵌宿主实际给出的宽度为准，窄窗口优先保留本地版本。
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 520;
        final inset = compact ? 16.0 : 24.0;
        return A11yFocusScope(
          child: Dialog(
            backgroundColor: colors.surface,
            shape: RoundedRectangleBorder(borderRadius: AppRadius.lgRadius),
            insetPadding: EdgeInsets.all(inset),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              // 典型单模块和三层依赖保持同一位置，短窗口仍受外部约束。
              constraints: const BoxConstraints(
                maxWidth: 540,
                minHeight: 440,
                maxHeight: 600,
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(inset, 18, inset, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        if (!compact) ...[
                          ExcludeSemantics(
                            child: AppIcon(
                              iconUrl: widget.iconUrl,
                              appName: name,
                              size: 48,
                            ),
                          ),
                          const SizedBox(width: 14),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Tooltip(
                                message: name,
                                child: Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: context.appFontWeight(
                                      FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              AppCopyableValue(
                                key: ValueKey(appRef),
                                value: appRef,
                                caption: compact
                                    ? app.version
                                    : '${l10n.analysisInstalledVersion} ${app.version}',
                              ),
                            ],
                          ),
                        ),
                        if (widget.installedApps.length > 1)
                          AppAnchoredMenuButton<int>(
                            icon: Icons.unfold_more,
                            tooltip: l10n.analysisInstalledVersion,
                            semanticsLabel: l10n.a11yAnalysisVersion,
                            entries: [
                              for (
                                var index = 0;
                                index < widget.installedApps.length;
                                index++
                              )
                                AppAnchoredMenuItem(
                                  value: index,
                                  label: installedAnalysisReference(
                                    widget.installedApps[index],
                                  ),
                                  selected: index == _selected,
                                ),
                            ],
                            onSelected: (index) {
                              setState(() => _selected = index);
                              _loadDependencies();
                            },
                          ),
                        A11yIconButton(
                          icon: const Icon(Icons.refresh_rounded, size: 20),
                          tooltip: l10n.refresh,
                          semanticsLabel: l10n.a11yAnalysisRefresh,
                          enabled: !busy,
                          onTap: () {
                            if (_tab == 0) {
                              ref.invalidate(appDataPreviewProvider(app.appId));
                              ref
                                  .read(linglongDiskAnalysisProvider.notifier)
                                  .load(force: true);
                            } else {
                              ref.read(dependencies.notifier).load(force: true);
                            }
                          },
                        ),
                        A11yIconButton(
                          icon: const Icon(Icons.close_rounded, size: 20),
                          tooltip: l10n.close,
                          semanticsLabel: l10n.a11yClose,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _AnalysisTabs(
                      selected: _tab,
                      onChanged: (index) {
                        if (_tab == index) return;
                        setState(() => _tab = index);
                        _loadDependencies();
                      },
                    ),
                    const SizedBox(height: 8),
                    // 单模块随内容收紧，超过窗口时仅滚动正文，操作区保持可用。
                    Flexible(
                      child: _tab == 0
                          ? DiskAnalysisTab(
                              key: ValueKey(appRef),
                              active: true,
                              installedApp: app,
                            )
                          : _DependencyAnalysisView(appRef: appRef),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// 选中背景和交互反馈均从各自半区内缩，避免中线出现直角灰边。
class _SegmentBorder extends RoundedRectangleBorder {
  const _SegmentBorder()
    : super(
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.sm)),
      );

  /// 与外层 12 像素圆角同心，缩进后使用 8 像素圆角。
  static const inset = AppRadius.md - AppRadius.sm;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      super.getOuterPath(rect.deflate(inset), textDirection: textDirection);
}

/// 滑动底色与页签语义共用同一个选中值，方向变化时同步镜像。
class _AnalysisTabs extends StatelessWidget {
  const _AnalysisTabs({required this.selected, required this.onChanged});

  /// 页签切换仅由弹窗处理，避免动画触发额外扫描。
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final labels = [l10n.analysisStorage, l10n.analysisDependencies];
    return Material(
      color: colors.surfaceContainerHighest,
      borderRadius: AppRadius.mdRadius,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedAlign(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              alignment: selected == 0
                  ? AlignmentDirectional.centerStart
                  : AlignmentDirectional.centerEnd,
              child: FractionallySizedBox(
                widthFactor: .5,
                heightFactor: 1,
                child: Padding(
                  padding: const EdgeInsets.all(_SegmentBorder.inset),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: AppRadius.smRadius,
                      boxShadow: [
                        BoxShadow(
                          color: colors.shadow.withValues(alpha: .10),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // 独立墨水层让键盘焦点在选中背景上也可见。
          Material(
            type: MaterialType.transparency,
            child: Row(
              children: [
                for (var i = 0; i < labels.length; i++)
                  Expanded(
                    child: A11yTab(
                      customBorder: const _SegmentBorder(),
                      // InkHighlight 在移入时锁定动画透明度，点击后仍沿用它。
                      // 即使目标透明，也要保留选中底色的 RGB，防止残留黑色蒙层。
                      hoverColor: selected == i
                          ? colors.surface.withAlpha(0)
                          : null,
                      label: labels[i],
                      selected: selected == i,
                      onTap: () => onChanged(i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: ExcludeSemantics(
                          child: Tooltip(
                            message: labels[i],
                            child: Text(
                              labels[i],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: selected == i
                                    ? colors.primary
                                    : colors.onSurfaceVariant,
                                fontWeight: context.appFontWeight(
                                  selected == i
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 树展平在快照变更时完成，builder 只读取已准备的行。
class _DependencyAnalysisView extends ConsumerStatefulWidget {
  /// 完整或上游可解析的本地 reference，始终保留已安装版本。
  const _DependencyAnalysisView({required this.appRef});

  /// 查询键与当前选择身份一致。
  final String appRef;
  @override
  ConsumerState<_DependencyAnalysisView> createState() =>
      _DependencyAnalysisViewState();
}

/// 保留原始树方向，避免把 app children 误标为运行时。
class _DependencyAnalysisViewState
    extends ConsumerState<_DependencyAnalysisView> {
  /// 已展平的行及层级，不在 build 中递归。
  List<({LinglongDependencyNode node, List<bool> branches})> _rows = [];

  /// 切换版本后替换订阅，关闭面板释放 UI 监听。
  ProviderSubscription<LinglongAnalysisState<List<LinglongDependencyNode>>>?
  _subscription;
  @override
  void initState() {
    super.initState();
    _subscribe();
  }

  @override
  void didUpdateWidget(_DependencyAnalysisView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.appRef != widget.appRef) _subscribe();
  }

  @override
  void dispose() {
    _subscription?.close();
    super.dispose();
  }

  /// 每个快照只展平一次，保留根节点与所有扩展节点。
  void _flatten(List<LinglongDependencyNode>? nodes) {
    _rows = [];
    // 记录每层是否还有同级节点，让跨行连线在最后一个分支处停止。
    void visit(LinglongDependencyNode node, List<bool> branches) {
      _rows.add((node: node, branches: branches));
      for (var i = 0; i < node.children.length; i++) {
        visit(
          node.children[i],
          branches.length < 5
              ? [...branches, i < node.children.length - 1]
              : branches,
        );
      }
    }

    for (final node in nodes ?? const <LinglongDependencyNode>[]) {
      visit(node, const []);
    }
  }

  /// UI 订阅不触发仓库命令，只有页签动作调用 load。
  void _subscribe() {
    _subscription?.close();
    final provider = linglongAppDependenciesProvider(widget.appRef);
    _flatten(ref.read(provider).data);
    _subscription = ref.listenManual(provider, (previous, next) {
      if (previous?.data != next.data && mounted) {
        setState(() => _flatten(next.data));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(linglongAppDependenciesProvider(widget.appRef));
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      label: l10n.analysisDependencies,
      child: CustomScrollView(
        key: ValueKey(widget.appRef),
        shrinkWrap: true,
        slivers: [
          if (state.isLoading)
            SliverToBoxAdapter(
              child: Semantics(
                label: l10n.loading,
                child: const LinearProgressIndicator(),
              ),
            ),
          if (state.error != null)
            SliverToBoxAdapter(
              child: AnalysisErrorPanel(
                error: state.error!,
                onRetry: () => ref
                    .read(
                      linglongAppDependenciesProvider(widget.appRef).notifier,
                    )
                    .load(force: true),
              ),
            ),
          if (_rows.isEmpty && state.error == null)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 180,
                child: Center(
                  child: Text(
                    state.isLoading ? l10n.loading : l10n.analysisEmpty,
                  ),
                ),
              ),
            ),
          SliverList.builder(
            itemCount: _rows.length,
            itemBuilder: (context, index) {
              final row = _rows[index];
              final (icon, label) = switch (row.node.kind) {
                'base' => (
                  Icons.layers_outlined,
                  l10n.envManagementBaseEnvironment,
                ),
                'runtime' => (Icons.memory_rounded, l10n.runtime),
                'app' => (Icons.apps_rounded, l10n.analysisApplication),
                'extension' => (
                  Icons.extension_outlined,
                  l10n.analysisExtension,
                ),
                _ => (Icons.inventory_2_outlined, row.node.kind),
              };
              final isApp = row.node.kind == 'app';
              return Stack(
                children: [
                  // 连线使用逻辑起点，留出固定图标列，长包名可任意换行。
                  for (var i = 0; i < row.branches.length; i++) ...[
                    if (row.branches[i] || i == row.branches.length - 1)
                      PositionedDirectional(
                        start: 17 + i * 24.0,
                        top: 0,
                        bottom: row.branches[i] ? 0 : null,
                        height: row.branches[i] ? null : 39,
                        width: 1,
                        child: ColoredBox(color: colors.outlineVariant),
                      ),
                    if (i == row.branches.length - 1)
                      PositionedDirectional(
                        start: 17 + i * 24.0,
                        top: 38,
                        height: 1,
                        width: 18,
                        child: ColoredBox(color: colors.outlineVariant),
                      ),
                  ],
                  if (row.node.children.isNotEmpty && row.branches.length < 5)
                    PositionedDirectional(
                      start: 17 + row.branches.length * 24.0,
                      top: 56,
                      bottom: 0,
                      width: 1,
                      child: ColoredBox(color: colors.outlineVariant),
                    ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: row.branches.length * 24.0,
                      top: 20,
                      bottom: 20,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: isApp
                                ? colors.primary.withValues(alpha: .1)
                                : colors.surfaceContainerHighest,
                            borderRadius: AppRadius.mdRadius,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: ExcludeSemantics(
                              child: Icon(
                                icon,
                                size: 20,
                                color: isApp
                                    ? colors.primary
                                    : colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Tooltip(
                                message: row.node.kind,
                                child: Text(
                                  label,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                              ),
                              const SizedBox(height: 3),
                              SelectableText(
                                row.node.ref,
                                textDirection: TextDirection.ltr,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: colors.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
