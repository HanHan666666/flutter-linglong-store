import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/core/logging/app_logger.dart';
import 'package:linglong_store/core/platform/cli_executor.dart';
import 'package:linglong_store/core/platform/privileged_helper/privileged_helper_client.dart';
import 'package:linglong_store/core/platform/privileged_helper/privileged_helper_exception.dart';
import 'package:linglong_store/core/platform/privileged_helper/privileged_helper_protocol.dart';
import 'package:linglong_store/data/repositories/linglong_cli_repository_impl.dart';
import 'package:linglong_store/domain/models/install_progress.dart';
import 'package:linglong_store/domain/models/install_task.dart';
import 'package:linglong_store/domain/models/linglong_cli_capabilities.dart';

void main() {
  setUpAll(() async {
    await AppLogger.init();
  });
  group('LinglongCliCapabilities.supportsUpgradeDepsOnly', () {
    test('自 1.11.0 正式版开放，低版本、预发布和未知版本保持关闭', () {
      expect(
        LinglongCliCapabilities.fromVersion(null).supportsUpgradeDepsOnly,
        isFalse,
      );
      expect(
        LinglongCliCapabilities.fromVersion('1.10.9').supportsUpgradeDepsOnly,
        isFalse,
      );
      expect(
        LinglongCliCapabilities.fromVersion(
          '1.11.0-rc.1',
        ).supportsUpgradeDepsOnly,
        isFalse,
      );
      expect(
        LinglongCliCapabilities.fromVersion(
          'linyaps CLI version 1.11.0',
        ).supportsUpgradeDepsOnly,
        isTrue,
      );
      expect(
        LinglongCliCapabilities.fromVersion('1.11.0').supportsDiskAnalysis,
        isFalse,
      );
      expect(
        LinglongCliCapabilities.fromVersion('1.14.3').supportsUpgradeDepsOnly,
        isTrue,
      );
    });
  });

  group('PrivilegedHelperStartRequest deps-only 协议编码', () {
    test('单应用与全部应用依赖更新编码正确且严格校验 appId 边界', () {
      final singleLine = const PrivilegedHelperStartRequest(
        requestId: 'upgradeDeps_org.deepin.calc',
        operation: PrivilegedHelperOperation.upgradeDeps,
        appId: 'org.deepin.calc',
        force: false,
        noAutoPrune: true,
      ).encode();
      final singleJson = jsonDecode(singleLine.trim()) as Map<String, dynamic>;
      expect(singleJson['operation'], 'upgradeDeps');
      expect(singleJson['appId'], 'org.deepin.calc');
      expect(singleJson['noAutoPrune'], isTrue);
      expect(singleJson.containsKey('version'), isFalse);
      expect(singleJson.containsKey('force'), isFalse);

      final allLine = const PrivilegedHelperStartRequest(
        requestId: 'upgradeAllDeps___all_apps_deps__',
        operation: PrivilegedHelperOperation.upgradeAllDeps,
        appId: '',
        force: false,
      ).encode();
      final allJson = jsonDecode(allLine.trim()) as Map<String, dynamic>;
      expect(allJson['operation'], 'upgradeAllDeps');
      expect(allJson['appId'], '');

      expect(
        () => const PrivilegedHelperStartRequest(
          requestId: 'bad-single',
          operation: PrivilegedHelperOperation.upgradeDeps,
          appId: '',
          force: false,
        ).encode(),
        throwsA(isA<PrivilegedHelperProtocolException>()),
      );
      expect(
        () => const PrivilegedHelperStartRequest(
          requestId: 'bad-all',
          operation: PrivilegedHelperOperation.upgradeAllDeps,
          appId: 'org.deepin.calc',
          force: false,
        ).encode(),
        throwsA(isA<PrivilegedHelperProtocolException>()),
      );
    });
  });

  group('LinglongCliRepositoryImpl upgrade --deps-only', () {
    test('单应用仅更新依赖发送 --deps-only，本体版本不变时仍判定成功', () async {
      final capturedArgs = <List<String>>[];
      final repo = LinglongCliRepositoryImpl.withExecutor(
        execute: (args, {Duration timeout = const Duration(seconds: 30), String? processId, String? locale}) async {
          if (args.isNotEmpty && args.first == 'list') {
            return const CliOutput(
              exitCode: 0,
              stdout:
                  '[{"id":"org.deepin.calc","name":"Calc","version":"1.0.0"}]',
              stderr: '',
            );
          }
          return const CliOutput(exitCode: 0, stdout: '', stderr: '');
        },
        executeWithProgressAndProcess: (
          args, {
          String? processId,
          String? locale,
          void Function(Process process)? onProcessCreated,
        }) async* {
          capturedArgs.add(List<String>.from(args));
          yield const ProgressEvent(
            line: '{"message":"No dependency updates available"}',
            type: ProgressEventType.stdout,
          );
        },
        cancelWithSystemKill: (
          String processId, {
          int? pid,
          bool force = false,
        }) async => true,
      );

      final events = await repo
          .upgradeAppDependencies('org.deepin.calc', noAutoPrune: true)
          .toList();

      expect(capturedArgs, [
        ['upgrade', '--json', '--deps-only', 'org.deepin.calc', '--no-auto-prune'],
      ]);
      expect(events.last.status, InstallStatus.success);
      expect(events.last.appId, 'org.deepin.calc');
    });

    test('单应用目标缺失时直接失败且绝不执行无参 upgrade --deps-only', () async {
      var executed = false;
      final repo = LinglongCliRepositoryImpl.withExecutor(
        execute: (args, {Duration timeout = const Duration(seconds: 30), String? processId, String? locale}) async =>
            const CliOutput(exitCode: 0, stdout: '[]', stderr: ''),
        executeWithProgressAndProcess: (
          args, {
          String? processId,
          String? locale,
          void Function(Process process)? onProcessCreated,
        }) async* {
          executed = true;
        },
        cancelWithSystemKill: (
          String processId, {
          int? pid,
          bool force = false,
        }) async => true,
      );

      final events = await repo.upgradeAppDependencies('   ').toList();
      expect(executed, isFalse);
      expect(events.single.status, InstallStatus.failed);
      expect(events.single.failure?.diagnostic, contains('Missing target appId'));
    });

    test('全部应用依赖更新保留逐项错误诊断，个别失败时不因退出码为0误报成功', () async {
      final capturedArgs = <List<String>>[];
      final repo = LinglongCliRepositoryImpl.withExecutor(
        execute: (args, {Duration timeout = const Duration(seconds: 30), String? processId, String? locale}) async =>
            const CliOutput(exitCode: 0, stdout: '[]', stderr: ''),
        executeWithProgressAndProcess: (
          args, {
          String? processId,
          String? locale,
          void Function(Process process)? onProcessCreated,
        }) async* {
          capturedArgs.add(List<String>.from(args));
          yield const ProgressEvent(
            line: '{"message":"Upgrade success","percentage":100}',
            type: ProgressEventType.stdout,
          );
          yield const ProgressEvent(
            line: '{"code":3001,"message":"Failed to upgrade deps for org.demo.a"}',
            type: ProgressEventType.stdout,
          );
          yield const ProgressEvent(
            line: '{"code":3002,"message":"Failed to upgrade deps for org.demo.b"}',
            type: ProgressEventType.stdout,
          );
        },
        cancelWithSystemKill: (
          String processId, {
          int? pid,
          bool force = false,
        }) async => true,
      );

      final events = await repo.upgradeAllDependencies().toList();
      expect(capturedArgs, [
        ['upgrade', '--json', '--deps-only'],
      ]);
      expect(events.last.status, InstallStatus.failed);
      expect(
        events.last.failure?.diagnostic,
        contains('Failed to upgrade deps for org.demo.a'),
      );
      expect(
        events.last.failure?.diagnostic,
        contains('Failed to upgrade deps for org.demo.b'),
      );
    });

    test('经特权 helper 传输时明确传递 upgradeDeps 与 upgradeAllDeps 语义', () async {
      final fakeHelper = _RecordingHelperTransport();
      final repo = LinglongCliRepositoryImpl.withExecutor(
        execute: (args, {Duration timeout = const Duration(seconds: 30), String? processId, String? locale}) async {
          if (args.isNotEmpty && args.first == 'list') {
            return const CliOutput(
              exitCode: 0,
              stdout:
                  '[{"id":"org.deepin.calc","name":"Calc","version":"1.0.0"}]',
              stderr: '',
            );
          }
          return const CliOutput(exitCode: 0, stdout: '', stderr: '');
        },
        executeWithProgressAndProcess: (
          args, {
          String? processId,
          String? locale,
          void Function(Process process)? onProcessCreated,
        }) async* {},
        cancelWithSystemKill: (
          String processId, {
          int? pid,
          bool force = false,
        }) async => true,
        privilegedHelper: fakeHelper,
        helperTrustResolver: () async => true,
      );

      final singleEvents = await repo
          .upgradeAppDependencies('org.deepin.calc')
          .toList();
      expect(singleEvents.last.status, InstallStatus.success);
      expect(fakeHelper.requests.last.operation, PrivilegedHelperOperation.upgradeDeps);
      expect(fakeHelper.requests.last.appId, 'org.deepin.calc');

      final allEvents = await repo.upgradeAllDependencies(noAutoPrune: true).toList();
      expect(allEvents.last.status, InstallStatus.success);
      expect(fakeHelper.requests.last.operation, PrivilegedHelperOperation.upgradeAllDeps);
      expect(fakeHelper.requests.last.appId, '');
      expect(fakeHelper.requests.last.noAutoPrune, isTrue);
    });
  });
}

class _RecordingHelperTransport implements PrivilegedHelperTransport {
  final List<PrivilegedHelperStartRequest> requests = [];

  @override
  bool get hasActiveTask => false;

  @override
  Future<void> ensureStarted() async {}

  @override
  Stream<PrivilegedHelperTaskEvent> startTask(
    PrivilegedHelperStartRequest request,
  ) async* {
    requests.add(request);
    yield const PrivilegedHelperTaskLine(
      line: '{"message":"Already up to date"}',
      isStderr: false,
    );
    yield const PrivilegedHelperTaskExited(exitCode: 0, cancelRequested: false);
  }

  @override
  Future<bool> cancelTask(String requestId) async => true;

  @override
  Future<void> disposeSession() async {}
}
