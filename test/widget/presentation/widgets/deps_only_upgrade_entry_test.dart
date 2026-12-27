import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/core/config/theme.dart';
import 'package:linglong_store/core/i18n/l10n/app_localizations.dart';
import 'package:linglong_store/presentation/widgets/app_detail_secondary_actions.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      locale: const Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Center(child: SizedBox(width: 480, child: child))),
    );
  }

  testWidgets('不支持 --deps-only 时隐藏详情页三点菜单入口', (tester) async {
    await tester.pumpWidget(
      wrap(
        AppDetailSecondaryActions(
          isVisible: true,
          onCreateShortcut: () {},
          onUninstall: () {},
          onShare: () {},
          onUpgradeDependencies: null,
        ),
      ),
    );

    expect(find.byKey(const Key('app_detail_more_actions')), findsNothing);
  });

  testWidgets('支持 --deps-only 时在三点菜单提供低频「仅更新依赖」入口并触发回调', (
    tester,
  ) async {
    var triggered = 0;
    await tester.pumpWidget(
      wrap(
        AppDetailSecondaryActions(
          isVisible: true,
          onCreateShortcut: () {},
          onUninstall: () {},
          onShare: () {},
          onUpgradeDependencies: () => triggered += 1,
        ),
      ),
    );

    final moreButton = find.byKey(const Key('app_detail_more_actions'));
    expect(moreButton, findsOneWidget);

    await tester.tap(moreButton);
    await tester.pumpAndSettle();

    final depsItem = find.byKey(const Key('app_detail_upgrade_deps_only'));
    expect(depsItem, findsOneWidget);
    await tester.tap(depsItem);
    await tester.pumpAndSettle();

    expect(triggered, 1);
  });
}
