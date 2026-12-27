import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/application/providers/app_operation_queue_provider.dart';
import 'package:linglong_store/application/providers/application_dependency_providers.dart';
import 'package:linglong_store/application/providers/install_queue_provider.dart';
import 'package:linglong_store/application/providers/linglong_cli_capabilities_provider.dart';
import 'package:linglong_store/application/services/app_operation_recovery_service.dart';
import 'package:linglong_store/core/logging/app_logger.dart';
import 'package:linglong_store/domain/models/install_progress.dart';
import 'package:linglong_store/domain/models/install_task.dart';
import 'package:linglong_store/domain/models/installed_app.dart';
import 'package:linglong_store/domain/models/linglong_cli_capabilities.dart';
import 'package:linglong_store/domain/models/linglong_cli_failure.dart';
import 'package:linglong_store/domain/models/running_app.dart';
import 'package:linglong_store/domain/repositories/linglong_cli_repository.dart';

import '../../../helpers/memory_app_operation_journal_repository.dart';

void main() {
  setUpAll(() async {
    await AppLogger.init();
  });

  group('InstallQueue deps-only 能力门槛、重试与恢复', () {
    test('旧版 CLI 不支持 --deps-only 时直接失败且不回退到普通 upgrade', () async {
      final repo = _DepsFakeCliRepository();
      final container = _createContainer(
        repo: repo,
        capabilities: const LinglongCliCapabilities(
          supportsUpgradeDepsOnly: false,
        ),
      );
      addTearDown(container.dispose);

      container
          .read(appOperationQueueControllerProvider)
          .enqueueAppOperation(
            const EnqueueAppOperationParams(
              kind: InstallTaskKind.upgradeDeps,
              appId: 'org.deepin.calc',
              appName: '计算器',
            ),
          );

      await _waitUntilIdle(container);
      expect(repo.updateAppCalls, isEmpty);
      expect(repo.upgradeDepsCalls, isEmpty);
      final history = container.read(installQueueProvider).history;
      expect(history, hasLength(1));
      expect(history.single.status, InstallStatus.failed);
      expect(history.single.kind, InstallTaskKind.upgradeDeps);
      expect(history.single.failure?.diagnostic, contains('--deps-only'));
    });

    test('单应用与全部应用依赖更新重试时保持原始操作类型、范围与 noAutoPrune 偏好', () async {
      final repo = _DepsFakeCliRepository(failFirstDepsCall: true);
      final container = _createContainer(
        repo: repo,
        capabilities: const LinglongCliCapabilities(
          supportsUpgradeDepsOnly: true,
          supportsAutoPruneControl: true,
        ),
      );
      addTearDown(container.dispose);

      final taskId = container
          .read(installQueueProvider.notifier)
          .enqueueOperation(
            kind: InstallTaskKind.upgradeDeps,
            appId: 'org.deepin.calc',
            appName: '计算器',
            noAutoPrune: true,
          );
      expect(taskId, isNotEmpty);

      await _waitUntilIdle(container);
      expect(repo.upgradeDepsCalls, [('org.deepin.calc', true)]);
      final failedTask = container.read(installQueueProvider).history.single;
      expect(failedTask.status, InstallStatus.failed);
      expect(failedTask.kind, InstallTaskKind.upgradeDeps);
      expect(failedTask.noAutoPrune, isTrue);

      container.read(installQueueProvider.notifier).retryFailedTask(failedTask.id);
      await _waitUntilIdle(container);
      expect(repo.updateAppCalls, isEmpty);
      expect(repo.upgradeDepsCalls, [
        ('org.deepin.calc', true),
        ('org.deepin.calc', true),
      ]);
      final succeeded = container.read(installQueueProvider).history.first;
      expect(succeeded.status, InstallStatus.success);
      expect(succeeded.kind, InstallTaskKind.upgradeDeps);
    });

    test('全部应用依赖更新入队使用稳定哨兵 appId 且不触发单应用升级', () async {
      final repo = _DepsFakeCliRepository();
      final container = _createContainer(
        repo: repo,
        capabilities: const LinglongCliCapabilities(
          supportsUpgradeDepsOnly: true,
        ),
      );
      addTearDown(container.dispose);

      container
          .read(appOperationQueueControllerProvider)
          .enqueueAppOperation(
            const EnqueueAppOperationParams(
              kind: InstallTaskKind.upgradeAllDeps,
              appId: '',
              appName: '全部应用依赖',
            ),
          );

      await _waitUntilIdle(container);
      expect(repo.updateAppCalls, isEmpty);
      expect(repo.upgradeAllDepsCalls, [false]);
      final task = container.read(installQueueProvider).history.single;
      expect(task.appId, kUpgradeAllDepsTaskAppId);
      expect(task.kind, InstallTaskKind.upgradeAllDeps);
      expect(task.status, InstallStatus.success);
    });

    test('崩溃恢复对 deps-only 任务不凭本体版本误判成功，按中断处理并可重试', () {
      const recovery = AppOperationRecoveryService();
      const task = InstallTask(
        id: 'deps-task-1',
        appId: 'org.deepin.calc',
        appName: '计算器',
        kind: InstallTaskKind.upgradeDeps,
        createdAt: 1000,
      );
      final result = recovery.evaluate(task, const [
        InstalledApp(
          appId: 'org.deepin.calc',
          name: '计算器',
          version: '1.0.0',
        ),
      ]);
      expect(result.status, AppOperationRecoveryStatus.interrupted);
    });
  });
}

