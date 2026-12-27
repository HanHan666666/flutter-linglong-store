import 'package:flutter/material.dart';

/// 无障碍按钮 Widget
///
/// 自动提供：
/// - Semantics(label: semanticsLabel, button: true)
/// - 最小 48x48 交互尺寸（通过 SizedBox 强制容器大小）
///
/// 用法：
/// ```dart
/// A11yButton(
///   semanticsLabel: l10n.a11yInstallApp(app.name),
///   onTap: () => install(app),
///   child: ElevatedButton(...),
/// )
/// ```
class A11yButton extends StatelessWidget {
  const A11yButton({
    super.key,
    required this.child,
    this.customBorder,
    required this.onTap,
    required this.semanticsLabel,
    this.semanticsValue,
    this.enabled = true,
    this.wrapWithInkWell = true,
  });

  /// 让焦点、悬停和按压反馈贴合实际轮廓，避免圆角外出现矩形底色。
  final ShapeBorder? customBorder;
  final Widget child;
  final VoidCallback onTap;
  final String semanticsLabel;
  final String? semanticsValue;
  final bool enabled;

  /// 是否在内部额外包裹 [InkWell]。
  ///
  /// 当 [child] 本身已是 Material 按钮（如 [FilledButton]、[OutlinedButton]）
  /// 时应设为 false，避免生成双层 InkWell、重复 FocusNode 与多余动画控制器。
  final bool wrapWithInkWell;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticsLabel,
      value: semanticsValue,
      enabled: enabled,
      child: wrapWithInkWell
          ? InkWell(
              customBorder: customBorder,
              onTap: enabled ? onTap : null,
              child: child,
            )
          : child,
    );
  }
}

/// 无障碍图标按钮 Widget
///
/// 自动提供：
/// - Semantics(label: semanticsLabel, button: true)
/// - 最小 48x48 交互尺寸（固定 48x48 容器，图标居中）
/// - 装饰性图标用 ExcludeSemantics 包裹
/// - 可选 Tooltip 提示
/// - 悬浮/水波高亮为圆形（48x48 内切圆），对齐 IconButton 的 Material 视觉
///
/// 用法：
/// ```dart
/// A11yIconButton(
///   icon: const Icon(Icons.close),
///   semanticsLabel: l10n.a11yClose,
///   onTap: () => close(),
/// )
/// ```
class A11yIconButton extends StatelessWidget {
  const A11yIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.semanticsLabel,
    this.tooltip,
    this.enabled = true,
    this.iconSize = 20,
    this.focusNode,
  });

  final Widget icon;
  final VoidCallback onTap;
  final String semanticsLabel;
  final String? tooltip;
  final bool enabled;
  final double iconSize;

  /// 可选焦点节点，供弹窗和浮层在打开、关闭时精确恢复键盘焦点。
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    Widget iconWidget = ExcludeSemantics(child: icon);

    if (tooltip != null) {
      iconWidget = Tooltip(message: tooltip, child: iconWidget);
    }

    return Semantics(
      button: true,
      label: semanticsLabel,
      enabled: enabled,
      child: InkWell(
        focusNode: focusNode,
        onTap: enabled ? onTap : null,
        // 悬浮/水波高亮裁剪为 48×48 内切圆（半径 24），对齐标准 IconButton
        // 的圆形反馈视觉；否则默认 InkWell 会渲染成直角方形高亮。
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: SizedBox(
              width: iconSize,
              height: iconSize,
              child: iconWidget,
            ),
          ),
        ),
      ),
    );
  }
}

/// 无障碍列表项 Widget
///
/// 自动提供：
/// - Semantics(label: semanticsLabel)
/// - MergeSemantics 合并内部子组件语义（避免屏幕阅读器逐个读）
/// - 动态状态通过 Semantics.value 更新
///
/// 用法：
/// ```dart
/// A11yListItem(
///   semanticsLabel: l10n.a11yAppCard(app.name, version, status),
///   onTap: () => navigateToDetail(app),
///   child: ListTile(...),
/// )
/// ```
class A11yListItem extends StatelessWidget {
  const A11yListItem({
    super.key,
    required this.child,
    required this.semanticsLabel,
    this.semanticsValue,
    this.onTap,
    this.enabled = true,
  });

  final Widget child;
  final String semanticsLabel;
  final String? semanticsValue;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        label: semanticsLabel,
        value: semanticsValue,
        enabled: enabled,
        child: onTap != null
            ? InkWell(onTap: enabled ? onTap : null, child: child)
            : child,
      ),
    );
  }
}

/// 无障碍 Tab Widget
///
/// 自动提供：
/// - Semantics(label: semanticsLabel, selected: selected)
/// - 最小 48x48 交互尺寸（通过 SizedBox 保证）
///
/// 用法：
/// ```dart
/// A11yTab(
///   label: l10n.installedApps,
///   selected: currentIndex == 0,
///   onTap: () => switchTab(0),
///   child: Text(l10n.installedApps),
/// )
/// ```
class A11yTab extends StatelessWidget {
  const A11yTab({
    super.key,
    required this.child,
    required this.label,
    required this.selected,
    this.onTap,
    this.customBorder,
    this.hoverColor,
  });

  final Widget child;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  /// 仅限定悬停、焦点和水波的绘制范围，保留完整的键盘与指针热区。
  final ShapeBorder? customBorder;

  /// 已有选中底色的页签可单独关闭悬停染色，不影响键盘焦点。
  final Color? hoverColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        customBorder: customBorder,
        hoverColor: hoverColor,
        child: SizedBox(height: 48, child: Center(child: child)),
      ),
    );
  }
}

/// 无障碍卡片 Widget
///
/// 自动提供：
/// - Semantics(label: semanticsLabel, hint: semanticsHint)
/// - 用于应用卡片等复合组件
/// - 可选 onTap 点击交互
///
/// 用法：
/// ```dart
/// A11yCard(
///   semanticsLabel: l10n.a11yAppCard(app.name, version, status),
///   onTap: () => navigateToDetail(app),
///   child: Container(...),
/// )
/// ```
class A11yCard extends StatelessWidget {
  const A11yCard({
    super.key,
    required this.child,
    this.customBorder,
    required this.semanticsLabel,
    this.semanticsHint,
    this.onTap,
  });

  /// 让焦点、悬停和按压反馈贴合实际轮廓，避免圆角外出现矩形底色。
  final ShapeBorder? customBorder;
  final Widget child;
  final String semanticsLabel;
  final String? semanticsHint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      hint: semanticsHint,
      child: onTap != null
          ? InkWell(customBorder: customBorder, onTap: onTap, child: child)
          : child,
    );
  }
}
