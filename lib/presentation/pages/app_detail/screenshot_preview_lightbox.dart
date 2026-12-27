import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/config/theme.dart';
import '../../../core/i18n/l10n/app_localizations.dart';

/// 灯箱主图解码宽度物理像素上限。
///
/// cacheWidth 跟随窗口宽度 × DPR 计算，4K/HiDPI 下不封顶会把单张截图
/// 解码成 ~25MB 级位图进 ImageCache；2560px 已不低于常见 1080p 截图的
/// 原始分辨率，超出部分对显示无收益（InteractiveViewer 放大的是已解码位图）。
const int _kLightboxMaxDecodeWidth = 2560;

Future<void> showScreenshotPreviewLightbox(
  BuildContext context, {
  required List<String> screenshots,
  required int initialIndex,
}) {
  if (screenshots.isEmpty) {
    return Future<void>.value();
  }

  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'screenshot_preview',
    barrierColor: Colors.black.withValues(alpha: 0.72),
    // 零动画模式：灯箱瞬切
    transitionDuration: Duration.zero,
    pageBuilder: (ctx, _, _) {
      return ScreenshotPreviewLightbox(
        screenshots: screenshots,
        initialIndex: initialIndex,
      );
    },
  );
}

class ScreenshotPreviewLightbox extends StatefulWidget {
  const ScreenshotPreviewLightbox({
    super.key,
    required this.screenshots,
    required this.initialIndex,
  });

  final List<String> screenshots;
  final int initialIndex;

  @override
  State<ScreenshotPreviewLightbox> createState() =>
      _ScreenshotPreviewLightboxState();
}

int _lightboxMainCacheWidth(double viewportWidth, double dpr) =>
    (viewportWidth * dpr * 0.84).clamp(0, _kLightboxMaxDecodeWidth).toInt();

int _lightboxThumbCacheWidth(double dpr) => (82 * dpr.clamp(1.0, 2.0)).toInt();

int _lightboxThumbCacheHeight(double dpr) => (60 * dpr.clamp(1.0, 2.0)).toInt();

