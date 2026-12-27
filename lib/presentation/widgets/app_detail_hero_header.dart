/// 详情页身份信息与操作入口的响应式展示。
///
/// 在页面层完成状态派生后，按头部真实可用宽度编排按钮，避免布局订阅业务状态。
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/accessibility/a11y_semantics.dart';
import '../../core/config/theme.dart';
import '../../core/i18n/l10n/app_localizations.dart';
import '../../core/utils/format_utils.dart';
import '../../domain/models/app_detail.dart';
import '../../domain/models/installed_app.dart';
import 'app_detail_secondary_actions.dart';
import 'app_icon.dart';
import 'install_button.dart';

/// 应用详情页头部操作区。
///
/// 该组件只负责详情页头部的视觉编排：应用身份信息、主操作、次级操作、
/// 分享入口和安装状态条。安装态判断、队列入队、卸载流程和快捷方式创建都由页面层完成，
/// 避免头部组件直接订阅全局 Provider 导致重建范围扩大。
class AppDetailHeroHeader extends StatelessWidget {
  /// 创建纯展示头部，所有副作用由页面层传入回调。
  const AppDetailHeroHeader({
    required this.app,
    required this.installSourceKey,
    required this.buttonState,
    required this.progress,
    required this.showInstalledActions,
    required this.onPrimaryPressed,
    required this.onCancel,
    required this.onCreateShortcut,
    required this.onUninstall,
    required this.onShare,
    this.onUpgradeDependencies,
    this.isUpgradeDependenciesEnabled = true,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.description,
    this.category,
    this.developer,
    this.tags = const [],
    this.onTagPressed,
    this.downloadSpeed,
    this.statusMessage,
    this.statusLogCopyText,
    this.isStatusFailed = false,
    super.key,
  });

  /// 当前详情页展示的应用。
  final InstalledApp app;

  /// 安装飞入下载中心动画的图标锚点。
  final GlobalKey installSourceKey;

  /// 页面层计算好的详情页主按钮状态。
  final InstallButtonState buttonState;

  /// 当前安装或更新任务进度。
  final double progress;

  /// 安装中展示的下载速度文本。
  final String? downloadSpeed;

  /// 是否展示仅已安装态可见的快捷方式和卸载入口。
  final bool showInstalledActions;

  /// 页面层提供的简短描述。
  final String? description;

  /// 与版本、大小一起展示，帮助安装前判断应用用途和来源。
  final String? category;

  /// 开发者名称取自当前商店详情，缺失时不预留空列。
  final String? developer;

  /// 页面层归一后的标签列表，保留 name + language 以支持标签搜索联动。
  final List<AppTag> tags;

  /// 标签点击回调，由页面层统一接入标签搜索路由。
  ///
  /// 为 null 时标签不可点击（保留展示），保证头部组件在没有搜索联动场景下仍可复用。
  final ValueChanged<AppTag>? onTagPressed;

  /// 安装或更新状态条展示文案。
  final String? statusMessage;

  /// 状态条复制按钮使用的下载管理安装日志。
  final String? statusLogCopyText;

  /// 状态条是否为失败态。
  final bool isStatusFailed;

  /// 主按钮点击回调。
  final VoidCallback onPrimaryPressed;

  /// 安装或排队取消回调。
  final VoidCallback onCancel;

  /// 创建桌面快捷方式回调。
  final VoidCallback onCreateShortcut;

  /// 卸载回调。
  final VoidCallback onUninstall;

  /// 分享回调。
  final VoidCallback onShare;

  /// 仅更新依赖回调；低版 CLI 不支持时为 null（隐藏三点菜单入口）。
  final VoidCallback? onUpgradeDependencies;

  /// 当前是否允许触发「仅更新依赖」。
  final bool isUpgradeDependenciesEnabled;

  /// 当前应用是否已被本地收藏（#40）。
  final bool isFavorite;

  /// 收藏/取消收藏回调；为 null 时不展示收藏图标按钮。
  final VoidCallback? onToggleFavorite;

  /// 安装飞行动画锚点沿用原有图标尺寸。
  static const double _iconSize = 96;

  /// 图标和身份信息的横向间距。
  static const double _iconInfoSpacing = 20;

  /// 信息与操作区之间的留白，防止文字紧贴主按钮。
  static const double _infoActionSpacing = 24;

  /// 信息区至少保留可阅读宽度；应用名字号较大，允许继续使用两行省略。
  static const double _minInfoWidth = 264;

  /// 覆盖 hero 主按钮的 184px 最大宽度，避免不同任务状态改变换行条件。
  static const double _minActionWidth = 184;

