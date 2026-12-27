/// 详情页桌面截图画廊。缩略图按窗口宽度排版，预览仍由原灯箱负责。
library;

import 'package:flutter/material.dart';

import '../../../core/accessibility/accessibility.dart';
import '../../../core/config/theme.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../domain/models/app_detail.dart';

/// 解码上限只随屏幕倍率变化，拖动窗口时复用同一张缩略图。
/// 等比缩放避免把宽屏或竖屏截图拉伸，退出时使用相同键精确释放。
ResizeImage detailScreenshotThumbnail(String url, double devicePixelRatio) {
  final scale = devicePixelRatio.clamp(1.0, 2.0);
  return ResizeImage(
    NetworkImage(url),
    width: (416 * scale).round(),
    height: (260 * scale).round(),
    policy: ResizeImagePolicy.fit,
  );
}

/// 仅清理详情页的缩略图，不影响灯箱或应用图标。
void evictDetailScreenshotThumbnails(
  Iterable<String> urls, {
  required double devicePixelRatio,
}) {
  for (final url in urls) {
    if (url.isNotEmpty) {
      detailScreenshotThumbnail(url, devicePixelRatio).evict();
    }
  }
}

/// 展示应用截图，普通鼠标也可以逐张翻看。
class AppDetailScreenshotsSection extends StatefulWidget {
  const AppDetailScreenshotsSection({
    required this.screenshots,
    required this.onOpenPreview,
    super.key,
  });

  /// 顺序与灯箱的原图列表一致。
  final List<AppScreenshot> screenshots;

  /// 使用原始索引打开灯箱，避免翻页后打开错误图片。
  final ValueChanged<int> onOpenPreview;

  @override
  State<AppDetailScreenshotsSection> createState() =>
      _AppDetailScreenshotsSectionState();
}

class _AppDetailScreenshotsSectionState
    extends State<AppDetailScreenshotsSection> {
  /// 间距也计入每次翻页的步长。
  static const _gap = 14.0;
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.screenshots.length;
    if (count == 0) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Semantics(
      label: l10n.a11yScreenshotArea,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // 正常桌面三列，小窗口逐级减列，单图限制高度以免挤走正文。
            final capacity = switch (constraints.maxWidth) {
              >= 800 => 3,
              >= 520 => 2,
              _ => 1,
            };
            final columns = capacity.clamp(1, count);
            final width = (constraints.maxWidth + _gap) / columns - _gap;
            final frameWidth = count == 1 ? width.clamp(0.0, 540.0) : width;
            final step = frameWidth + _gap;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.screenShots,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: context.appFontWeight(FontWeight.w700),
                        ),
                      ),
                    ),
                    if (count > columns)
                      _navigation(context, step, count - columns),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: frameWidth * 9 / 16,
                  child: ListView.separated(
                    controller: _controller,
                    scrollDirection: Axis.horizontal,
                    itemCount: count,
                    separatorBuilder: (_, _) => const SizedBox(width: _gap),
                    itemBuilder: (context, index) => SizedBox(
                      width: frameWidth,
                      child: _thumbnail(context, index),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// 翻页对齐到最近的完整缩略图，支持触控板滚到半张后接着操作。
  Widget _navigation(BuildContext context, double step, int last) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final offset = _controller.hasClients ? _controller.offset : 0.0;
        Widget arrow(bool forward) {
          final enabled = forward ? offset < step * last - 0.5 : offset > 0.5;
          final label = forward ? l10n.a11yNext : l10n.a11yPrevious;
          return SizedBox.square(
            dimension: 32,
            child: A11yIconButton(
              enabled: enabled,
              semanticsLabel: label,
              tooltip: label,
              iconSize: 24,
              icon: Icon(
                forward
                    ? Icons.chevron_right_rounded
                    : Icons.chevron_left_rounded,
                color: enabled
                    ? colors.primary
                    : colors.onSurface.withValues(alpha: 0.36),
                size: 24,
              ),
              onTap: () {
                final index = forward
                    ? ((offset + 0.5) / step).floor() + 1
                    : ((offset - 0.5) / step).ceil() - 1;
                _controller.jumpTo(index.clamp(0, last) * step);
              },
            ),
          );
        }

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [arrow(false), arrow(true)],
        );
      },
    );
  }

  /// 反馈层覆盖在图像之上，保证键盘焦点与鼠标悬停都能被看见。
  Widget _thumbnail(BuildContext context, int index) {
    final screenshot = widget.screenshots[index];
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return ClipRRect(
      borderRadius: AppRadius.mdRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(
            color: colors.surfaceContainerLow,
            child: Image(
              image: detailScreenshotThumbnail(
                screenshot.url,
                MediaQuery.devicePixelRatioOf(context),
              ),
              fit: BoxFit.contain,
              excludeFromSemantics: true,
              errorBuilder: (_, _, _) => ExcludeSemantics(
                child: Icon(
                  Icons.image_outlined,
                  size: 36,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
          Material(
            type: MaterialType.transparency,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.mdRadius,
              side: BorderSide(color: colors.onSurface.withValues(alpha: 0.1)),
            ),
            child: A11yButton(
              key: ValueKey('app-detail-screenshot-$index'),
              semanticsLabel:
                  '${l10n.screenShots} ${index + 1} / ${widget.screenshots.length}',
              semanticsValue: screenshot.description,
              onTap: () => widget.onOpenPreview(index),
              child: const SizedBox.expand(),
            ),
          ),
        ],
      ),
    );
  }
}
