/// 全部应用的分类导航。展开和吸顶共用同一列宽，收起后仍能看见当前分类。
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/accessibility.dart';
import '../../core/config/theme.dart';
import '../../core/i18n/l10n/app_localizations.dart';
import '../../domain/models/recommend_models.dart';

/// 按文字缩放预留高度，吸顶栏和展开面板使用相同的行高。
double categoryRowHeight(BuildContext context) =>
    math.max(32, MediaQuery.textScalerOf(context).scale(14) * 1.5 + 10);

/// 折叠后仅固定分类行，结果标题随应用列表滚动。
class CategoryFilterHeaderDelegate extends SliverPersistentHeaderDelegate {
  CategoryFilterHeaderDelegate({required this.header, required this.height});

  final CategoryFilterHeaderBox header;
  final double height;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          header,
          if (overlapsContent || shrinkOffset > 0)
            Align(
              alignment: AlignmentDirectional.bottomCenter,
              child: Divider(height: 1, color: context.appColors.divider),
            ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant CategoryFilterHeaderDelegate oldDelegate) =>
      height != oldDelegate.height || header != oldDelegate.header;
}

/// 只给完整的分类分配列宽，避免末尾裁切半个按钮。长译名可悬停查看。
class CategoryFilterHeaderBox extends StatelessWidget {
  const CategoryFilterHeaderBox({
    required this.categories,
    required this.selectedIndex,
    required this.onSelected,
    required this.showCount,
    required this.isExpanded,
    this.onToggleExpand,
    super.key,
  });

  final List<CategoryInfo> categories;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool showCount;
  final bool isExpanded;
  final VoidCallback? onToggleExpand;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final height = categoryRowHeight(context);
    final fontSize = MediaQuery.textScalerOf(context).scale(14);
    final hasCounts =
        showCount && categories.any((item) => (item.appCount ?? 0) > 0);
    final minWidth = fontSize * (hasCounts ? 7.5 : 4) + 28;
    final toggleLabel = isExpanded
        ? l10n.collapseCategories
        : l10n.expandCategories;

    return Padding(
      key: const ValueKey('category-filter-container'),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final canToggle =
              onToggleExpand != null &&
              categories.length * (minWidth + AppSpacing.sm) >
                  width + AppSpacing.sm;
          // 长译文或大字号改用图标，完整操作名仍保留在提示与朗读中。
          final showLabel =
              width >= 560 &&
              math.max(
                        l10n.expandCategories.length,
                        l10n.collapseCategories.length,
                      ) *
                      fontSize <=
                  82;
          final toggleWidth = showLabel ? 100.0 : 36.0;
          final available =
              width - (canToggle ? toggleWidth + AppSpacing.sm : 0);
          final columns = math.max(
            1,
            ((available + AppSpacing.sm) / (minWidth + AppSpacing.sm)).floor(),
          );
          final cellWidth =
              (available + AppSpacing.sm) / columns - AppSpacing.sm;

          /// 展开、收起共享同一套文字样式和交互范围。
          Widget buildChip(int index) => SizedBox(
            width: cellWidth,
            height: height,
            child: _CategoryChip(
              category: categories[index],
              selected: index == selectedIndex,
              showCount: showCount,
              onTap: () => onSelected(index),
            ),
          );

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: isExpanded
                    ? Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: List.generate(categories.length, buildChip),
                      )
                    : SizedBox(
                        height: height,
                        child: _CategoryStrip(
                          // 布局变动时在首帧使用新列宽计算偏移，避免旧滚动范围截断跳转。
                          key: ValueKey((columns, cellWidth)),
                          columns: columns,
                          cellWidth: cellWidth,
                          selectedIndex: selectedIndex,
                          count: categories.length,
                          buildChip: buildChip,
                        ),
                      ),
              ),
              if (canToggle) ...[
                const SizedBox(width: AppSpacing.sm),
                SizedBox(
                  width: toggleWidth,
                  height: height,
                  child: Tooltip(
                    message: toggleLabel,
                    excludeFromSemantics: true,
                    child: A11yButton(
                      semanticsLabel: toggleLabel,
                      customBorder: const StadiumBorder(),
                      onTap: onToggleExpand!,
                      child: ExcludeSemantics(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (showLabel)
                              Flexible(
                                child: Text(
                                  toggleLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.appTextStyles.caption.copyWith(
                                    color: context.appColors.textSecondary,
                                  ),
                                ),
                              ),
                            Icon(
                              isExpanded
                                  ? Icons.expand_less
                                  : Icons.expand_more,
                              size: 18,
                              color: context.appColors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// 选中状态只改变颜色和字重。数量单独排版，读屏一次读出完整标签。
class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.category,
    required this.selected,
    required this.showCount,
    required this.onTap,
  });

  final CategoryInfo category;
  final bool selected;
  final bool showCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    // 虚拟分类使用本地语言，中文保留目录原有的紧凑间距。
    final label =
        category.code == 'all' &&
            Localizations.localeOf(context).languageCode != 'zh'
        ? l10n.sidebarAllApps
        : category.name;
    final count = showCount ? category.appCount ?? 0 : 0;
    final message = count > 0 ? '$label · ${l10n.appCountValue(count)}' : label;
    return Tooltip(
      message: message,
      excludeFromSemantics: true,
      child: Material(
        color: selected
            ? colors.primary
            : context.appColors.surfaceContainerHighest,
        shape: const StadiumBorder(),
        child: A11yTab(
          selected: selected,
          label: message,
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    flex: 3,
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.appTextStyles.bodyMedium.copyWith(
                        fontWeight: context.appFontWeight(
                          selected ? FontWeight.w600 : FontWeight.w400,
                        ),
                        color: selected ? colors.onPrimary : colors.onSurface,
                      ),
                    ),
                  ),
                  if (count > 0) ...[
                    const SizedBox(width: 6),
                    Flexible(
                      flex: 2,
                      child: Text(
                        '$count',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.appTextStyles.tiny.copyWith(
                          color: selected
                              ? colors.onPrimary
                              : context.appColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 只在收起或列宽改变时定位选中项，翻页和常规重建不干扰手动横滚。
class _CategoryStrip extends StatefulWidget {
  const _CategoryStrip({
    required super.key,
    required this.columns,
    required this.cellWidth,
    required this.selectedIndex,
    required this.count,
    required this.buildChip,
  });

  final int columns;
  final double cellWidth;
  final int selectedIndex;
  final int count;
  final Widget Function(int index) buildChip;

  @override
  State<_CategoryStrip> createState() => _CategoryStripState();
}

class _CategoryStripState extends State<_CategoryStrip> {
  /// 把选中项所在行带回视口，最后一行不足一屏时向前补齐。
  double get _offset {
    final first = widget.selectedIndex ~/ widget.columns * widget.columns;
    return first.clamp(0, math.max(0, widget.count - widget.columns)) *
        (widget.cellWidth + AppSpacing.sm);
  }

  late final _controller = ScrollController(
    initialScrollOffset: _offset,
    keepScrollOffset: false,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: _controller,
      scrollDirection: Axis.horizontal,
      itemCount: widget.count,
      separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
      itemBuilder: (_, index) => widget.buildChip(index),
    );
  }
}