  /// 在头部内边距扣除后计算空间预算，不依赖窗口或侧栏的固定断点。
  @override
  Widget build(BuildContext context) {
    return Padding(
      key: const Key('app-detail-hero-header'),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 4),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // 只计算常量空间预算，不测量整棵子树。字体缩放增加信息区预算，
          // 操作区默认紧凑占位，悬浮展开时最多使用信息区之外的剩余空间。
          final bodyFontSize =
              Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14;
          final infoScale =
              MediaQuery.textScalerOf(context).scale(bodyFontSize) /
              bodyFontSize;
          final maxActionWidth =
              constraints.maxWidth -
              _iconSize -
              _iconInfoSpacing -
              _minInfoWidth * infoScale -
              _infoActionSpacing;
          final useWideLayout = maxActionWidth >= _minActionWidth;
          final headerBody = useWideLayout
              ? _buildWideLayout(context, maxActionWidth: maxActionWidth)
              : _buildCompactLayout(context);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              headerBody,
              const SizedBox(height: 20),
              _AppFacts(app: app, category: category, developer: developer),
              if (_hasStatusMessage) ...[
                const SizedBox(height: 16),
                _buildStatusBar(context),
              ],
            ],
          );
        },
      ),
    );
  }

  /// 是否存在需要展示的状态条文案。
  bool get _hasStatusMessage => statusMessage?.isNotEmpty == true;

  /// 将主操作保持在行尾，操作区按内容占位并限制悬浮展开的最大宽度。
  Widget _buildWideLayout(
    BuildContext context, {
    required double maxActionWidth,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildIcon(),
        const SizedBox(width: _iconInfoSpacing),
        Expanded(child: _buildInfo(context)),
        const SizedBox(width: _infoActionSpacing),
        ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: _minActionWidth,
            maxWidth: maxActionWidth,
          ),
          child: _buildActionPanel(context),
        ),
      ],
    );
  }

  /// 剩余宽度不足以容纳主操作和可阅读信息时，将整个操作区移到下方。
  Widget _buildCompactLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIcon(),
            const SizedBox(width: 16),
            Expanded(child: _buildInfo(context)),
          ],
        ),
        const SizedBox(height: 16),
        _buildActionPanel(context, alignEnd: false),
      ],
    );
  }

  /// 构建作为安装动画源点的应用图标。
  Widget _buildIcon() {
    return SizedBox(
      key: installSourceKey,
      width: _iconSize,
      height: _iconSize,
      child: AppIcon(
        iconUrl: app.icon,
        size: _iconSize,
        borderRadius: 16,
        appName: app.name,
      ),
    );
  }

  /// 构建应用身份信息。
  Widget _buildInfo(BuildContext context) {
    final theme = Theme.of(context);
    final trimmedDescription = (description ?? app.description)?.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          app.name,
          style: theme.textTheme.headlineLarge?.copyWith(
            fontWeight: context.appFontWeight(FontWeight.w700),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (trimmedDescription != null && trimmedDescription.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            trimmedDescription,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        if (tags.isNotEmpty) ...[
          const SizedBox(height: 10),
          _buildTags(context),
        ],
      ],
    );
  }

  /// 构建应用标签。
  ///
  /// 标签背景使用 Material 绘制，确保鼠标和键盘反馈都沿胶囊轮廓显示。
  /// 点击时透传完整 name+language 身份，由页面层统一接入标签搜索路由。
  Widget _buildTags(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final canPress = onTagPressed != null;

    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: tags
          .map(
            (tag) => Material(
              color: theme.colorScheme.primaryContainer,
              shape: const StadiumBorder(),
              child: A11yButton(
                customBorder: const StadiumBorder(),
                semanticsLabel: l10n.a11ySearchByTag(tag.name),
                enabled: canPress,
                onTap: () => onTagPressed?.call(tag),
                child: Container(
                  key: ValueKey('app-detail-tag-${tag.name}-${tag.language}'),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  child: Text(
                    tag.name,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(growable: false),
    );
  }

  /// 构建行尾或换行后的操作面板，次级操作沿用同一方向感知对齐方式。
  Widget _buildActionPanel(BuildContext context, {bool alignEnd = true}) {
    final crossAxisAlignment = alignEnd
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;

    return Column(
      key: const Key('app-detail-hero-action-panel'),
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onToggleFavorite != null) ...[
              _buildFavoriteButton(context),
              const SizedBox(width: 8),
            ],
            KeyedSubtree(
              key: const Key('app-detail-hero-primary-action'),
              child: InstallButton(
                appName: app.name,
                state: buttonState,
                progress: progress,
                downloadSpeed: downloadSpeed,
                onPressed: onPrimaryPressed,
                onCancel: onCancel,
                size: ButtonSize.hero,
              ),
            ),
          ],
        ),
        if (showInstalledActions) ...[
          const SizedBox(height: 8),
          AppDetailSecondaryActions(
            isVisible: showInstalledActions,
            alignment: alignEnd ? WrapAlignment.end : WrapAlignment.start,
            onCreateShortcut: onCreateShortcut,
            onUninstall: onUninstall,
            onShare: onShare,
            onUpgradeDependencies: onUpgradeDependencies,
            isUpgradeDependenciesEnabled: isUpgradeDependenciesEnabled,
          ),
        ],
      ],
    );
  }

  /// 构建详情页头部的本地收藏切换按钮（未安装与已安装态均可用，#40）。
  Widget _buildFavoriteButton(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final label = isFavorite ? l10n.favoriteRemove : l10n.favoriteAdd;
    return A11yIconButton(
      key: const Key('app_detail_favorite_button'),
      icon: Icon(
        isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
        size: 22,
        color: isFavorite ? colorScheme.primary : colorScheme.onSurfaceVariant,
      ),
      tooltip: label,
      semanticsLabel: label,
      onTap: onToggleFavorite!,
    );
  }

  /// 构建安装或更新状态条。
  Widget _buildStatusBar(BuildContext context) {
    final theme = Theme.of(context);
    final statusText = statusMessage ?? '';
    final trimmedLogCopyText = statusLogCopyText?.trim();
    final logCopyText =
        trimmedLogCopyText != null && trimmedLogCopyText.isNotEmpty
        ? trimmedLogCopyText
        : null;
    final borderColor = isStatusFailed
        ? theme.colorScheme.error.withValues(alpha: 0.45)
        : theme.colorScheme.primary.withValues(alpha: 0.22);
    final backgroundColor = isStatusFailed
        ? theme.colorScheme.errorContainer.withValues(alpha: 0.28)
        : theme.colorScheme.primaryContainer.withValues(alpha: 0.22);

    return Container(
      key: const Key('app-detail-hero-status-bar'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: isStatusFailed
          ? _buildFailedStatusContent(context, statusText, logCopyText)
          : _buildNormalStatusContent(context, statusText, logCopyText),
    );
  }

  /// 构建普通安装状态条内容。
  Widget _buildNormalStatusContent(
    BuildContext context,
    String statusText,
    String? logCopyText,
  ) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ExcludeSemantics(
          child: Icon(
            Icons.info_outline_rounded,
            size: 18,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Tooltip(
            message: statusText,
            child: Text(
              statusText,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        if (logCopyText != null) ...[
          const SizedBox(width: 8),
          _buildStatusCopyButton(context, logCopyText),
        ],
      ],
    );
  }

  /// 构建失败安装状态条内容。
  Widget _buildFailedStatusContent(
    BuildContext context,
    String statusText,
    String? logCopyText,
  ) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(
              child: Icon(
                Icons.error_outline_rounded,
                size: 18,
                color: theme.colorScheme.error,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Tooltip(
                message: statusText,
                child: Text(
                  statusText,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
            ),
          ],
        ),
        if (logCopyText != null) ...[
          const SizedBox(height: 6),
          Align(
            // 复制按钮随文本方向镜像（RTL 下靠左）
            alignment: AlignmentDirectional.centerEnd,
            child: _buildStatusCopyButton(context, logCopyText),
          ),
        ],
      ],
    );
  }

  /// 构建状态条安装日志复制按钮。
  ///
  /// 只复制下载管理记录中的完整日志，不回退到状态文案或失败摘要。
  Widget _buildStatusCopyButton(BuildContext context, String logCopyText) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final label = l10n.copyLog;

    return Semantics(
      label: label,
      button: true,
      child: Tooltip(
        message: label,
        child: TextButton(
          onPressed: () {
            Clipboard.setData(ClipboardData(text: logCopyText));
          },
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.primary,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}

/// 将安装前最常用的信息集中呈现，窄窗口和大字体下分行，避免截断版本号。
class _AppFacts extends StatelessWidget {
  const _AppFacts({
    required this.app,
    required this.category,
    required this.developer,
  });

  /// 版本和体积跟随详情中的待安装包。
  final InstalledApp app;

  /// 分类和开发者均为仓库可选字段。
  final String? category;
  final String? developer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final size = FormatUtils.formatFileSizeValue(app.size);
    final facts = <(IconData, String, String?)>[
      (Icons.layers_outlined, l10n.version, app.version),
      if (size != '--') (Icons.data_usage_rounded, l10n.size, size),
      (Icons.grid_view_rounded, l10n.categoryLabel, category),
      (Icons.person_outline_rounded, l10n.developer, developer),
      (Icons.memory_rounded, l10n.architecture, app.arch),
    ]..removeWhere((fact) => fact.$3?.trim().isNotEmpty != true);
    if (facts.isEmpty) return const SizedBox.shrink();

    return Material(
      color: colors.surfaceContainerLow,
      borderRadius: AppRadius.mdRadius,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // 按实际字号为一组数据留出空间，尾行也均分，不留下孤立的空格。
            final capacity =
                (constraints.maxWidth /
                        MediaQuery.textScalerOf(context).scale(144))
                    .floor()
                    .clamp(1, facts.length);
            final rows = (facts.length / capacity).ceil();
            final columns = (facts.length / rows).ceil();
            return Column(
              children: [
                for (var start = 0; start < facts.length; start += columns) ...[
                  if (start > 0) const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final (index, fact)
                          in facts.skip(start).take(columns).indexed) ...[
                        if (index > 0)
                          SizedBox(
                            height: 32,
                            child: VerticalDivider(
                              width: 1,
                              color: colors.outlineVariant,
                            ),
                          ),
                        Expanded(
                          child: _fact(context, fact.$1, fact.$2, fact.$3!),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  /// 概览标题允许换行，数值沿各自列的中心线对齐。
  Widget _fact(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ExcludeSemantics(child: Icon(icon, size: 16, color: muted)),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            value,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall,
          ),
        ],
      ),
    );
  }
}
