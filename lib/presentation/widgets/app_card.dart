import 'package:flutter/material.dart';
import 'package:flutter_desktop_context_menu/flutter_desktop_context_menu.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/accessibility/accessibility.dart';
import '../../core/config/theme.dart';
import '../../core/i18n/l10n/app_localizations.dart';
import '../../application/providers/favorite_apps_provider.dart';
import '../../core/utils/app_notification_helpers.dart';
import '../../domain/models/install_task.dart';
import '../../domain/models/installed_app.dart';
import 'app_anchored_menu.dart';
import 'app_icon.dart';
import 'install_button.dart';

enum AppCardType { default_, recommend, list, grid }

/// 列表卡片的更多菜单动作。
class AppCardMenuAction {
  const AppCardMenuAction({
    required this.value,
    required this.label,
    required this.icon,
    required this.onSelected,
  });

  final String value;
  final String label;
  final IconData icon;
  final VoidCallback onSelected;
}

/// 通用应用卡片。
///
/// 页面层负责聚合状态并传入轻量 props，这里只负责展示与交互分发。
class AppCard extends StatefulWidget {
  const AppCard({
    required this.appId,
    required this.name,
    required this.buttonState,
    super.key,
    this.description,
    this.iconUrl,
    this.progress = 0.0,
    this.isInstalling = false,
    this.rank,
    this.uploadTime, // 上架时间文本（新增）
    this.downloadCountText, // 下载量文本（新增）
    this.type = AppCardType.default_,
    this.isLoading = false,
    this.onTap,
    this.onPrimaryPressed,
    this.menuActions = const [],
  });

  const AppCard.skeleton({super.key, this.type = AppCardType.default_})
    : appId = '',
      name = '',
      description = null,
      iconUrl = null,
      buttonState = InstallButtonState.notInstalled,
      progress = 0.0,
      isInstalling = false,
      rank = null,
      uploadTime = null,
      downloadCountText = null,
      isLoading = true,
      onTap = null,
      onPrimaryPressed = null,
      menuActions = const [];

  final String appId;
  final String name;
  final String? description;
  final String? iconUrl;
  final InstallButtonState buttonState;
  final double progress;
  final bool isInstalling;
  final int? rank;
  final String? uploadTime; // 上架时间（相对时间或完整日期）
  final String? downloadCountText; // 下载量文本（如"下载 1,234次")
  final AppCardType type;
  final bool isLoading;
  final VoidCallback? onTap;
  final void Function(GlobalKey sourceIconKey)? onPrimaryPressed;
  final List<AppCardMenuAction> menuActions;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _isHovered = false;
  // 安装飞行动画需要从真实图标位置起飞，因此卡片内部保留图标锚点。
  final GlobalKey _iconKey = GlobalKey(debugLabel: 'app-card-icon');

  void _handlePrimaryPressed() {
    widget.onPrimaryPressed?.call(_iconKey);
  }

