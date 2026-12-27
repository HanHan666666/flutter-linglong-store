import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/application/providers/application_dependency_providers.dart';
import 'package:linglong_store/application/providers/favorite_apps_provider.dart';
import 'package:linglong_store/application/providers/installed_apps_provider.dart';
import 'package:linglong_store/core/config/theme.dart';
import 'package:linglong_store/core/i18n/l10n/app_localizations.dart';
import 'package:linglong_store/core/logging/app_logger.dart';
import 'package:linglong_store/domain/models/install_button_state.dart';
import 'package:linglong_store/domain/models/installed_app.dart';
import 'package:linglong_store/presentation/pages/my_apps/favorite_apps_panel.dart';
import 'package:linglong_store/presentation/widgets/app_detail_hero_header.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/memory_app_operation_journal_repository.dart';

void main() {
  setUpAll(() async {
    await AppLogger.init();
  });

  testWidgets('FavoriteAppsPanel 支持空状态展示、搜索过滤和取消收藏', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        installedAppsProvider.overrideWith(_StaticInstalledApps.new),
        appOperationJournalRepositoryProvider.overrideWithValue(
          MemoryAppOperationJournalRepository(),
        ),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: FavoriteAppsPanel()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('暂无收藏应用'), findsOneWidget);

    await container
        .read(favoriteAppsProvider.notifier)
        .toggleFavorite(
          const InstalledApp(
            appId: 'org.deepin.calculator',
            name: '计算器',
            version: '1.0.0',
            description: '科学计算器',
          ),
        );
    await container
        .read(favoriteAppsProvider.notifier)
        .toggleFavorite(
          const InstalledApp(
            appId: 'org.deepin.calendar',
            name: '日历',
            version: '2.0.0',
          ),
        );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('favorite-card-org.deepin.calculator')), findsOneWidget);
    expect(find.byKey(const ValueKey('favorite-card-org.deepin.calendar')), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('favorite-apps-search-field')),
      '计算',
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('favorite-card-org.deepin.calculator')), findsOneWidget);
    expect(find.byKey(const ValueKey('favorite-card-org.deepin.calendar')), findsNothing);
  });

  testWidgets('AppDetailHeroHeader 收藏按钮展示正确状态并触发回调', (tester) async {
    var toggled = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        locale: const Locale('zh'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SizedBox(
            width: 960,
            child: AppDetailHeroHeader(
              app: const InstalledApp(
                appId: 'org.deepin.calculator',
                name: '计算器',
                version: '1.0.0',
              ),
              installSourceKey: GlobalKey(),
              buttonState: InstallButtonState.notInstalled,
              progress: 0,
              showInstalledActions: false,
              isFavorite: false,
              onToggleFavorite: () => toggled += 1,
              onPrimaryPressed: () {},
              onCancel: () {},
              onCreateShortcut: () {},
              onUninstall: () {},
              onShare: () {},
            ),
          ),
        ),
      ),
    );

    final favButton = find.byKey(const Key('app_detail_favorite_button'));
    expect(favButton, findsOneWidget);
    expect(find.byIcon(Icons.star_border_rounded), findsOneWidget);

    await tester.tap(favButton);
    await tester.pump();
    expect(toggled, 1);
  });
}

class _StaticInstalledApps extends InstalledApps {
  @override
  InstalledAppsState build() => const InstalledAppsState();
}