ProviderContainer _createContainer({
  required _DepsFakeCliRepository repo,
  required LinglongCliCapabilities capabilities,
}) {
  return ProviderContainer(
    overrides: [
      linglongCliRepositoryProvider.overrideWithValue(repo),
      linglongCliCapabilitiesProvider.overrideWithValue(capabilities),
      appOperationJournalRepositoryProvider.overrideWithValue(
        MemoryAppOperationJournalRepository(),
      ),
    ],
  );
}

Future<void> _waitUntilIdle(ProviderContainer container) async {
  for (var i = 0; i < 60; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final state = container.read(installQueueProvider);
    if (!state.isProcessing && state.currentTask == null && state.queue.isEmpty) {
      return;
    }
  }
  fail('Install queue did not become idle in time');
}

class _DepsFakeCliRepository implements LinglongCliRepository {
  _DepsFakeCliRepository({this.failFirstDepsCall = false});

  final bool failFirstDepsCall;
  final List<String> updateAppCalls = [];
  final List<(String, bool)> upgradeDepsCalls = [];
  final List<bool> upgradeAllDepsCalls = [];

  @override
  Stream<InstallProgress> installApp(
    String appId, {
    String? version,
    bool force = false,
    bool noAutoPrune = false,
  }) async* {}

  @override
  Stream<InstallProgress> updateApp(
    String appId, {
    bool noAutoPrune = false,
  }) async* {
    updateAppCalls.add(appId);
  }

  @override
  Stream<InstallProgress> upgradeAppDependencies(
    String appId, {
    bool noAutoPrune = false,
  }) async* {
    upgradeDepsCalls.add((appId, noAutoPrune));
    if (failFirstDepsCall && upgradeDepsCalls.length == 1) {
      yield InstallProgress(
        appId: appId,
        status: InstallStatus.failed,
        rawMessage: 'temporary network error',
      );
      return;
    }
    yield InstallProgress(
      appId: appId,
      status: InstallStatus.success,
      progress: 100,
    );
  }

  @override
  Stream<InstallProgress> upgradeAllDependencies({
    bool noAutoPrune = false,
  }) async* {
    upgradeAllDepsCalls.add(noAutoPrune);
    yield const InstallProgress(
      appId: kUpgradeAllDepsTaskAppId,
      status: InstallStatus.success,
      progress: 100,
    );
  }

  @override
  Future<bool> cancelOperation(String appId, {required InstallTaskKind kind}) async => true;

  @override
  Future<DesktopShortcutResult> createDesktopShortcut(String appId) async =>
      throw UnimplementedError();

  @override
  Future<List<InstalledApp>> getInstalledApps({bool includeBaseService = false}) async =>
      const [];

  @override
  Future<String> getLlCliVersion() async => '1.14.3';

  @override
  Future<List<RunningApp>> getRunningApps() async => const [];

  @override
  Future<void> killApp(String appName) async {}

  @override
  Future<void> pruneApps() async {}

  @override
  Future<void> runApp(String appId) async {}

  @override
  Future<List<InstalledApp>> searchVersions(String appId) async => const [];

  @override
  Future<void> uninstallApp(String appId, String? version, {bool noAutoPrune = false}) async {}
}
