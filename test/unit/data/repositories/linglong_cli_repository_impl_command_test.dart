import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/core/logging/app_logger.dart';
import 'package:linglong_store/core/platform/cli_executor.dart';
import 'package:linglong_store/data/repositories/linglong_cli_repository_impl.dart';
import 'package:linglong_store/domain/models/app_operation_failure.dart';
import 'package:linglong_store/domain/models/install_progress.dart';
import 'package:linglong_store/domain/models/install_task.dart';
import 'package:linglong_store/domain/models/linglong_cli_failure.dart';

class _RecordingCliExecutor {
  final List<List<String>> executeCalls = [];
  final List<List<String>> progressCalls = [];
  final List<String> cancelProcessIds = [];
  final List<bool> cancelForceValues = [];
  final List<int?> cancelPidValues = [];
  final Map<String, CliOutput> executeOutputsByCommand = {};
  final Map<String, List<CliOutput>> executeOutputSequencesByCommand = {};
  CliOutput nextExecuteOutput = const CliOutput(
    stdout: '[]',
    stderr: '',
    exitCode: 0,
  );
  bool cancelWithSystemKillResult = true;
  List<ProgressEvent> progressEvents = const [
    ProgressEvent(
      line: '{"message":"Install success"}',
      type: ProgressEventType.stdout,
    ),
  ];

  String _commandKey(List<String> args) => args.join(' ');

  Future<CliOutput> execute(
    List<String> args, {
    Duration timeout = kDefaultTimeout,
    String? processId,
    String? locale,
  }) async {
    executeCalls.add(List<String>.from(args));
    final commandKey = _commandKey(args);
    final queuedOutputs = executeOutputSequencesByCommand[commandKey];
    if (queuedOutputs != null && queuedOutputs.isNotEmpty) {
      return queuedOutputs.removeAt(0);
    }
    return executeOutputsByCommand[commandKey] ?? nextExecuteOutput;
  }

  Stream<ProgressEvent> executeWithProgressAndProcess(
    List<String> args, {
    String? processId,
    String? locale,
    void Function(Process process)? onProcessCreated,
  }) async* {
    progressCalls.add(List<String>.from(args));
    for (final event in progressEvents) {
      yield event;
    }
  }

  Future<bool> cancelWithSystemKill(
    String processId, {
    required int pid,
    bool force = false,
  }) async {
    cancelProcessIds.add(processId);
    cancelForceValues.add(force);
    cancelPidValues.add(pid);
    return cancelWithSystemKillResult;
  }
}

