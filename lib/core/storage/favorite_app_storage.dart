/// 应用收藏列表的本地存储边界。
///
/// 复用 SharedPreferences JSON 持久化模式（与 IgnoredUpdateStorage 对齐），
/// 只负责读取、容错校验、去重与原子写入，不持有 UI 状态。
library;

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/favorite_app.dart';
import '../logging/app_logger.dart';

/// 应用收藏本地存储接口。
abstract interface class FavoriteAppStorage {
  /// 同步读取已收藏记录；SharedPreferences 在应用启动前已载入内存。
  List<FavoriteApp> load();

  /// 原子写入当前完整收藏列表快照，返回底层持久化是否成功。
  Future<bool> save(List<FavoriteApp> records);
}

/// 基于 SharedPreferences 的应用收藏存储实现。
class SharedPreferencesFavoriteAppStorage implements FavoriteAppStorage {
  /// 创建使用指定 SharedPreferences 实例的收藏存储。
  const SharedPreferencesFavoriteAppStorage(this._preferences);

  /// 版本化存储键；未来不兼容结构变更时升级键名并显式迁移。
  static const String storageKey = 'linglong-store-favorites-v1';

  final SharedPreferences _preferences;

  @override
  List<FavoriteApp> load() {
    final rawValue = _preferences.getString(storageKey);
    if (rawValue == null || rawValue.trim().isEmpty) {
      return const <FavoriteApp>[];
    }

    try {
      final decoded = jsonDecode(rawValue);
      if (decoded is! List<dynamic>) {
        AppLogger.warning('Favorite app storage root is not a JSON list');
        return const <FavoriteApp>[];
      }

      final recordsByAppId = <String, FavoriteApp>{};
      for (final rawRecord in decoded) {
        final record = FavoriteApp.tryFromJson(rawRecord);
        if (record == null) {
          AppLogger.warning('Skipped an invalid favorite app record');
          continue;
        }
        final existing = recordsByAppId[record.appId];
        if (existing == null || record.favoritedAt >= existing.favoritedAt) {
          recordsByAppId[record.appId] = record;
        }
      }

      final records = recordsByAppId.values.toList()
        ..sort(FavoriteApp.compareForDisplay);
      return List<FavoriteApp>.unmodifiable(records);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to restore favorite app records',
        error,
        stackTrace,
      );
      return const <FavoriteApp>[];
    }
  }

  @override
  Future<bool> save(List<FavoriteApp> records) async {
    try {
      final sortedRecords = List<FavoriteApp>.from(records)
        ..sort(FavoriteApp.compareForDisplay);
      final encoded = jsonEncode(
        sortedRecords.map((record) => record.toJson()).toList(),
      );
      return await _preferences.setString(storageKey, encoded);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to persist favorite app records',
        error,
        stackTrace,
      );
      return false;
    }
  }
}
