/// 详情弹窗中的单模块占用。四种口径有交集，避免用堆叠图暗示可相加。
library;

import 'package:flutter/material.dart';

import '../../../core/config/theme.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../core/utils/format_utils.dart';
import '../../../domain/models/linglong_app_analysis.dart';

/// 每个模块独立展示估算值，不能把多个模块的值累加为真实磁盘占用。
class AppModuleUsage extends StatelessWidget {
  const AppModuleUsage({required this.module, super.key});

  /// 上游原始四维占用，单位统一由 FormatUtils 转换。
  final LinglongModuleUsage module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final secondary = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    // 沿用统一的数值精度和单位，仅在显示时降低单位字重与字号。
    final usage = FormatUtils.formatFileSize(module.actualSize);
    final unitStart = usage.lastIndexOf(' ');
    final details = [
      (
        Icons.inventory_2_outlined,
        l10n.analysisExclusive,
        module.exclusiveSize,
      ),
      (Icons.layers_outlined, l10n.analysisShared, module.sharedSize),
      (Icons.description_outlined, l10n.analysisLogical, module.logicalSize),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.analysisFootprint,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Tooltip(
                    message:
                        '${module.channel}:${module.id}/${module.version} · ${module.module}',
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ExcludeSemantics(
                          child: Icon(
                            Icons.view_in_ar_outlined,
                            size: 16,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            module.module,
                            style: secondary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text.rich(
              TextSpan(
                text: unitStart < 0 ? usage : usage.substring(0, unitStart),
                children: [
                  if (unitStart >= 0)
                    TextSpan(
                      text: usage.substring(unitStart),
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: context.appFontWeight(FontWeight.w500),
                        height: 1.2,
                      ),
                    ),
                ],
              ),
              // 数字与拉丁单位保持顺序，整体位置仍由阅读方向决定。
              textDirection: TextDirection.ltr,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 32,
                height: 1.2,
                fontWeight: context.appFontWeight(FontWeight.w600),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(height: 16),
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: AppRadius.mdRadius,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  for (final (index, (icon, label, size))
                      in details.indexed) ...[
                    if (index > 0) const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          ExcludeSemantics(
                            child: Icon(icon, size: 18, color: colors.primary),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              label,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: Text(
                                FormatUtils.formatFileSize(size),
                                textDirection: TextDirection.ltr,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: context.appFontWeight(
                                    FontWeight.w500,
                                  ),
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 分摊提示只出现一次，不挤占每个模块的阅读空间。
class AppAllocationNotice extends StatelessWidget {
  const AppAllocationNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: ExcludeSemantics(
              child: Icon(Icons.info_outline_rounded, color: color, size: 16),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.analysisAllocationNotice,
              style: theme.textTheme.bodySmall?.copyWith(
                color: color,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
