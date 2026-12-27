/// 应用详情页的稳定内容区域。
///
/// 该文件承载描述、应用信息和加载错误展示，只接收 Domain 模型和回调，
/// 不读取 Riverpod，也不执行安装、卸载或网络副作用。
library;

import 'package:flutter/material.dart';

import '../../../core/config/theme.dart';
import '../../../core/accessibility/accessibility.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../domain/models/app_detail.dart';
import '../../../domain/models/installed_app.dart';
import '../../widgets/app_detail_info_section.dart';

/// 判断描述文本是否真实超过折叠行数。
bool shouldShowDescriptionExpandButton({
  required String text,
  required double maxWidth,
  required TextStyle? style,
  required TextDirection textDirection,
  int maxLines = 3,
  TextScaler textScaler = TextScaler.noScaling,
}) {
  if (text.trim().isEmpty || maxWidth <= 0) {
    return false;
  }

  final textPainter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: textDirection,
    maxLines: maxLines,
    textScaler: textScaler,
  );
  try {
    textPainter.layout(maxWidth: maxWidth);
    return textPainter.didExceedMaxLines;
  } finally {
    // 立即释放底层原生 Skia Paragraph 资源，避免等待 Finalizer GC。
    textPainter.dispose();
  }
}

/// 展示应用长描述并按真实文本行数提供展开入口。
class AppDetailDescriptionSection extends StatelessWidget {
  /// 创建描述区域。
  const AppDetailDescriptionSection({
    required this.app,
    required this.detail,
    required this.isExpanded,
    required this.onToggleExpanded,
    super.key,
  });

  /// 当前应用基础信息。
  final InstalledApp app;

  /// 详情接口的扩展信息。
  final AppDetail? detail;

  /// 当前是否展开完整描述。
  final bool isExpanded;

  /// 切换描述折叠状态的回调。
  final VoidCallback onToggleExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    // 清理导入时尾部的换行，正文内部的段落仍然保留。
    final description =
        [detail?.detailDescription, detail?.description, app.description]
            .whereType<String>()
            .map(
              (text) => text
                  .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
                  .trim(),
            )
            .firstWhere(
              (text) => text.isNotEmpty,
              orElse: () => l10n.noDescription,
            );
    final bodyStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.7);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final shouldShowExpandButton = shouldShowDescriptionExpandButton(
            text: description,
            maxWidth: constraints.maxWidth,
            style: bodyStyle,
            textScaler: MediaQuery.textScalerOf(context),
            textDirection: Directionality.of(context),
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appIntroduction,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: context.appFontWeight(FontWeight.w700),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: bodyStyle,
                maxLines: isExpanded ? null : 3,
                overflow: isExpanded
                    ? TextOverflow.clip
                    : TextOverflow.ellipsis,
              ),
              if (shouldShowExpandButton) ...[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: onToggleExpanded,
                  child: Text(isExpanded ? (l10n.collapse) : (l10n.expandAll)),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// 展示应用包标识、仓库、运行时和许可证。
class AppDetailMetadataSection extends StatelessWidget {
  /// 创建应用信息区域。
  const AppDetailMetadataSection({
    required this.app,
    required this.detail,
    this.onShowAnalysis,
    super.key,
  });

  /// 当前应用基础信息。
  final InstalledApp app;

  /// 详情接口的扩展信息。
  final AppDetail? detail;

  /// 只有能力满足且存在本地安装身份时提供分析入口。
  final VoidCallback? onShowAnalysis;

  @override
  Widget build(BuildContext context) {
    // 版本、大小、分类、开发者与架构已在头部展示，技术字段保留完整标识。
    final l10n = AppLocalizations.of(context)!;
    final entries = <AppDetailInfoEntry>[
      AppDetailInfoEntry(
        label: l10n.packageName,
        value: app.appId,
        span: AppDetailInfoSpan.full,
        isCopyable: true,
      ),
      if (app.repoName?.isNotEmpty == true)
        AppDetailInfoEntry(label: l10n.repoSource, value: app.repoName!),
      if (app.channel?.isNotEmpty == true)
        AppDetailInfoEntry(label: l10n.channelLabel, value: app.channel!),
      if (app.kind?.isNotEmpty == true)
        AppDetailInfoEntry(label: l10n.appType, value: app.kind!),
      if (app.runtime != null)
        AppDetailInfoEntry(
          label: l10n.runtime,
          value: app.runtime!,
          span: AppDetailInfoSpan.full,
          isCopyable: true,
        ),
      if (detail?.license != null)
        AppDetailInfoEntry(
          label: l10n.license,
          value: detail!.license!,
          span: AppDetailInfoSpan.full,
        ),
      if (detail?.homePage != null)
        AppDetailInfoEntry(
          label: l10n.homepage,
          value: detail!.homePage!,
          span: AppDetailInfoSpan.full,
        ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.appInfo,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: context.appFontWeight(FontWeight.w700),
            ),
          ),
          const SizedBox(height: 12),
          AppDetailInfoSection(entries: entries),
          if (onShowAnalysis != null)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: _AnalysisEntry(onTap: onShowAnalysis!),
            ),
        ],
      ),
    );
  }
}

/// 展示详情首次加载失败状态和重试入口。
class AppDetailErrorView extends StatelessWidget {
  /// 创建详情错误视图。
  const AppDetailErrorView({
    required this.error,
    required this.onRetry,
    super.key,
  });

  /// 原始错误摘要。
  final String error;

  /// 重新加载详情的回调。
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.loadFailed,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(AppLocalizations.of(context)!.retry),
            ),
          ],
        ),
      ),
    );
  }
}

/// 与上方的商店元数据分开，明确分析针对本机已安装版本。
class _AnalysisEntry extends StatelessWidget {
  const _AnalysisEntry({required this.onTap});

  /// 沿用详情页已有的能力检查和本地实例选择。
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Material(
      color: colors.surfaceContainerLow,
      borderRadius: AppRadius.mdRadius,
      clipBehavior: Clip.antiAlias,
      child: A11yButton(
        semanticsLabel: l10n.a11yAnalysisApp,
        semanticsValue: l10n.analysisEntryHint,
        onTap: onTap,
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.donut_small_rounded,
                  size: 24,
                  color: colors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.analysisApp, style: theme.textTheme.titleSmall),
                      const SizedBox(height: 2),
                      Text(
                        l10n.analysisEntryHint,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