class _ScreenshotPreviewLightboxState extends State<ScreenshotPreviewLightbox> {
  late final PageController _pageController;
  late int _currentIndex;
  final FocusNode _focusNode = FocusNode();
  int? _lastMainCacheWidth;
  int? _lastThumbCacheWidth;
  int? _lastThumbCacheHeight;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final viewportWidth = MediaQuery.sizeOf(context).width;
    _lastMainCacheWidth = _lightboxMainCacheWidth(viewportWidth, dpr);
    _lastThumbCacheWidth = _lightboxThumbCacheWidth(dpr);
    _lastThumbCacheHeight = _lightboxThumbCacheHeight(dpr);
  }

  @override
  void dispose() {
    // 关闭灯箱时精准淘汰大尺寸截图与底部缩略条解码位图，释放峰值内存。
    for (final url in widget.screenshots) {
      if (url.isEmpty) continue;
      if (_lastMainCacheWidth != null && _lastMainCacheWidth! > 0) {
        ResizeImage.resizeIfNeeded(
          _lastMainCacheWidth,
          null,
          NetworkImage(url),
        ).evict();
      }
      if (_lastThumbCacheWidth != null && _lastThumbCacheHeight != null) {
        ResizeImage.resizeIfNeeded(
          _lastThumbCacheWidth,
          _lastThumbCacheHeight,
          NetworkImage(url),
        ).evict();
      }
    }
    _pageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    if (index < 0 || index >= widget.screenshots.length) {
      return;
    }
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeInOut,
    );
  }

  void _close() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final panelColor = isDark ? const Color(0xFF1C1C28) : colors.surface;

    return Material(
      color: Colors.transparent,
      child: KeyboardListener(
        focusNode: _focusNode,
        onKeyEvent: (event) {
          if (event is! KeyDownEvent) {
            return;
          }
          if (event.logicalKey == LogicalKeyboardKey.escape) {
            _close();
          } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            _goTo(_currentIndex - 1);
          } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
            _goTo(_currentIndex + 1);
          }
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                key: const Key('screenshotPreviewBackdrop'),
                behavior: HitTestBehavior.opaque,
                onTap: _close,
                child: const SizedBox.expand(),
              ),
            ),
            Center(
              child: Container(
                width: (size.width * 0.84).clamp(560.0, 1200.0),
                height: (size.height * 0.82).clamp(400.0, 900.0),
                decoration: BoxDecoration(
                  color: panelColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.52 : 0.22,
                      ),
                      blurRadius: 48,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Column(
                    children: [
                      _TitleBar(
                        containerKey: const Key('screenshotPreviewTitleBar'),
                        currentIndex: _currentIndex,
                        totalCount: widget.screenshots.length,
                        onClose: _close,
                      ),
                      Expanded(
                        child: _ImageStage(
                          screenshots: widget.screenshots,
                          currentIndex: _currentIndex,
                          pageController: _pageController,
                          onPageChanged: (index) {
                            setState(() => _currentIndex = index);
                          },
                          onGoTo: _goTo,
                        ),
                      ),
                      if (widget.screenshots.length > 1)
                        _ThumbnailBar(
                          containerKey: const Key(
                            'screenshotPreviewThumbnailBar',
                          ),
                          screenshots: widget.screenshots,
                          currentIndex: _currentIndex,
                          onTapThumbnail: _goTo,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TitleBar extends StatelessWidget {
  const _TitleBar({
    required this.containerKey,
    required this.currentIndex,
    required this.totalCount,
    required this.onClose,
  });

  final Key containerKey;
  final int currentIndex;
  final int totalCount;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final titleBarColor = isDark
        ? const Color(0xFF15151F)
        : const Color(0xFFF6F7FA);
    final borderColor = isDark ? Colors.white10 : AppColors.borderSecondary;
    final primaryText = colors.onSurface.withValues(
      alpha: isDark ? 0.70 : 0.86,
    );
    final secondaryText = colors.onSurface.withValues(
      alpha: isDark ? 0.60 : 0.64,
    );
    final hintBackground = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : colors.onSurface.withValues(alpha: 0.04);
    final counterBackground = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : colors.primary.withValues(alpha: 0.10);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      key: containerKey,
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: titleBarColor,
        border: Border(bottom: BorderSide(color: borderColor)),
      ),
      child: Row(
        children: [
          ExcludeSemantics(
            child: Icon(
              Icons.photo_library_outlined,
              color: secondaryText,
              size: 17,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            l10n.screenShots,
            style: TextStyle(
              color: primaryText,
              fontSize: 13,
              fontWeight: context.appFontWeight(FontWeight.w500),
            ),
          ),
          const Spacer(),
          _KeyHintBadge(label: 'ESC', backgroundColor: hintBackground),
          const SizedBox(width: 4),
          _KeyHintBadge(label: '←  →', backgroundColor: hintBackground),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: counterBackground,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${currentIndex + 1} / $totalCount',
              style: TextStyle(color: secondaryText, fontSize: 12),
            ),
          ),
          const SizedBox(width: 12),
          Tooltip(
            message: l10n.close,
            child: _CloseButton(onTap: onClose),
          ),
        ],
      ),
    );
  }
}

class _ImageStage extends StatelessWidget {
  const _ImageStage({
    required this.screenshots,
    required this.currentIndex,
    required this.pageController,
    required this.onPageChanged,
    required this.onGoTo,
  });

  final List<String> screenshots;
  final int currentIndex;
  final PageController pageController;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<int> onGoTo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final iconColor = theme.colorScheme.onSurface.withValues(
      alpha: isDark ? 0.24 : 0.32,
    );
    final l10n = AppLocalizations.of(context)!;

    return Stack(
      children: [
        PageView.builder(
          controller: pageController,
          itemCount: screenshots.length,
          onPageChanged: onPageChanged,
          itemBuilder: (context, index) {
            return Semantics(
              label: '${l10n.screenShots} ${index + 1}',
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 5.0,
                child: Center(
                  child: Image.network(
                    screenshots[index],
                    fit: BoxFit.contain,
                    // 按窗口宽度 × DPR 估算解码宽度，但设置绝对上限防止
                    // 4K/HiDPI 场景单张位图占据数十 MB 内存。
                    cacheWidth: _lightboxMainCacheWidth(
                      MediaQuery.sizeOf(context).width,
                      MediaQuery.devicePixelRatioOf(context),
                    ),
                    errorBuilder: (_, _, _) => Center(
                      child: ExcludeSemantics(
                        child: Icon(
                          Icons.broken_image_outlined,
                          color: iconColor,
                          size: 64,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        if (currentIndex > 0)
          PositionedDirectional(
            // 上一张始终位于当前语言的阅读起始侧。
            start: 12,
            top: 0,
            bottom: 0,
            child: Center(
              child: _NavArrowButton(
                icon: Icons.chevron_left_rounded,
                tooltip: l10n.a11yPrevious,
                onTap: () => onGoTo(currentIndex - 1),
              ),
            ),
          ),
        if (currentIndex < screenshots.length - 1)
          PositionedDirectional(
            // 下一张始终位于当前语言的阅读结束侧。
            end: 12,
            top: 0,
            bottom: 0,
            child: Center(
              child: _NavArrowButton(
                icon: Icons.chevron_right_rounded,
                tooltip: l10n.a11yNext,
                onTap: () => onGoTo(currentIndex + 1),
              ),
            ),
          ),
      ],
    );
  }
}

class _ThumbnailBar extends StatelessWidget {
  const _ThumbnailBar({
    required this.containerKey,
    required this.screenshots,
    required this.currentIndex,
    required this.onTapThumbnail,
  });

  final Key containerKey;
  final List<String> screenshots;
  final int currentIndex;
  final ValueChanged<int> onTapThumbnail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final barColor = isDark ? const Color(0xFF15151F) : const Color(0xFFF6F7FA);
    final borderColor = isDark ? Colors.white10 : AppColors.borderSecondary;
    final placeholderColor = colors.onSurface.withValues(
      alpha: isDark ? 0.10 : 0.08,
    );
    final placeholderIconColor = colors.onSurface.withValues(
      alpha: isDark ? 0.24 : 0.32,
    );
    final l10n = AppLocalizations.of(context)!;

    return Container(
      key: containerKey,
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: barColor,
        border: Border(top: BorderSide(color: borderColor)),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: screenshots.length,
        itemBuilder: (context, index) {
          final selected = index == currentIndex;
          return Semantics(
            label: '${l10n.screenShots} ${index + 1}',
            child: GestureDetector(
              onTap: () => onTapThumbnail(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                margin: const EdgeInsetsDirectional.only(end: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: selected
                        ? colors.primary.withValues(alpha: isDark ? 0.88 : 0.72)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: Image.network(
                    screenshots[index],
                    width: 82,
                    height: 60,
                    fit: BoxFit.cover,
                    // 缩略条逻辑尺寸 82×60，按 DPR 解码保证 HiDPI 下清晰；
                    // 封顶 2x 防止高倍缩放屏过量解码（缩略图无需更高精度）。
                    cacheWidth: _lightboxThumbCacheWidth(
                      MediaQuery.devicePixelRatioOf(context),
                    ),
                    cacheHeight: _lightboxThumbCacheHeight(
                      MediaQuery.devicePixelRatioOf(context),
                    ),
                    errorBuilder: (_, _, _) => Container(
                      width: 82,
                      height: 60,
                      color: placeholderColor,
                      child: ExcludeSemantics(
                        child: Icon(
                          Icons.image_outlined,
                          color: placeholderIconColor,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NavArrowButton extends StatefulWidget {
  const _NavArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<_NavArrowButton> createState() => _NavArrowButtonState();
}

class _NavArrowButtonState extends State<_NavArrowButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark
        ? Colors.white.withValues(alpha: _hovered ? 0.22 : 0.10)
        : Colors.black.withValues(alpha: _hovered ? 0.16 : 0.08);
    final iconColor = isDark
        ? Colors.white
        : Theme.of(context).colorScheme.onSurface;

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: backgroundColor,
            ),
            child: Icon(widget.icon, color: iconColor, size: 24),
          ),
        ),
      ),
    );
  }
}

class _KeyHintBadge extends StatelessWidget {
  const _KeyHintBadge({required this.label, required this.backgroundColor});

  final String label;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final borderColor = theme.colorScheme.onSurface.withValues(
      alpha: isDark ? 0.12 : 0.10,
    );
    final textColor = theme.colorScheme.onSurface.withValues(
      alpha: isDark ? 0.38 : 0.48,
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}

class _CloseButton extends StatefulWidget {
  const _CloseButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_CloseButton> createState() => _CloseButtonState();
}

class _CloseButtonState extends State<_CloseButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final idleColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : theme.colorScheme.onSurface.withValues(alpha: 0.06);
    final iconColor = isDark
        ? Colors.white54
        : theme.colorScheme.onSurface.withValues(alpha: 0.60);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: _hovered
                ? const Color(0xFFE5534B).withValues(alpha: 0.85)
                : idleColor,
          ),
          child: Icon(
            Icons.close_rounded,
            color: _hovered ? Colors.white : iconColor,
            size: 16,
          ),
        ),
      ),
    );
  }
}