  /// 右键唤起原生上下文菜单（按需读取收藏状态，避免为每张卡片增加常驻订阅，#40）。
  Future<void> _showContextMenu(Offset position) async {
    if (widget.appId.trim().isEmpty) {
      return;
    }
    ProviderContainer? container;
    try {
      container = ProviderScope.containerOf(context, listen: false);
    } catch (_) {
      return;
    }
    final isFavorite = container.read(isFavoriteAppProvider(widget.appId));
    final l10n = AppLocalizations.of(context)!;
    final menu = Menu(
      items: [
        MenuItem(
          label: isFavorite ? l10n.favoriteRemove : l10n.favoriteAdd,
          onClick: (_) async {
            final result = await container!
                .read(favoriteAppsProvider.notifier)
                .toggleFavorite(
                  InstalledApp(
                    appId: widget.appId,
                    name: widget.name,
                    version: '',
                    description: widget.description,
                    icon: widget.iconUrl,
                  ),
                );
            if (!mounted) return;
            final currentL10n = AppLocalizations.of(context)!;
            switch (result) {
              case FavoriteToggleResult.added:
                showAppNotification(
                  context,
                  currentL10n.favoriteAddedMessage(widget.name),
                );
              case FavoriteToggleResult.removed:
                showAppNotification(
                  context,
                  currentL10n.favoriteRemovedMessage(widget.name),
                );
              case FavoriteToggleResult.failed:
                showAppError(context, currentL10n.favoriteSaveFailed);
            }
          },
        ),
      ],
    );
    await popUpContextMenu(
      menu,
      position: position + const Offset(4, 4),
      placement: Placement.bottomRight,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return _buildSkeletonCard(context);
    }

    final l10n = AppLocalizations.of(context)!;
    if (widget.type == AppCardType.grid) {
      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onSecondaryTapUp: (details) =>
            _showContextMenu(details.globalPosition),
        child: _buildGridCard(context, l10n),
      );
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardRadius = AppRadius.mdRadius;
    // hover 边框是品牌蓝的半透明弱高亮，按 docs/48 §7.6 改为对
    // scheme.primary 做同样的透明度运算，随系统强调色流动。
    final cardBorderColor = _isHovered
        ? Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: isDark ? 0.34 : 0.18)
        : context.appColors.cardBorder;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onSecondaryTapUp: (details) => _showContextMenu(details.globalPosition),
      child: MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      // 不向 A11yCard 重复传 onTap，由内层单层 InkWell 统一承接点击与圆角水波，
      // 并以轻量 DecoratedBox 替代每卡常驻 AnimationController 的 AnimatedContainer。
      child: A11yCard(
        semanticsLabel: l10n.a11yAppCard(
          widget.name,
          '', // version 信息在卡片中不展示
          _resolveStatusText(l10n, widget.buttonState),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: cardRadius,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.appColors.cardBackground,
                borderRadius: cardRadius,
                border: Border.all(color: cardBorderColor),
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
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Row(
                  children: [
                    if (widget.rank != null) ...[
                      ExcludeSemantics(child: _RankBadge(rank: widget.rank!)),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    ExcludeSemantics(
                      child: SizedBox(
                        key: _iconKey,
                        width: 48,
                        height: 48,
                        child: AppIcon(
                          iconUrl: widget.iconUrl,
                          size: 48,
                          borderRadius: 8,
                          appName: widget.name,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(child: _buildInfo(context)),
                    const SizedBox(width: AppSpacing.sm),
                    _buildPrimaryButton(context),
                    if (widget.menuActions.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      _buildOverflowMenu(),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }

  /// 全部应用以图标和标题定位，分隔线从文字起点延伸，保留列间留白。
  Widget _buildGridCard(BuildContext context, AppLocalizations l10n) {
    final description = widget.description?.trim() ?? '';
    const iconSize = 52.0;
    const inset = AppSpacing.sm;
    return Material(
      type: MaterialType.transparency,
      child: A11yCard(
        semanticsLabel: l10n.a11yAppCard(
          widget.name,
          '',
          _resolveStatusText(l10n, widget.buttonState),
        ),
        onTap: widget.onTap,
        customBorder: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
        child: Stack(
          alignment: AlignmentDirectional.centerStart,
          children: [
            PositionedDirectional(
              start: inset + iconSize + AppSpacing.md,
              end: inset,
              bottom: 0,
              child: Divider(height: 1, color: context.appColors.divider),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: inset),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: AppIcon(
                      key: _iconKey,
                      iconUrl: widget.iconUrl,
                      size: iconSize,
                      borderRadius: 10,
                      appName: widget.name,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Tooltip(
                      message: [
                        widget.name,
                        if (description.isNotEmpty) description,
                      ].join('\n'),
                      excludeFromSemantics: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.appTextStyles.body.copyWith(
                              fontWeight: context.appFontWeight(
                                FontWeight.w500,
                              ),
                              color: context.appColors.textPrimary,
                            ),
                          ),
                          if (description.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.appTextStyles.caption.copyWith(
                                color: context.appColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  // 长译名和安装进度不能把应用标题挤出网格。
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 108),
                    child: _buildPrimaryButton(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 安装按钮用浅底，更新保留强调色；同一列的常用操作保持一致的宽度。
  Widget _buildGridAction(
    BuildContext context,
    String label,
    String semanticsLabel,
    bool enabled,
  ) {
    final colors = Theme.of(context).colorScheme;
    final installing = widget.buttonState == InstallButtonState.installing;
    final update = widget.buttonState == InstallButtonState.update;
    final open =
        widget.buttonState == InstallButtonState.open ||
        widget.buttonState == InstallButtonState.installed;
    // 品牌回退色在深色背景上偏暗，向文字色混入少量亮度以保持小字号可读。
    final accent = Color.lerp(
      colors.primary,
      colors.onSurface,
      colors.brightness == Brightness.dark ? .42 : .18,
    )!;
    final foreground = update
        ? colors.onPrimary
        : open
        ? colors.onSurface
        : accent;
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Material(
        color: update ? colors.primary : colors.surfaceContainerHighest,
        shape: const StadiumBorder(),
        child: A11yButton(
          semanticsLabel: semanticsLabel,
          semanticsValue: installing ? label : null,
          enabled: enabled,
          onTap: _handlePrimaryPressed,
          customBorder: const StadiumBorder(),
          child: ExcludeSemantics(
            child: Container(
              constraints: const BoxConstraints(minWidth: 60, minHeight: 30),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (installing) ...[
                    SizedBox.square(
                      dimension: 14,
                      child: CircularProgressIndicator(
                        value: widget.progress > 0 ? widget.progress : null,
                        strokeWidth: 2,
                        color: foreground,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.appTextStyles.bodyMedium.copyWith(
                        letterSpacing: 0,
                        color: foreground,
                        fontWeight: context.appFontWeight(FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonCard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = isDark ? Colors.grey[800]! : Colors.grey[300]!;
    final highlightColor = isDark ? Colors.grey[700]! : Colors.grey[100]!;

    return Semantics(
      label: l10n.loading,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Shimmer.fromColors(
            baseColor: baseColor,
            highlightColor: highlightColor,
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: baseColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 14,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: baseColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: 12,
                        width: 160,
                        decoration: BoxDecoration(
                          color: baseColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 56,
                  height: 28,
                  decoration: BoxDecoration(
                    color: baseColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          widget.name,
          style: TextStyle(
            // 卡片标题：16px ，桌面端主可读层级
            fontSize: 16,
            fontWeight: context.appFontWeight(FontWeight.w500),
            color: context.appColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          widget.description ?? '',
          // 卡片描述：14px 常规说明文字
          style: TextStyle(fontSize: 14, color: context.appColors.textTertiary),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // 上架时间/下载量展示（仅在排行榜页面使用）
        if (widget.uploadTime != null || widget.downloadCountText != null) ...[
          const SizedBox(height: 2),
          if (widget.uploadTime != null)
            Semantics(
              label: widget.uploadTime!,
              child: Text(
                widget.uploadTime!,
                style: TextStyle(
                  fontSize: 12,
                  color: context.appColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          if (widget.downloadCountText != null)
            Semantics(
              label: widget.downloadCountText!,
              child: Text(
                widget.downloadCountText!,
                style: TextStyle(
                  fontSize: 12,
                  color: context.appColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ],
    );
  }

  Widget _buildPrimaryButton(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isLoading = widget.buttonState == InstallButtonState.installing;
    final isPending = widget.buttonState == InstallButtonState.pending;
    final label = _resolveLabel(l10n, widget.buttonState, isLoading);
    final hasPrimaryAction = widget.onPrimaryPressed != null;
    final isPrimaryEnabled = !isLoading && !isPending && hasPrimaryAction;

    // 构建语义标签
    final semanticsLabel = switch (widget.buttonState) {
      InstallButtonState.notInstalled => l10n.a11yInstallApp(widget.name),
      InstallButtonState.update => l10n.a11yUpdateApp(widget.name),
      InstallButtonState.installed => l10n.a11yOpenApp(widget.name),
      InstallButtonState.open => l10n.a11yOpenApp(widget.name),
      InstallButtonState.installing => l10n.installing,
      InstallButtonState.pending => l10n.waitingForInstall,
      InstallButtonState.uninstall => l10n.a11yUninstallApp(widget.name),
    };

    if (widget.type == AppCardType.grid) {
      return _buildGridAction(context, label, semanticsLabel, isPrimaryEnabled);
    }

    if (widget.buttonState == InstallButtonState.open ||
        widget.buttonState == InstallButtonState.installed) {
      return A11yButton(
        semanticsLabel: semanticsLabel,
        onTap: _handlePrimaryPressed,
        enabled: isPrimaryEnabled,
        wrapWithInkWell: false,
        child: SizedBox(
          height: 28,
          child: OutlinedButton(
            onPressed: isPrimaryEnabled ? _handlePrimaryPressed : null,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(56, 28),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              backgroundColor: context.appColors.openButtonBackground,
              foregroundColor: context.appColors.openButtonText,
              side: BorderSide(color: context.appColors.openButtonBorder),
              shape: const StadiumBorder(),
            ),
            child: Text(label),
          ),
        ),
      );
    }

    return A11yButton(
      semanticsLabel: semanticsLabel,
      onTap: _handlePrimaryPressed,
      enabled: isPrimaryEnabled,
      wrapWithInkWell: false,
      child: SizedBox(
        height: 28,
        child: FilledButton(
          onPressed: isPrimaryEnabled ? _handlePrimaryPressed : null,
          style: FilledButton.styleFrom(
            minimumSize: const Size(56, 28),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
            shape: const StadiumBorder(),
            // 主按钮强调色迁移到 scheme.primary/onPrimary 配对；回退路径
            // onPrimary 固定为纯白，前景外观不变（docs/48 §7.5）。
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            disabledBackgroundColor: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.65),
            disabledForegroundColor: Theme.of(context).colorScheme.onPrimary,
          ),
          child: isLoading
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ExcludeSemantics(
                      child: SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                          value: widget.progress > 0 ? widget.progress : null,
                          strokeWidth: 2,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(label),
                  ],
                )
              : Text(label),
        ),
      ),
    );
  }

  Widget _buildOverflowMenu() {
    final l10n = AppLocalizations.of(context)!;
    return AppAnchoredMenuButton<String>(
      tooltip: l10n.moreActions,
      semanticsLabel: l10n.moreActions,
      onSelected: (value) {
        for (final action in widget.menuActions) {
          if (action.value == value) {
            action.onSelected();
            return;
          }
        }
      },
      entries: widget.menuActions
          .map(
            (action) => AppAnchoredMenuItem<String>(
              value: action.value,
              label: action.label,
              icon: action.icon,
            ),
          )
          .toList(),
    );
  }

  String _resolveLabel(
    AppLocalizations l10n,
    InstallButtonState state,
    bool isLoading,
  ) {
    if (isLoading) {
      final progressTask = InstallTask(
        id: 'app-card-progress',
        appId: widget.appId,
        appName: widget.name,
        progress: widget.progress,
        createdAt: 0,
      );
      final progressPercent = progressTask.progressPercentLabel;
      return progressTask.progressValue > 0
          ? progressPercent
          : (l10n.installing);
    }

    return switch (state) {
      InstallButtonState.notInstalled => l10n.install,
      InstallButtonState.update => l10n.update_action,
      InstallButtonState.installed => l10n.open,
      InstallButtonState.open => l10n.open,
      InstallButtonState.installing => l10n.installing,
      InstallButtonState.pending => l10n.waitingForInstall,
      InstallButtonState.uninstall => l10n.uninstall,
    };
  }

  /// 解析按钮状态对应的无障碍状态文本。
  String _resolveStatusText(AppLocalizations l10n, InstallButtonState state) {
    return switch (state) {
      InstallButtonState.notInstalled => l10n.a11yStatusNotInstalled,
      InstallButtonState.installing ||
      InstallButtonState.pending => l10n.installing,
      InstallButtonState.installed => l10n.a11yStatusInstalled,
      InstallButtonState.update => l10n.a11yStatusUpdatable,
      InstallButtonState.open => l10n.a11yStatusInstalled,
      InstallButtonState.uninstall => l10n.a11yStatusNotInstalled,
    };
  }
}

class _RankBadge extends StatelessWidget {
  const _RankBadge({required this.rank});

  final int rank;

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor) = switch (rank) {
      1 => (const Color(0xFFFFD700), Colors.white),
      2 => (const Color(0xFFC0C0C0), Colors.white),
      3 => (const Color(0xFFCD7F32), Colors.white),
      _ => (
        context.appColors.surfaceContainerHighest,
        context.appColors.textTertiary,
      ),
    };

    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppRadius.xsRadius,
      ),
      child: Center(
        child: Text(
          '$rank',
          style: TextStyle(
            fontSize: 12,
            fontWeight: context.appFontWeight(FontWeight.w600),
            color: textColor,
          ),
        ),
      ),
    );
  }
}