void main() {
  setUpAll(() async {
    await AppLogger.init();
  });

  group('LinglongCliRepositoryImpl command building', () {
    // 三类包操作必须保持同一清理策略，不能只适配普通安装而遗漏升级或卸载。
    test('未使用依赖保留策略透传安装升级卸载', () async {
      final executor = _RecordingCliExecutor();
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );
      await repository
          .installApp('org.example.demo', noAutoPrune: true)
          .drain<void>();
      await repository
          .updateApp('org.example.demo', noAutoPrune: true)
          .drain<void>();
      await repository.uninstallApp(
        'org.example.demo',
        '1.2.3',
        noAutoPrune: true,
      );
      expect(executor.progressCalls[0], [
        'install',
        '--json',
        'org.example.demo',
        '--no-auto-prune',
      ]);
      expect(executor.progressCalls[1], [
        'upgrade',
        '--json',
        'org.example.demo',
        '--no-auto-prune',
      ]);
      expect(executor.executeCalls.last, [
        'uninstall',
        'org.example.demo/1.2.3',
        '--no-auto-prune',
      ]);
    });

    test(
      'installApp without version uses install command without version suffix',
      () async {
        final executor = _RecordingCliExecutor();
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        await repository.installApp('org.example.demo').drain<void>();

        expect(executor.progressCalls, hasLength(1));
        expect(executor.progressCalls.single, [
          'install',
          '--json',
          'org.example.demo',
        ]);
      },
    );

    test(
      'installApp with version uses install command with version suffix',
      () async {
        final executor = _RecordingCliExecutor();
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        await repository
            .installApp('org.example.demo', version: '1.2.3')
            .drain<void>();

        expect(executor.progressCalls, hasLength(1));
        expect(executor.progressCalls.single, [
          'install',
          '--json',
          'org.example.demo/1.2.3',
        ]);
      },
    );

    test('installApp with force appends force flag', () async {
      final executor = _RecordingCliExecutor();
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      await repository
          .installApp('org.example.demo', version: '1.2.3', force: true)
          .drain<void>();

      expect(executor.progressCalls, hasLength(1));
      expect(executor.progressCalls.single, [
        'install',
        '--json',
        'org.example.demo/1.2.3',
        '--force',
      ]);
    });

    test(
      'versioned install fallback requires the target version to be installed',
      () async {
        final executor = _RecordingCliExecutor()
          ..progressEvents = const [
            ProgressEvent(
              line: '{"message":"Preparing install"}',
              type: ProgressEventType.stdout,
            ),
          ]
          ..executeOutputsByCommand['list --json'] = const CliOutput(
            stdout:
                '[{"appId":"org.example.demo","name":"Demo","version":"9.9.9"}]',
            stderr: '',
            exitCode: 0,
          );
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        final events = await repository
            .installApp('org.example.demo', version: '1.2.3')
            .toList();

        expect(events.last.status, InstallStatus.failed);
        expect(
          events.last.failure?.kind,
          AppOperationFailureKind.resultUnconfirmed,
        );
        expect(
          executor.executeCalls.any(
            (args) =>
                args.length == 2 && args[0] == 'list' && args[1] == '--json',
          ),
          isTrue,
        );
      },
    );

    test(
      'silent update fallback requires installed versions to actually change',
      () async {
        final executor = _RecordingCliExecutor()
          ..progressEvents = const [
            ProgressEvent(
              line: '{"message":"Preparing update"}',
              type: ProgressEventType.stdout,
            ),
          ]
          ..executeOutputSequencesByCommand['list --json'] = [
            const CliOutput(
              stdout:
                  '[{"appId":"org.example.demo","name":"Demo","version":"1.0.0"}]',
              stderr: '',
              exitCode: 0,
            ),
            const CliOutput(
              stdout:
                  '[{"appId":"org.example.demo","name":"Demo","version":"1.0.0"}]',
              stderr: '',
              exitCode: 0,
            ),
          ];
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        final events = await repository.updateApp('org.example.demo').toList();

        expect(events.last.status, InstallStatus.failed);
        expect(
          events.last.failure?.kind,
          AppOperationFailureKind.resultUnconfirmed,
        );
      },
    );

    for (final after in [
      '[]',
      '[{"appId":"org.example.demo","name":"Demo","version":"2.0.0"}]',
    ]) {
      test('静默更新复查目标是否仍存在 $after', () async {
        final executor = _RecordingCliExecutor()
          ..progressEvents = []
          ..executeOutputSequencesByCommand['list --json'] = [
            const CliOutput(
              stdout:
                  '[{"appId":"org.example.demo","name":"Demo","version":"1.0.0"}]',
              stderr: '',
              exitCode: 0,
            ),
            CliOutput(stdout: after, stderr: '', exitCode: 0),
          ];
        final repo = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );
        final events = await repo.updateApp('org.example.demo').toList();
        if (after == '[]') {
          expect(
            events.last.failure?.kind,
            AppOperationFailureKind.resultUnconfirmed,
          );
          expect(
            events.any((event) => event.status == InstallStatus.success),
            isFalse,
          );
        } else {
          expect(events.last.status, InstallStatus.success);
        }
      });
    }

    for (final code in [0, 1]) {
      test('全部依赖更新直连无输出，退出码 $code', () async {
        final executor = _RecordingCliExecutor();
        final repo = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess:
              (args, {processId, locale, onProcessCreated}) async* {
                // 用隔离子进程模拟 ll-cli，避免执行真实的依赖更新。
                final process = await Process.start('/bin/sh', [
                  '-c',
                  'exit $code',
                ]);
                onProcessCreated?.call(process);
                await process.exitCode;
              },
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );
        final result = await repo.upgradeAllDependencies().last;
        expect(
          result.status,
          code == 0 ? InstallStatus.success : InstallStatus.failed,
        );
        if (code != 0) {
          expect(result.failure?.diagnostic, contains('code $code'));
        }
      });
    }

    test('updateApp uses upgrade command without version suffix', () async {
      final executor = _RecordingCliExecutor();
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      await repository.updateApp('org.example.demo').drain<void>();

      expect(executor.progressCalls, hasLength(1));
      expect(executor.progressCalls.single, [
        'upgrade',
        '--json',
        'org.example.demo',
      ]);
    });

    test(
      'includes ll-cli json message for generic error code without generic wording',
      () async {
        const detail =
            'ostree_repo_pull_with_options [code 24]: Could not resolve hostname';
        final executor = _RecordingCliExecutor()
          ..progressEvents = const [
            ProgressEvent(
              line: '{"code":-1,"message":"$detail"}',
              type: ProgressEventType.stdout,
            ),
          ];
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        final events = await repository.installApp('org.example.demo').toList();

        expect(events.last.status, InstallStatus.failed);
        expect(events.last.failure?.kind, AppOperationFailureKind.cli);
        expect(events.last.failure?.cliCode, -1);
        expect(events.last.failure?.diagnostic, detail);
      },
    );

    test(
      'forwards observed dependency identity without changing global progress',
      () async {
        final executor = _RecordingCliExecutor()
          ..progressEvents = const [
            ProgressEvent(
              line:
                  '{"message":"Installing main:org.deepin.base/25.2.2/x86_64/binary","percentage":42}',
              type: ProgressEventType.stdout,
            ),
            ProgressEvent(
              line: '{"message":"Install success"}',
              type: ProgressEventType.stdout,
            ),
          ];
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        final events = await repository.installApp('org.example.demo').toList();

        final dependencyEvent = events.firstWhere(
          (event) => event.status == InstallStatus.installing,
        );
        expect(dependencyEvent.processingPackageId, 'org.deepin.base');
        expect(dependencyEvent.progress, closeTo(0.42, 0.0001));
        expect(events.last.status, InstallStatus.success);
        expect(events.last.processingPackageId, isNull);
      },
    );

    test(
      'forwards update dependency identity from message-only events',
      () async {
        final executor = _RecordingCliExecutor()
          ..progressEvents = const [
            ProgressEvent(
              line:
                  '{"message":"Updating main:org.deepin.runtime.dtk/25.2.2/x86_64/binary"}',
              type: ProgressEventType.stdout,
            ),
            ProgressEvent(
              line: '{"message":"Install success"}',
              type: ProgressEventType.stdout,
            ),
          ];
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        final events = await repository.updateApp('org.example.demo').toList();

        expect(
          events
              .firstWhere((event) => event.status == InstallStatus.installing)
              .processingPackageId,
          'org.deepin.runtime.dtk',
        );
      },
    );

    test('includes ll-cli json message for specific error code', () async {
      const detail = 'mirror unavailable while fetching object';
      final executor = _RecordingCliExecutor()
        ..progressEvents = const [
          ProgressEvent(
            line: '{"code":3001,"message":"$detail"}',
            type: ProgressEventType.stdout,
          ),
        ];
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      final events = await repository.installApp('org.example.demo').toList();

      expect(events.last.status, InstallStatus.failed);
      expect(events.last.failure?.kind, AppOperationFailureKind.cli);
      expect(events.last.failure?.cliCode, 3001);
      expect(events.last.failure?.diagnostic, detail);
    });

    test('preserves ll-cli json message bytes for diagnostic lookup', () async {
      const detail = '  RequestInteraction  ';
      final executor = _RecordingCliExecutor()
        ..progressEvents = const [
          ProgressEvent(
            line: '{"code":-1,"message":"$detail"}',
            type: ProgressEventType.stdout,
          ),
        ];
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      final events = await repository.installApp('org.example.demo').toList();

      expect(events.last.status, InstallStatus.failed);
      expect(events.last.failure?.diagnostic, equals(detail));
    });

    test('cancelOperation returns false when process PID is missing '
        '(process already ended)', () async {
      // cancelOperation 单独调用时 _activeProcessPids 为空（PID 只在
      // onProcessCreated 回调里记录）。PID 缺失表示进程已结束或竞态，
      // 按约定视为取消失败，保持任务为 Installing。
      final executor = _RecordingCliExecutor()
        ..cancelWithSystemKillResult = false;
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      final result = await repository.cancelOperation(
        'org.example.demo',
        kind: InstallTaskKind.install,
      );

      expect(result, isFalse);
      // PID 缺失时不应调用 cancelWithSystemKill（无法发信号）。
      expect(executor.cancelProcessIds, isEmpty);
    });

    test('uninstallApp falls back to stdout when stderr is empty', () async {
      final executor = _RecordingCliExecutor()
        ..nextExecuteOutput = const CliOutput(
          stdout: 'main:com.browser.softedge.stable/138.0.3351.95/x86_64',
          stderr: '',
          exitCode: 255,
        );
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      expect(
        () => repository.uninstallApp(
          'com.browser.softedge.stable',
          '138.0.3351.95',
        ),
        throwsA(
          isA<LinglongCliException>().having(
            (LinglongCliException error) => error.failure.diagnostic,
            'diagnostic',
            'main:com.browser.softedge.stable/138.0.3351.95/x86_64',
          ),
        ),
      );

      expect(executor.executeCalls, [
        ['uninstall', 'com.browser.softedge.stable/138.0.3351.95'],
      ]);
    });

    test(
      'uninstallApp omits version segment when version is null or empty',
      () async {
        // 应用详情页头部“整体卸载”入口不应携带版本号：ll-cli uninstall 只
        // 传 appId，交由其自行解析目标，避免拼接一个实际未安装的版本号。
        final executor = _RecordingCliExecutor()
          ..nextExecuteOutput = const CliOutput(
            stdout: '',
            stderr: '',
            exitCode: 0,
          );
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        await repository.uninstallApp('com.browser.softedge.stable', null);
        await repository.uninstallApp('com.browser.softedge.stable', '');

        expect(executor.executeCalls, [
          ['uninstall', 'com.browser.softedge.stable'],
          ['uninstall', 'com.browser.softedge.stable'],
        ]);
      },
    );

    test(
      'getInstalledApps distinguishes valid empty data from command failure',
      () async {
        final executor = _RecordingCliExecutor()
          ..executeOutputSequencesByCommand['list --json'] = [
            const CliOutput(stdout: '[]', stderr: '', exitCode: 0),
            const CliOutput(
              stdout: '',
              stderr: 'permission denied',
              exitCode: 126,
            ),
          ];
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        expect(await repository.getInstalledApps(), isEmpty);
        await expectLater(
          repository.getInstalledApps(),
          throwsA(
            isA<LinglongCliException>()
                .having(
                  (error) => error.failure.kind,
                  'kind',
                  LinglongCliFailureKind.permissionDenied,
                )
                .having((error) => error.failure.exitCode, 'exitCode', 126),
          ),
        );
      },
    );

    test('getInstalledApps reports malformed successful output', () async {
      final executor = _RecordingCliExecutor()
        ..executeOutputsByCommand['list --json'] = const CliOutput(
          stdout: 'not json',
          stderr: '',
          exitCode: 0,
        );
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      await expectLater(
        repository.getInstalledApps(),
        throwsA(
          isA<LinglongCliException>().having(
            (error) => error.failure.kind,
            'kind',
            LinglongCliFailureKind.invalidOutput,
          ),
        ),
      );
    });

    test('getRepositoryConfig parses json repo show output', () async {
      final executor = _RecordingCliExecutor()
        ..executeOutputsByCommand['--json repo show'] = const CliOutput(
          stdout:
              '{"defaultRepo":"stable","repos":[{"name":"stable","priority":0,"url":"https://mirror-repo-linglong.uniontech.com"}],"version":2}',
          stderr: '',
          exitCode: 0,
        );
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      final config = await repository.getRepositoryConfig();

      expect(config.defaultRepo, 'stable');
      expect(config.version, 2);
      expect(config.repos, hasLength(1));
      expect(config.repos.single.name, 'stable');
      expect(
        config.repos.single.url,
        'https://mirror-repo-linglong.uniontech.com',
      );
      expect(config.repos.single.priority, '0');
      expect(executor.executeCalls.first, ['--json', 'repo', 'show']);
    });

    test(
      'getRunningApps uses ll-cli json ps and enriches from list json',
      () async {
        final executor = _RecordingCliExecutor()
          ..executeOutputsByCommand['--json ps'] = const CliOutput(
            stdout:
                '[{"app":"org.deepin.calculator","containerId":"abc123","pid":1234}]',
            stderr: '',
            exitCode: 0,
          )
          ..executeOutputsByCommand['list --json --type=all'] = const CliOutput(
            stdout:
                '[{"id":"org.deepin.calculator","name":"deepin-calculator","version":"6.5.34.1","arch":["x86_64"],"channel":"main","runtime":"main:org.deepin.runtime.dtk/25.2.2/x86_64"}]',
            stderr: '',
            exitCode: 0,
          );
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        final runningApps = await repository.getRunningApps();

        expect(runningApps, hasLength(1));
        expect(runningApps.single.id, 'abc123');
        expect(runningApps.single.appId, 'org.deepin.calculator');
        expect(runningApps.single.name, 'deepin-calculator');
        expect(runningApps.single.version, '6.5.34.1');
        expect(runningApps.single.arch, 'x86_64');
        expect(runningApps.single.channel, 'main');
        expect(runningApps.single.source, 'main');
        expect(runningApps.single.pid, 1234);
        expect(executor.executeCalls, [
          ['--json', 'ps'],
          ['list', '--json', '--type=all'],
        ]);
      },
    );

    test('searchVersions uses ll-cli search json output', () async {
      final executor = _RecordingCliExecutor()
        ..executeOutputsByCommand['search org.deepin.calculator --json'] =
            const CliOutput(
              stdout:
                  '{"stable":[{"id":"org.deepin.calculator","name":"deepin-calculator","version":"6.5.34.1","arch":["x86_64"],"channel":"main","module":"binary"}]}',
              stderr: '',
              exitCode: 0,
            );
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      final versions = await repository.searchVersions('org.deepin.calculator');

      expect(versions, hasLength(1));
      expect(versions.single.appId, 'org.deepin.calculator');
      expect(versions.single.version, '6.5.34.1');
      expect(versions.single.repoName, 'stable');
      expect(executor.executeCalls, [
        ['search', 'org.deepin.calculator', '--json'],
      ]);
    });

    test('getRepositoryConfig falls back to ansi colored text output', () async {
      final executor = _RecordingCliExecutor()
        ..executeOutputsByCommand['--json repo show'] = const CliOutput(
          stdout: 'not json',
          stderr: '',
          exitCode: 0,
        )
        ..executeOutputsByCommand['repo show'] = const CliOutput(
          stdout:
              'Default: stable\n\u001B[38;5;214mName    Url                                         Alias   Priority  \u001B[0m\nstable  https://mirror-repo-linglong.uniontech.com  stable  0\n',
          stderr: '',
          exitCode: 0,
        );
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      final config = await repository.getRepositoryConfig();

      expect(config.defaultRepo, 'stable');
      expect(config.repos, hasLength(1));
      expect(config.repos.single.name, 'stable');
      expect(config.repos.single.alias, 'stable');
      expect(config.repos.single.priority, '0');
      expect(executor.executeCalls, [
        ['--json', 'repo', 'show'],
        ['repo', 'show'],
      ]);
    });

    test(
      'repository mutation methods build documented ll-cli commands',
      () async {
        final executor = _RecordingCliExecutor();
        final repository = LinglongCliRepositoryImpl.withExecutor(
          execute: executor.execute,
          executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
          cancelWithSystemKill: executor.cancelWithSystemKill,
        );

        await repository.addRepository(
          name: 'test',
          url: 'https://repo.example.com',
          alias: 'test-alias',
        );
        await repository.updateRepository(
          aliasOrName: 'test-alias',
          url: 'https://repo2.example.com',
        );
        await repository.setDefaultRepository('test-alias');
        await repository.setRepositoryPriority('test-alias', 50);
        await repository.setRepositoryMirror('test-alias', enabled: true);
        await repository.setRepositoryMirror('test-alias', enabled: false);
        await repository.removeRepository('test-alias');

        expect(executor.executeCalls, [
          [
            'repo',
            'add',
            '--alias',
            'test-alias',
            'test',
            'https://repo.example.com',
          ],
          ['repo', 'update', 'test-alias', 'https://repo2.example.com'],
          ['repo', 'set-default', 'test-alias'],
          ['repo', 'set-priority', 'test-alias', '50'],
          ['repo', 'enable-mirror', 'test-alias'],
          ['repo', 'disable-mirror', 'test-alias'],
          ['repo', 'remove', 'test-alias'],
        ]);
      },
    );
  });

  group('授权失败归类（docs/50 §7.3）', () {
    Future<InstallProgress> runInstallWithFailure(String jsonErrorLine) async {
      final executor = _RecordingCliExecutor()
        ..progressEvents = <ProgressEvent>[
          ProgressEvent(line: jsonErrorLine, type: ProgressEventType.stdout),
        ];
      final repository = LinglongCliRepositoryImpl.withExecutor(
        execute: executor.execute,
        executeWithProgressAndProcess: executor.executeWithProgressAndProcess,
        cancelWithSystemKill: executor.cancelWithSystemKill,
      );

      final events = await repository.installApp('org.example.demo').toList();
      return events.last;
    }

    test('PermissionDenied 错误码映射为授权被拒绝', () async {
      final failed = await runInstallWithFailure(
        '{"code":2,"message":"not authorized"}',
      );

      expect(failed.status, InstallStatus.failed);
      expect(failed.failure?.kind, AppOperationFailureKind.authorizationDenied);
      expect(failed.failure?.cliCode, 2);
    });

    test('通用 AccessDenied 文本同样按授权拒绝处理', () async {
      final failed = await runInstallWithFailure(
        '{"code":-1,"message":"Access denied by policy"}',
      );

      expect(failed.failure?.kind, AppOperationFailureKind.authorizationDenied);
    });

    test('明确的用户取消事实沿用 authorizationCancelled', () async {
      final failed = await runInstallWithFailure(
        '{"code":-1,"message":"Request dismissed by user"}',
      );

      expect(
        failed.failure?.kind,
        AppOperationFailureKind.authorizationCancelled,
      );
    });

    test('网络或下载失败不误归类为授权问题', () async {
      final failed = await runInstallWithFailure(
        '{"code":3001,"message":"Network error"}',
      );

      expect(failed.failure?.kind, AppOperationFailureKind.cli);
      expect(failed.failure?.cliCode, 3001);
    });
  });
}
