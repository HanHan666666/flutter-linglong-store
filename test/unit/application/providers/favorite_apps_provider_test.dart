import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/application/providers/application_dependency_providers.dart';
import 'package:linglong_store/application/providers/favorite_apps_provider.dart';
import 'package:linglong_store/core/logging/app_logger.dart';
import 'package:linglong_store/core/storage/favorite_app_storage.dart';
import 'package:linglong_store/domain/models/favorite_app.dart';
import 'package:linglong_store/domain/models/installed_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    await AppLogger.init();
  });
  group('SharedPreferencesFavoriteAppStorage', () {
    test('保存、去重并按收藏时间倒序恢复记录', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = SharedPreferencesFavoriteAppStorage(prefs);

      final saved = await storage.save(const [
        FavoriteApp(
          appId: 'org.deepin.a',
          name: 'App A',
          favoritedAt: 1000,
          icon: 'https://example.com/a.png',
        ),
        FavoriteApp(
          appId: 'org.deepin.b',
          name: 'App B',
          favoritedAt: 2000,
          description: 'Desc B',
        ),
      ]);

      expect(saved, isTrue);
      final loaded = storage.load();
      expect(loaded.map((e) => e.appId).toList(), [
        'org.deepin.b',
        'org.deepin.a',
      ]);
      expect(loaded.first.description, 'Desc B');
    });

    test('损坏或非法 JSON 条目会被跳过而不崩溃', () async {
      SharedPreferences.setMockInitialValues({
        SharedPreferencesFavoriteAppStorage.storageKey:
            '[{"appId":"","favoritedAt":1},{"appId":"org.deepin.ok","name":"OK","favoritedAt":500},"bad"]',
      });
      final prefs = await SharedPreferences.getInstance();
      final storage = SharedPreferencesFavoriteAppStorage(prefs);

      final loaded = storage.load();
      expect(loaded, hasLength(1));
      expect(loaded.single.appId, 'org.deepin.ok');
    });
  });

  group('favoriteAppsProvider', () {
    test('支持收藏、取消收藏及细粒度 isFavoriteAppProvider 查询', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);

      const app = InstalledApp(
        appId: 'org.deepin.calculator',
        name: '计算器',
        version: '1.0.0',
        description: '科学计算器',
      );

      expect(container.read(isFavoriteAppProvider(app.appId)), isFalse);
      expect(container.read(favoriteAppsCountProvider), 0);

      final added = await container
          .read(favoriteAppsProvider.notifier)
          .toggleFavorite(app);
      expect(added, FavoriteToggleResult.added);
      expect(container.read(isFavoriteAppProvider(app.appId)), isTrue);
      expect(container.read(favoriteAppsCountProvider), 1);

      final removed = await container
          .read(favoriteAppsProvider.notifier)
          .toggleFavorite(app);
      expect(removed, FavoriteToggleResult.removed);
      expect(container.read(isFavoriteAppProvider(app.appId)), isFalse);
      expect(container.read(favoriteAppsCountProvider), 0);
    });

    test('持久化失败时不污染内存状态', () async {
      final container = ProviderContainer(
        overrides: [
          favoriteAppStorageProvider.overrideWithValue(_FailingStorage()),
        ],
      );
      addTearDown(container.dispose);

      const app = InstalledApp(
        appId: 'org.deepin.calculator',
        name: '计算器',
        version: '1.0.0',
      );
      final result = await container
          .read(favoriteAppsProvider.notifier)
          .toggleFavorite(app);
      expect(result, FavoriteToggleResult.failed);
      expect(container.read(favoriteAppsCountProvider), 0);
    });
  });
}

class _FailingStorage implements FavoriteAppStorage {
  @override
  List<FavoriteApp> load() => const [];

  @override
  Future<bool> save(List<FavoriteApp> records) async => false;
}
