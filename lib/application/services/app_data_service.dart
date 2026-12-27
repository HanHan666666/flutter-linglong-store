/// 卸载、缓存管理与历史残留共用的应用数据策略。
library;

import '../../core/platform/app_data_gateway.dart';
import '../../domain/models/app_local_data.dart';
import '../../domain/models/installed_app.dart';

/// 只有执行清理及查找历史残留时才需要实时 CLI 状态，单应用预览无额外进程。
class AppDataService {
  AppDataService({
    required this.gateway,
    required this.readInstalled,
    required this.readRunning,
    required this.hasTask,
  });

  final AppDataGateway gateway;
  final Future<List<InstalledApp>> Function() readInstalled;
  final Future<Set<String>> Function() readRunning;
  final bool Function(String) hasTask;

  /// 保护不同入口重复提交的同一份数据。
  final _busy = <String>{};

  /// 历史扫描仅列出没有任何版本、模块、运行实例或安装任务的 ID。
  Future<List<LocalDataItem>> preview(String? id) async {
    final rows = await gateway.scan(id);
    if (id != null || rows.isEmpty) return rows;
    final excluded = {
      for (final app in await readInstalled()) app.appId,
      ...await readRunning(),
    };
    final safe = rows
        .where((row) => !excluded.contains(row.id) && !hasTask(row.id))
        .toList();
    safe.sort(
      (a, b) => a.id == b.id
          ? a.kind.index.compareTo(b.kind.index)
          : a.id.compareTo(b.id),
    );
    return safe;
  }

  /// 重新读取 CLI，绝不使用卸载后的乐观移除结果。失败或状态不明时保留文件。
  Future<LocalDataResult> move(
    List<LocalDataItem> items, {
    bool installed = false,
  }) async {
    final ids = items.map((item) => item.id).toSet();
    if (ids.isEmpty ||
        ids.any(_busy.contains) ||
        (installed &&
            (ids.length != 1 ||
                items.any((item) => item.kind != LocalDataKind.cache)))) {
      return LocalDataResult.retained;
    }
    _busy.addAll(ids);
    var moved = 0;
    try {
      final running = await readRunning();
      final apps = await readInstalled();
      for (final id in ids) {
        final matches = apps.where((app) => app.appId == id);
        if (running.contains(id) ||
            hasTask(id) ||
            (installed
                ? matches.length != 1 || (matches.single.kind ?? 'app') != 'app'
                : matches.isNotEmpty)) {
          return LocalDataResult.inUse;
        }
      }
      for (final item in items) {
        if (!hasTask(item.id) && await gateway.trash(item, installed)) moved++;
      }
    } catch (_) {
      // 任何读取或回收失败均停止，绝不能用永久删除补偿。
    } finally {
      _busy.removeAll(ids);
    }
    return moved == items.length
        ? LocalDataResult.moved
        : moved == 0
        ? LocalDataResult.retained
        : LocalDataResult.partial;
  }
}
