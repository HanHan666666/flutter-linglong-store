/// 所有入口复用同一个实例，预览仅在界面可见时存活。
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/platform/app_data_gateway.dart';
import '../../domain/models/app_local_data.dart';
import '../services/app_data_service.dart';
import 'application_dependency_providers.dart';
import 'install_queue_provider.dart';

/// 实时查询包含底层服务，避免只检查被界面过滤后的安装列表。
final appDataServiceProvider = Provider<AppDataService>((ref) {
  return AppDataService(
    gateway: const AppDataGateway(),
    readInstalled: () => ref
        .read(linglongCliRepositoryProvider)
        .getInstalledApps(includeBaseService: true),
    readRunning: () async => {
      for (final app
          in await ref.read(linglongCliRepositoryProvider).getRunningApps())
        app.appId,
    },
    hasTask: (id) =>
        ref.read(installQueueProvider).getActiveTasksForApp(id).isNotEmpty,
  );
});

/// 读取失败保留手动重试，不在后台反复扫描。
final appDataPreviewProvider = FutureProvider.autoDispose
    .family<List<LocalDataItem>, String?>(
      (ref, id) => ref.watch(appDataServiceProvider).preview(id),
      retry: (_, _) => null,
    );
