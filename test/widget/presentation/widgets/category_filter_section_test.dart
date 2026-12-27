import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/domain/models/recommend_models.dart';
import 'package:linglong_store/presentation/widgets/category_filter_section.dart';

import '../../../test_utils.dart';

void main() {
  List<CategoryInfo> buildCategories(int count) {
    return List<CategoryInfo>.generate(
      count,
      (index) => CategoryInfo(
        code: 'category-$index',
        name: '分类 $index',
        appCount: index + 1,
      ),
    );
  }

  testWidgets('展开态不再渲染下方第二块独立分类面板', (tester) async {
    await tester.pumpWidget(
      createTestApp(
        CustomScrollView(
          slivers: [
            CategoryFilterSection(
              categories: buildCategories(12),
              selectedIndex: 0,
              onSelected: (_) {},
              showCount: true,
              isExpanded: true,
              onToggleExpand: () {},
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('category-filter-expanded-panel')),
      findsNothing,
    );
  });

  testWidgets('展开态直接在顶部同一分类容器内展示全部分类', (tester) async {
    await tester.pumpWidget(
      createTestApp(
        CustomScrollView(
          slivers: [
            CategoryFilterSection(
              categories: buildCategories(12),
              selectedIndex: 0,
              onSelected: (_) {},
              showCount: true,
              isExpanded: true,
              onToggleExpand: () {},
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('category-filter-container')),
      findsOneWidget,
    );
    expect(find.text('分类 11'), findsOneWidget);
    expect(find.byIcon(Icons.expand_less), findsOneWidget);
  });

  testWidgets('窄屏大字号下收起分类保留选中项，RTL 展开按钮位于行尾', (tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    var expanded = false;
    await tester.pumpWidget(
      createTestApp(
        Directionality(
          textDirection: TextDirection.rtl,
          child: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: CustomScrollView(
              slivers: [
                CategoryFilterSection(
                  categories: buildCategories(15),
                  selectedIndex: 14,
                  onSelected: (_) {},
                  showCount: true,
                  onToggleExpand: () => expanded = true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final selected = find.text('分类 14').hitTestable();
    final toggle = find.byIcon(Icons.expand_more);
    expect(selected, findsOneWidget);
    expect(
      tester.getCenter(toggle).dx,
      lessThan(tester.getCenter(selected).dx),
    );
    await tester.tap(toggle);
    expect(expanded, isTrue);
    expect(tester.takeException(), isNull);
  });
}
