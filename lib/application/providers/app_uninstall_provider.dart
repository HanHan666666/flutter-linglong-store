import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/install_task.dart';
import 'app_collection_sync_provider.dart';
import 'application_dependency_providers.dart';
import 'auto_prune_preference_provider.dart';
import 'installed_apps_provider.dart';
import 'install_queue_provider.dart';
import 'running_process_provider.dart';
import '../services/app_uninstall_service.dart';

part 'app_uninstall_provider.g.dart';

/// 应用卸载服务 Provider
@riverpod
AppUninstallService appUninstallService(Ref ref) {
  final runningProcess = ref.read(runningProcessProvider.notifier);
  final installedApps = ref.read(installedAppsProvider.notifier);
  final cliRepository = ref.read(linglongCliRepositoryProvider);
  final collectionSyncService = ref.read(appCollectionSyncServiceProvider);

  return AppUninstallService(
    readRunningApps: () => runningProcess.currentApps,
    killRunningApp: runningProcess.killApp,
    // 所有卸载入口共用一次策略快照，不在各页面复制参数判断。
    uninstallApp: (appId, version) => cliRepository.uninstallApp(
      appId,
      version,
      noAutoPrune: ref.read(noAutoPrunePreferenceProvider),
    ),
    removeInstalledApp: installedApps.removeApp,
    syncAfterUninstall: collectionSyncService.syncAfterSuccessfulOperation,
    // 读取当前正在执行（非排队等待）的安装/更新任务
    readActiveInstallTask: () {
      final currentTask = ref.read(installQueueProvider).currentTask;
      // 当前任务在准备、下载、安装时均占用通道，等待队列不参与互斥。
      if (currentTask == null || currentTask.isCompleted) return null;
      final name = currentTask.appName.isNotEmpty
          ? currentTask.appName
          : currentTask.appId;
      return (name, currentTask.appId);
    },
  );
}
