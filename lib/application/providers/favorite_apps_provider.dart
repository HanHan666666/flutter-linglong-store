/// 本地应用收藏的内存状态与持久化协调。
///
/// Provider 是收藏列表的单一事实来源：同步恢复本地快照、串行写入磁盘，
/// 并提供 O(1) 的按 appId 细粒度订阅，避免收藏单个应用触发整个列表重建。
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/logging/app_logger.dart';
import '../../core/storage/favorite_app_storage.dart';
import '../../domain/models/favorite_app.dart';
import '../../domain/models/installed_app.dart';
import 'application_dependency_providers.dart' show sharedPreferencesProvider;

/// 收藏列表本地存储 Provider。
///
/// 正式运行时使用应用入口注入的 SharedPreferences；未注入的轻量 Widget 测试
/// 自动回退到只读空存储，避免无关测试因基础设施缺失而失败。
final favoriteAppStorageProvider = Provider<FavoriteAppStorage>((ref) {
  try {
    return SharedPreferencesFavoriteAppStorage(
      ref.watch(sharedPreferencesProvider),
    );
  } catch (_) {
    return const _UnavailableFavoriteAppStorage();
  }
});

/// 收藏状态 Provider，跨页面保持常驻且不依赖账号系统。
final favoriteAppsProvider =
    NotifierProvider<FavoriteApps, FavoriteAppsState>(FavoriteApps.new);

/// 已收藏应用数量，仅在数量变化时通知订阅方重建。
final favoriteAppsCountProvider = Provider<int>((ref) {
  return ref.watch(favoriteAppsProvider.select((state) => state.count));
});

/// 细粒度订阅单个应用是否已收藏，避免收藏操作影响列表其他卡片性能。
final isFavoriteAppProvider = Provider.family<bool, String>((ref, appId) {
  return ref.watch(
    favoriteAppsProvider.select((state) => state.contains(appId)),
  );
});

/// 应用收藏不可变状态。
class FavoriteAppsState {
  /// 创建空收藏状态。
  const FavoriteAppsState.empty()
    : records = const <FavoriteApp>[],
      appIds = const <String>{};

  /// 从已校验记录列表创建不可变状态。
  FavoriteAppsState.fromRecords(List<FavoriteApp> sourceRecords)
    : records = List<FavoriteApp>.unmodifiable(_sortRecords(sourceRecords)),
      appIds = Set<String>.unmodifiable(
        sourceRecords.map((record) => record.appId),
      );

  /// 按收藏时间倒序排列的只读收藏列表。
  final List<FavoriteApp> records;

  /// 用于 O(1) 查询的只读 appId 集合。
  final Set<String> appIds;

  /// 已收藏数量。
  int get count => records.length;

  /// 判断指定应用是否已收藏。
  bool contains(String appId) => appIds.contains(appId);

  static List<FavoriteApp> _sortRecords(List<FavoriteApp> records) {
    return List<FavoriteApp>.from(records)
      ..sort(FavoriteApp.compareForDisplay);
  }
}

/// 收藏操作结果。
enum FavoriteToggleResult {
  /// 已成功加入收藏。
  added,

  /// 已成功取消收藏。
  removed,

  /// 持久化失败，原状态已保持不变。
  failed,
}

/// 本地应用收藏控制器。
class FavoriteApps extends Notifier<FavoriteAppsState> {
  /// 串行写入队列，防止并发切换收藏时后写覆盖先写。
  Future<void> _mutationTail = Future<void>.value();

  late FavoriteAppStorage _storage;

  @override
  FavoriteAppsState build() {
    _storage = ref.read(favoriteAppStorageProvider);
    final records = _storage.load();
    return records.isEmpty
        ? const FavoriteAppsState.empty()
        : FavoriteAppsState.fromRecords(records);
  }

  /// 切换指定应用的收藏状态并返回结构化结果。
  Future<FavoriteToggleResult> toggleFavorite(InstalledApp app) {
    final normalizedId = app.appId.trim();
    if (normalizedId.isEmpty) {
      return Future<FavoriteToggleResult>.value(FavoriteToggleResult.failed);
    }
    return _enqueueMutation('toggle', () async {
      if (state.contains(normalizedId)) {
        final nextRecords = state.records
            .where((record) => record.appId != normalizedId)
            .toList();
        final saved = await _storage.save(nextRecords);
        if (!saved) {
          return FavoriteToggleResult.failed;
        }
        state = nextRecords.isEmpty
            ? const FavoriteAppsState.empty()
            : FavoriteAppsState.fromRecords(nextRecords);
        return FavoriteToggleResult.removed;
      }

      final record = FavoriteApp.fromInstalledApp(app);
      final nextRecords = <FavoriteApp>[record, ...state.records];
      final saved = await _storage.save(nextRecords);
      if (!saved) {
        return FavoriteToggleResult.failed;
      }
      state = FavoriteAppsState.fromRecords(nextRecords);
      return FavoriteToggleResult.added;
    });
  }

  /// 按 appId 移除收藏（已不存在时按幂等成功返回）。
  Future<bool> removeFavorite(String appId) {
    final normalizedId = appId.trim();
    if (normalizedId.isEmpty) {
      return Future<bool>.value(false);
    }
    return _enqueueBoolMutation('remove', () async {
      if (!state.contains(normalizedId)) {
        return true;
      }
      final nextRecords = state.records
          .where((record) => record.appId != normalizedId)
          .toList();
      final saved = await _storage.save(nextRecords);
      if (!saved) {
        return false;
      }
      state = nextRecords.isEmpty
          ? const FavoriteAppsState.empty()
          : FavoriteAppsState.fromRecords(nextRecords);
      return true;
    });
  }

  Future<FavoriteToggleResult> _enqueueMutation(
    String operation,
    Future<FavoriteToggleResult> Function() mutation,
  ) {
    final completer = Completer<FavoriteToggleResult>();
    _mutationTail = _mutationTail.then((_) async {
      try {
        completer.complete(await mutation());
      } catch (error, stackTrace) {
        AppLogger.error(
          'Favorite app $operation mutation failed',
          error,
          stackTrace,
        );
        completer.complete(FavoriteToggleResult.failed);
      }
    });
    return completer.future;
  }

  Future<bool> _enqueueBoolMutation(
    String operation,
    Future<bool> Function() mutation,
  ) {
    final completer = Completer<bool>();
    _mutationTail = _mutationTail.then((_) async {
      try {
        completer.complete(await mutation());
      } catch (error, stackTrace) {
        AppLogger.error(
          'Favorite app $operation mutation failed',
          error,
          stackTrace,
        );
        completer.complete(false);
      }
    });
    return completer.future;
  }
}

/// SharedPreferences 未注入时的只读空存储兜底。
class _UnavailableFavoriteAppStorage implements FavoriteAppStorage {
  const _UnavailableFavoriteAppStorage();

  @override
  List<FavoriteApp> load() => const <FavoriteApp>[];

  @override
  Future<bool> save(List<FavoriteApp> records) async => false;
}
