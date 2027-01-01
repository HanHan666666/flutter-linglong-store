import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../core/network/api_exceptions.dart';
import '../../domain/models/app_operation_failure.dart';
import '../../domain/models/linglong_env_check_result.dart';
import '../../domain/models/installed_app.dart';
import '../../domain/models/linglong_cli_failure.dart';
import '../../domain/models/running_app.dart';
import '../../domain/models/install_progress.dart';
import '../../domain/models/install_task.dart';
import '../../domain/models/linux_distribution.dart';
import '../../domain/models/linglong_repository_config.dart';
import '../../domain/models/polkit_rule_state.dart';
import '../../domain/models/privileged_helper_trust.dart';
import '../../domain/repositories/linglong_cli_repository.dart';
import '../../domain/repositories/linglong_repository_management_repository.dart';
import '../../core/platform/cli_executor.dart';
import '../../core/platform/privileged_helper/privileged_helper_client.dart';
import '../../core/platform/privileged_helper/privileged_helper_exception.dart';
import '../../core/platform/privileged_helper/privileged_helper_protocol.dart';
import '../../core/logging/app_logger.dart';
import '../mappers/cli_output_parser.dart';

typedef CliExecuteFn =
    Future<CliOutput> Function(
      List<String> args, {
      Duration timeout,
      String? processId,
      String? locale,
    });

typedef CliExecuteWithProgressAndProcessFn =
    Stream<ProgressEvent> Function(
      List<String> args, {
      String? processId,
      String? locale,
      void Function(Process process)? onProcessCreated,
    });

typedef CliCancelWithSystemKillFn =
    Future<bool> Function(String processId, {required int pid, bool force});

/// 取消普通 CLI 任务：向本进程自己启动的 ll-cli 发送 SIGTERM。
///
/// 免密安装路径下 ll-cli 由普通用户直接运行，取消只需要信号，不再需要
/// `pkexec kill`（docs/50 §7.2）；旧直连路径仍保留系统级精确取消。
typedef CliCancelProcessFn = bool Function(String processId, {bool force});

/// 安装类任务实际使用的执行路径（任务启动时绑定，取消时据此路由）。
enum _CliTaskTransport {
  /// docs/47 的特权 helper 会话。
  privilegedHelper,

  /// 免密开启后的普通用户 ll-cli（取消只发 SIGTERM）。
  passwordFreeCli,

  /// docs/51：helper 来源不可信（当前 bundle 非系统包管理器安装，如 AppImage、
  /// 解压 bundle、开发构建）时的普通用户 ll-cli 直连。授权由上游 daemon 的
  /// polkit 检查每任务触发一次；取消只向本进程自己启动的 ll-cli 发 SIGTERM。
  directCliFallback,

  /// 未注入 helper 的旧直连路径（测试替身/过渡期，取消保持 pkexec kill）。
  legacyDirectCli,
}

/// ll-cli Repository 实现
class LinglongCliRepositoryImpl
    implements LinglongCliRepository, LinglongRepositoryManagementRepository {
  LinglongCliRepositoryImpl({
    PrivilegedHelperTransport? privilegedHelper,
    PasswordFreeInstallModeReader? passwordFreeInstallModeReader,
    PrivilegedHelperTrustResolver? helperTrustResolver,
    CliCancelProcessFn? cancelProcess,
  }) : _execute = CliExecutor.execute,
       _executeWithProgressAndProcess =
           CliExecutor.executeWithProgressAndProcess,
       _cancelWithSystemKill = CliExecutor.cancelWithSystemKill,
       _cancelProcess = cancelProcess ?? CliExecutor.cancel,
       _privilegedHelper = privilegedHelper,
       _passwordFreeInstallModeReader = passwordFreeInstallModeReader,
       _helperTrustResolver = helperTrustResolver;

  LinglongCliRepositoryImpl.withExecutor({
    required CliExecuteFn execute,
    required CliExecuteWithProgressAndProcessFn executeWithProgressAndProcess,
    required CliCancelWithSystemKillFn cancelWithSystemKill,
    PrivilegedHelperTransport? privilegedHelper,
    PasswordFreeInstallModeReader? passwordFreeInstallModeReader,
    PrivilegedHelperTrustResolver? helperTrustResolver,
    CliCancelProcessFn? cancelProcess,
  }) : _execute = execute,
       _executeWithProgressAndProcess = executeWithProgressAndProcess,
       _cancelWithSystemKill = cancelWithSystemKill,
       _cancelProcess = cancelProcess ?? CliExecutor.cancel,
       _privilegedHelper = privilegedHelper,
       _passwordFreeInstallModeReader = passwordFreeInstallModeReader,
       _helperTrustResolver = helperTrustResolver;

  final CliExecuteFn _execute;
  final CliExecuteWithProgressAndProcessFn _executeWithProgressAndProcess;
  final CliCancelWithSystemKillFn _cancelWithSystemKill;

  /// 取消普通用户自己启动的 ll-cli（免密路径），默认走 [CliExecutor.cancel]。
  final CliCancelProcessFn _cancelProcess;

  /// 特权 helper 传输；null 时 install/update 保持旧直连路径（测试替身）。
  ///
  /// 生产装配必须传入应用级单例客户端（docs/47 §4.3）；本 Repository 所在
  /// provider 是 autoDispose，实例重建也必须复用同一个客户端。
  final PrivilegedHelperTransport? _privilegedHelper;

  /// 免密安装模式的只读快照读取器（docs/50 §7.1）。
  ///
  /// 由生产组合根注入：任务启动时同步取一次值并绑定到该任务；未注入时一律
  /// 使用特权 helper，保持既有行为。
  final PasswordFreeInstallModeReader? _passwordFreeInstallModeReader;

  /// 特权 helper 来源信任解析器（docs/51）。
  ///
  /// 返回 true 表示当前运行 bundle 可证明由系统包管理器安装（helper 位于
  /// root 属主安装树内、不可被当前用户替换）。由生产组合根注入"单次解析 +
  /// 会话内缓存"的实现；未注入或解析失败一律按不可信处理（fail closed），
  /// 回退普通用户直连，不得失败开放。
  final PrivilegedHelperTrustResolver? _helperTrustResolver;

  /// 任务执行路径绑定表：任务启动时写入，取消时按记录路由。
  ///
  /// 使用静态表与 [CliExecutor] 的进程表同理：Repository 实例可能被重建，
  /// 而取消必须绑定到启动该任务的实际路径，不能根据当前开关值、helper 是否
  /// 注入或 helper 是否仍存活临时推断（docs/50 §7.2）。
  static final Map<String, _CliTaskTransport> _taskTransports =
      <String, _CliTaskTransport>{};

  /// 取消标志
  final Map<String, bool> _cancelFlags = {};

  /// 运行进程面板专用的已装列表快照（含基础服务），配合 [_runningPanelSnapshotAt] 做 TTL 复用。
  ///
  /// 运行进程页每 3 秒轮询一次 `getRunningApps`，而它内部为了补齐进程元数据
  /// 每次都全量执行 `ll-cli list --json --type=all`（数百条大 JSON + 子进程），
  /// 是稳态下最大的周期性开销。已装列表在轮询窗口内几乎不变，这里按短 TTL
  /// 复用快照；卸载成功后主动失效，安装/更新场景的元数据最迟在 TTL 后自然收敛。
  /// 仅进程面板读取该缓存，installedAppsProvider 的刷新路径始终全量拉取。
  List<InstalledApp>? _runningPanelInstalledSnapshot;

  /// 快照生成时间；远超 TTL 视为无缓存。
  DateTime? _runningPanelSnapshotAt;

  /// 进程面板已装列表快照的复用时长。
  static const Duration _runningPanelSnapshotTtl = Duration(seconds: 15);

  /// 失效进程面板已装列表快照（卸载等确定改变已装集合的操作后调用）。
  void _invalidateRunningPanelSnapshot() {
    _runningPanelInstalledSnapshot = null;
    _runningPanelSnapshotAt = null;
  }

  /// 读取（或按 TTL 复用）进程面板所需的已装列表快照。
  Future<List<InstalledApp>> _installedAppsForRunningPanel() async {
    final snapshot = _runningPanelInstalledSnapshot;
    final snapshotAt = _runningPanelSnapshotAt;
    if (snapshot != null &&
        snapshotAt != null &&
        DateTime.now().difference(snapshotAt) < _runningPanelSnapshotTtl) {
      return snapshot;
    }

    final apps = await getInstalledApps(includeBaseService: true);
    _runningPanelInstalledSnapshot = apps;
    _runningPanelSnapshotAt = DateTime.now();
    return apps;
  }

  /// 把非零退出结果转换为稳定领域失败。
  LinglongCliException _commandOutputException(
    String command,
    CliOutput output,
  ) {
    final diagnostic = output.primaryMessage;
    final lowerDiagnostic = diagnostic.toLowerCase();
    final kind =
        output.exitCode == 127 ||
            lowerDiagnostic.contains('command not found') ||
            lowerDiagnostic.contains('no such file or directory')
        ? LinglongCliFailureKind.commandNotFound
        : output.exitCode == 126 ||
              output.exitCode == 13 ||
              lowerDiagnostic.contains('permission denied') ||
              lowerDiagnostic.contains('not authorized') ||
              lowerDiagnostic.contains('request dismissed')
        ? LinglongCliFailureKind.permissionDenied
        : LinglongCliFailureKind.commandFailed;
    return LinglongCliException(
      LinglongCliFailure(
        kind: kind,
        command: command,
        diagnostic: diagnostic.isEmpty ? null : diagnostic,
        exitCode: output.exitCode,
      ),
    );
  }

  /// 把 Platform/Core 异常翻译为 Domain 失败，防止上层依赖进程实现细节。
  LinglongCliException _domainException(String command, Object error) {
    if (error is LinglongCliException) {
      return error;
    }
    if (error is CliTimeoutException) {
      return LinglongCliException(
        LinglongCliFailure(
          kind: LinglongCliFailureKind.timeout,
          command: command,
          diagnostic: error.message,
        ),
      );
    }
    if (error is CliExecutionException) {
      return LinglongCliException(
        LinglongCliFailure(
          kind: LinglongCliFailureKind.commandFailed,
          command: command,
          diagnostic: error.message,
          exitCode: error.exitCode,
        ),
      );
    }
    if (error is ProcessException) {
      final kind = switch (error.errorCode) {
        2 => LinglongCliFailureKind.commandNotFound,
        13 => LinglongCliFailureKind.permissionDenied,
        _ => LinglongCliFailureKind.unexpected,
      };
      return LinglongCliException(
        LinglongCliFailure(
          kind: kind,
          command: command,
          diagnostic: error.message,
          exitCode: error.errorCode,
        ),
      );
    }
    if (error is FileSystemException) {
      return LinglongCliException(
        LinglongCliFailure(
          kind: LinglongCliFailureKind.filesystem,
          command: command,
          diagnostic: error.message,
        ),
      );
    }
    if (error is FormatException) {
      return LinglongCliException(
        LinglongCliFailure(
          kind: LinglongCliFailureKind.invalidOutput,
          command: command,
          diagnostic: error.message,
        ),
      );
    }
    return LinglongCliException(
      LinglongCliFailure(
        kind: LinglongCliFailureKind.unexpected,
        command: command,
        diagnostic: error.toString(),
      ),
    );
  }

  /// 在 Data 边界统一记录并转换普通命令异常。
  Future<T> _guardCommand<T>(
    String command,
    Future<T> Function() action,
  ) async {
    try {
      return await action();
    } catch (error, stack) {
      final exception = _domainException(command, error);
      AppLogger.error('[LinglongCli] $command 失败', exception, stack);
      throw exception;
    }
  }

  String _operationProcessId(String appId, InstallTaskKind kind) {
    return '${kind.name}_$appId';
  }

  void _setOperationCancelled(String appId, {InstallTaskKind? kind}) {
    if (kind == null) {
      for (final value in InstallTaskKind.values) {
        _cancelFlags[_operationProcessId(appId, value)] = true;
      }
      return;
    }
    _cancelFlags[_operationProcessId(appId, kind)] = true;
  }

  String _operationLabel(InstallTaskKind kind) {
    return switch (kind) {
      InstallTaskKind.install => 'install',
      InstallTaskKind.update => 'update',
      InstallTaskKind.upgradeDeps => 'upgrade-deps',
      InstallTaskKind.upgradeAllDeps => 'upgrade-all-deps',
    };
  }

  LinuxDistributionGuidanceScenario _guidanceScenarioForKind(
    InstallTaskKind kind,
  ) {
    return kind == InstallTaskKind.install
        ? LinuxDistributionGuidanceScenario.appInstallFailure
        : LinuxDistributionGuidanceScenario.appUpdateFailure;
  }

  InstallProgressEventType _mapEventType(ParsedJsonEvent? jsonEvent) {
    switch (jsonEvent?.eventType) {
      case JsonEventType.progress:
        return InstallProgressEventType.progress;
      case JsonEventType.error:
        return InstallProgressEventType.error;
      case JsonEventType.message:
        return InstallProgressEventType.message;
      case null:
        return InstallProgressEventType.message;
    }
  }

  String _extractRawMessage(String line, {ParsedJsonEvent? jsonEvent}) {
    return (jsonEvent?.message ?? line).trim();
  }

  Stream<InstallProgress> _runInstallLikeOperation(
    String appId, {
    required InstallTaskKind kind,
    String? version,
    bool force = false,
    bool noAutoPrune = false,
  }) async* {
    final trimmedAppId = appId.trim();
    // 单应用依赖更新缺少目标时立即停止，严禁无参数执行意外扩大到全部应用（#43）。
    if (kind == InstallTaskKind.upgradeDeps && trimmedAppId.isEmpty) {
      const diagnostic = 'Missing target appId for deps-only upgrade';
      yield InstallProgress(
        appId: appId,
        eventType: InstallProgressEventType.error,
        status: InstallStatus.failed,
        rawMessage: diagnostic,
        outputLine: diagnostic,
        failure: const AppOperationFailure(
          kind: AppOperationFailureKind.execution,
          diagnostic: diagnostic,
          guidanceScenario: LinuxDistributionGuidanceScenario.appUpdateFailure,
        ),
      );
      return;
    }

    final isDepsOnly =
        kind == InstallTaskKind.upgradeDeps ||
        kind == InstallTaskKind.upgradeAllDeps;
    final isAllDeps = kind == InstallTaskKind.upgradeAllDeps;
    final taskAppId = isAllDeps ? kUpgradeAllDepsTaskAppId : trimmedAppId;
    final processId = _operationProcessId(taskAppId, kind);
    final operationLabel = _operationLabel(kind);
    // 单应用操作记录执行前版本集合；全量依赖更新无单一应用目标。
    final installedVersionsBefore = isAllDeps
        ? null
        : await _getInstalledVersionsForApp(taskAppId);

    // 按操作类型构造显式白名单参数；依赖更新严格携带 --deps-only 且禁止回退普通 upgrade。
    final args = switch (kind) {
      InstallTaskKind.install => <String>[
        'install',
        '--json',
        version != null ? '$taskAppId/$version' : taskAppId,
        if (force) '--force',
      ],
      InstallTaskKind.update => <String>['upgrade', '--json', taskAppId],
      InstallTaskKind.upgradeDeps => <String>[
        'upgrade',
        '--json',
        '--deps-only',
        taskAppId,
      ],
      InstallTaskKind.upgradeAllDeps => <String>[
        'upgrade',
        '--json',
        '--deps-only',
      ],
    };
    // 能力门槛由 Application 冻结，默认不改变旧 CLI 的命令参数。
    if (noAutoPrune) args.add('--no-auto-prune');
    final commandLine = 'll-cli ${args.join(' ')}';

    // 每次开始新任务前重置该任务的取消标志。
    _cancelFlags[processId] = false;

    // 执行路径在任务开始时取一次快照并绑定到该任务（docs/50 §7.1、docs/51）：
    // 设置改变不会切换正在运行的任务，下一次任务使用新状态。传输优先级：
    // 免密开启 → 普通用户直连（无弹窗）；helper 来源可信（bundle 由系统包
    // 管理器安装）→ 特权 helper；helper 来源不可信（AppImage、解压 bundle、
    // 开发构建等）→ 普通用户直连（每任务一次系统授权）；未注入 helper
    // （测试替身/过渡期）→ 旧直连。任何一次任务失败都不自动切换执行路径重试。
    final usePasswordFreeCli = _passwordFreeInstallModeReader?.call() ?? false;
    final helper = _privilegedHelper;

    // 信任判定只服务 helper 传输选择：未注入 helper 或已走免密时不做探测。
    // 未注入解析器时按不可信处理（fail closed）：生产组合根必须注入
    // （docs/51 §4.2），漏注入只会让所有形态退化为每任务授权，不得静默恢复
    // "对不可验证来源使用特权 helper"的旧行为。
    var helperTrusted = false;
    final resolver = _helperTrustResolver;
    if (helper != null && !usePasswordFreeCli && resolver != null) {
      try {
        helperTrusted = await resolver();
      } catch (error, stackTrace) {
        // 探测失败按不可信处理：宁可让系统包形态退化为每任务授权，也不得把
        // "无法证明来源"的形态当作可信（docs/51：不得失败开放）。
        AppLogger.warning(
          '[LinglongCli] helper 信任探测失败，按不可信回退直连',
          error,
          stackTrace,
        );
        helperTrusted = false;
      }
    }

    final transport = usePasswordFreeCli
        ? _CliTaskTransport.passwordFreeCli
        : helper == null
        ? _CliTaskTransport.legacyDirectCli
        : helperTrusted
        ? _CliTaskTransport.privilegedHelper
        : _CliTaskTransport.directCliFallback;
    _taskTransports[processId] = transport;
    // docs/51 §4.5：记录传输绑定与信任判定结果，便于真机诊断（例如用户报告
    // "AppImage 每任务弹窗"时确认走的是直连回退）。
    AppLogger.info(
      '[LinglongCli] 任务传输绑定: $processId → ${transport.name}'
      '（helperTrusted=$helperTrusted）',
    );

    yield InstallProgress(
      appId: appId,
      eventType: InstallProgressEventType.message,
      status: InstallStatus.pending,
      messageCode: AppOperationMessageCode.preparing,
      outputLine: commandLine,
    );

    try {
      AppLogger.info('[LinglongCli] 开始$operationLabel: $commandLine');

      // 传输选择（docs/47 §4.3、docs/50 §7.1、docs/51）：生产默认走特权
      // helper（首次授权一次、后续复用、取消不再授权）；免密开启或 helper
      // 来源不可信（非包管理器形态）时以普通用户执行，不调用 ensureStarted，
      // 也不额外用 pkexec 包装，由上游 daemon 的 polkit 检查决定是否获准。
      // 两种来源的输出行继续走同一套 CliOutputParser 解析与安装前后复验。
      int? processExitCode;
      Future<int>? directExit;
      final Stream<String> lines;
      if (transport == _CliTaskTransport.privilegedHelper) {
        // async* 生成器：ensureStarted 与授权异常在流被监听时触发，
        // 由下方 await for 与本层 catch 统一承接。
        lines = _startHelperTaskLines(
          helper!,
          processId: processId,
          appId: isAllDeps ? '' : taskAppId,
          kind: kind,
          version: kind == InstallTaskKind.install ? version : null,
          force: force,
          noAutoPrune: noAutoPrune,
          onExited: (exitCode) => processExitCode = exitCode,
        );
      } else {
        lines = _executeWithProgressAndProcess(
          args,
          processId: processId,
          // 复用执行器的真实进程，空输出不能作为成功依据。
          onProcessCreated: (process) => directExit = process.exitCode,
        ).map((event) => event.line);
      }

      // ll-cli 的业务终态不等于进程退出；先缓存终态，待 helper exited 或
      // 直连进程退出后才交给队列，避免下一任务撞上仍被占用的 helper。
      InstallProgress? pendingTerminal;
      // 全部应用依赖更新时，上游可能个别应用失败但继续执行并最终退出码为 0；
      // 必须持续收集全部逐项错误诊断，禁止在首条完成/错误处截断后续输出（#43）。
      final batchFailureDiagnostics = <String>[];
      int? firstBatchErrorCode;
      AppOperationFailureKind? firstBatchFailureKind;
      String? lastRawMessage;

      await for (final line in lines) {
        if (!isAllDeps && pendingTerminal != null) {
          continue;
        }

        final jsonEvent = CliOutputParser.parseJsonLine(line);
        // 复用上面已解析的 JSON 事件，安装输出行高频到达，避免逐行二次 jsonDecode
        final progressInfo = CliOutputParser.parseInstallProgressFromEvent(
          jsonEvent,
          line,
        );
        final rawMessage = _extractRawMessage(line, jsonEvent: jsonEvent);
        if (rawMessage.isNotEmpty) {
          lastRawMessage = rawMessage;
        }

        if (progressInfo.phase == InstallPhase.downloading) {
          if (_cancelFlags[processId] != true) {
            yield InstallProgress(
              appId: taskAppId,
              eventType: _mapEventType(jsonEvent),
              status: InstallStatus.downloading,
              progress: progressInfo.progress,
              messageCode: progressInfo.messageCode,
              rawMessage: rawMessage,
              processingPackageId: progressInfo.processingPackageId,
              outputLine: line,
            );
          }
        } else if (progressInfo.phase == InstallPhase.installing) {
          if (_cancelFlags[processId] != true) {
            yield InstallProgress(
              appId: taskAppId,
              eventType: _mapEventType(jsonEvent),
              status: InstallStatus.installing,
              progress: progressInfo.progress,
              messageCode: progressInfo.messageCode,
              rawMessage: rawMessage,
              processingPackageId: progressInfo.processingPackageId,
              outputLine: line,
            );
          }
        } else if (progressInfo.phase == InstallPhase.completed) {
          if (isAllDeps) {
            // 批量依赖更新中单个应用完成不代表整体结束，继续记录进度与日志。
            if (_cancelFlags[processId] != true) {
              yield InstallProgress(
                appId: taskAppId,
                eventType: _mapEventType(jsonEvent),
                status: InstallStatus.installing,
                progress: progressInfo.progress,
                messageCode: progressInfo.messageCode,
                rawMessage: rawMessage,
                processingPackageId: progressInfo.processingPackageId,
                outputLine: line,
              );
            }
          } else {
            pendingTerminal = InstallProgress(
              appId: taskAppId,
              eventType: _mapEventType(jsonEvent),
              status: InstallStatus.success,
              progress: 100,
              messageCode: AppOperationMessageCode.completed,
              rawMessage: rawMessage.isNotEmpty ? rawMessage : null,
              outputLine: line,
            );
          }
        } else if (progressInfo.phase == InstallPhase.failed) {
          final errorCode = jsonEvent?.code;
          // 诊断匹配必须优先保留 JSON message 的逐字内容；rawMessage 还承担
          // 进度展示职责，会经过历史 trim 兼容，不能作为新诊断协议的首选值。
          final exactErrorMessage = jsonEvent?.message;
          final errorDetail =
              exactErrorMessage ??
              (rawMessage.isNotEmpty ? rawMessage : line.trim());
          final failureKind = _failureKindForCliError(
            cliCode: errorCode,
            diagnostic: errorDetail,
          );

          if (isAllDeps) {
            // 保留每条单项失败诊断，同时把原始行写入任务输出日志便于排障。
            if (errorDetail.isNotEmpty &&
                !batchFailureDiagnostics.contains(errorDetail)) {
              batchFailureDiagnostics.add(errorDetail);
            }
            firstBatchErrorCode ??= errorCode;
            firstBatchFailureKind ??= failureKind;
            if (_cancelFlags[processId] != true) {
              yield InstallProgress(
                appId: taskAppId,
                eventType: InstallProgressEventType.message,
                status: InstallStatus.installing,
                rawMessage: errorDetail,
                outputLine: line,
              );
            }
          } else {
            pendingTerminal = InstallProgress(
              appId: taskAppId,
              eventType: InstallProgressEventType.error,
              status: InstallStatus.failed,
              rawMessage: errorDetail,
              failure: AppOperationFailure(
                kind: failureKind,
                cliCode: errorCode,
                diagnostic: errorDetail,
                guidanceScenario: _guidanceScenarioForKind(kind),
              ),
              outputLine: line,
            );
          }
        } else if (isDepsOnly && line.trim().isNotEmpty) {
          // 依赖更新可能输出“无需更新”等普通信息行，透传给任务日志以保留逐项诊断。
          if (_cancelFlags[processId] != true) {
            yield InstallProgress(
              appId: taskAppId,
              eventType: _mapEventType(jsonEvent),
              status: InstallStatus.installing,
              rawMessage: rawMessage.isNotEmpty ? rawMessage : null,
              outputLine: line,
            );
          }
        }
      }

      processExitCode ??= await directExit;
      final cancelAccepted = _cancelFlags[processId] == true;
      if (isAllDeps) {
        if (cancelAccepted) {
          yield InstallProgress(
            appId: taskAppId,
            eventType: InstallProgressEventType.cancelled,
            status: InstallStatus.cancelled,
            outputLine: 'Operation cancelled by user',
          );
          return;
        }
        if (batchFailureDiagnostics.isNotEmpty) {
          final diagnostic = batchFailureDiagnostics.join('\n');
          yield InstallProgress(
            appId: taskAppId,
            eventType: InstallProgressEventType.error,
            status: InstallStatus.failed,
            rawMessage: diagnostic,
            outputLine: diagnostic,
            failure: AppOperationFailure(
              kind: firstBatchFailureKind ?? AppOperationFailureKind.cli,
              cliCode: firstBatchErrorCode,
              diagnostic: diagnostic,
              guidanceScenario: _guidanceScenarioForKind(kind),
            ),
          );
          return;
        }
        if (processExitCode != null && processExitCode != 0) {
          final diagnostic = [
            ?lastRawMessage,
            'll-cli exited with code $processExitCode',
          ].join('\n');
          yield InstallProgress(
            appId: taskAppId,
            eventType: InstallProgressEventType.error,
            status: InstallStatus.failed,
            rawMessage: diagnostic,
            outputLine: diagnostic,
            failure: AppOperationFailure(
              kind: AppOperationFailureKind.cli,
              diagnostic: diagnostic,
              guidanceScenario: _guidanceScenarioForKind(kind),
            ),
          );
          return;
        }
        yield InstallProgress(
          appId: taskAppId,
          eventType: InstallProgressEventType.progress,
          status: InstallStatus.success,
          progress: 100,
          messageCode: AppOperationMessageCode.completed,
          rawMessage: lastRawMessage,
          outputLine: 'All dependency upgrades completed',
        );
        return;
      }

      if (pendingTerminal case final terminal?) {
        // 已确认的业务成功优先于临界时刻到达的取消；普通明确失败无需复验。
        if (terminal.status == InstallStatus.success || !cancelAccepted) {
          yield terminal;
          return;
        }
      }

      if (kind == InstallTaskKind.upgradeDeps) {
        if (cancelAccepted) {
          yield InstallProgress(
            appId: taskAppId,
            eventType: InstallProgressEventType.cancelled,
            status: InstallStatus.cancelled,
            outputLine: 'Operation cancelled by user',
          );
          return;
        }
        if (processExitCode != null && processExitCode != 0) {
          final diagnostic = [
            ?lastRawMessage,
            'll-cli exited with code $processExitCode',
          ].join('\n');
          yield InstallProgress(
            appId: taskAppId,
            eventType: InstallProgressEventType.error,
            status: InstallStatus.failed,
            rawMessage: diagnostic,
            outputLine: diagnostic,
            failure: AppOperationFailure(
              kind: AppOperationFailureKind.cli,
              diagnostic: diagnostic,
              guidanceScenario: _guidanceScenarioForKind(kind),
            ),
          );
          return;
        }
        // 仅更新依赖时应用本体版本不变是预期结果，不能据此判定失败（#43）；
        // 只要目标应用仍存在且命令未报错退出，即视为执行成功。
        final installedAfter = await _getInstalledVersionsForApp(taskAppId);
        if (installedAfter.isNotEmpty) {
          yield InstallProgress(
            appId: taskAppId,
            eventType: InstallProgressEventType.progress,
            status: InstallStatus.success,
            progress: 100,
            messageCode: AppOperationMessageCode.completed,
            rawMessage: lastRawMessage,
            outputLine: 'Dependency upgrade completed',
          );
          return;
        }
      }

      // 取消已受理但传输尚未结束时不能发布 cancelled；退出后再核验是否落地。
      final confirmed = await _confirmInstalledTarget(
        taskAppId,
        kind: kind,
        version: kind == InstallTaskKind.install ? version : null,
        force: force,
        installedVersionsBefore: installedVersionsBefore,
      );

      if (confirmed) {
        yield InstallProgress(
          appId: taskAppId,
          eventType: InstallProgressEventType.progress,
          status: InstallStatus.success,
          progress: 100,
          messageCode: AppOperationMessageCode.completed,
          outputLine: 'Operation result confirmed',
        );
      } else if (cancelAccepted) {
        yield InstallProgress(
          appId: taskAppId,
          eventType: InstallProgressEventType.cancelled,
          status: InstallStatus.cancelled,
          outputLine: 'Operation cancelled by user',
        );
      } else {
        final targetRef = version != null && version.isNotEmpty
            ? '$taskAppId/$version'
            : taskAppId;
        final diagnostic =
            'Installed target not found after $operationLabel: $targetRef';

        yield InstallProgress(
          appId: taskAppId,
          eventType: InstallProgressEventType.error,
          status: InstallStatus.failed,
          rawMessage: diagnostic,
          outputLine: diagnostic,
          failure: AppOperationFailure(
            kind: AppOperationFailureKind.resultUnconfirmed,
            diagnostic: diagnostic,
            guidanceScenario: _guidanceScenarioForKind(kind),
          ),
        );
      }
    } on CliTimeoutException catch (e) {
      yield InstallProgress(
        appId: appId,
        eventType: InstallProgressEventType.error,
        status: InstallStatus.failed,
        outputLine: e.message,
        rawMessage: e.message,
        failure: AppOperationFailure(
          kind: AppOperationFailureKind.timeout,
          diagnostic: e.message,
          guidanceScenario: _guidanceScenarioForKind(kind),
        ),
      );
    } on PrivilegedHelperAuthorizationCancelledException {
      // 用户关闭授权对话框：稳定失败事实 + 队列授权门闩（§10.2）。
      yield _helperFailureProgress(
        appId,
        kind: kind,
        failureKind: AppOperationFailureKind.authorizationCancelled,
        diagnostic: 'pkexec authorization dismissed by user',
      );
    } on PrivilegedHelperBusyException catch (e) {
      // busy 是内部串行时序错误，不是授权组件故障，不得暂停后续任务的授权门闩。
      yield _helperFailureProgress(
        appId,
        kind: kind,
        failureKind: AppOperationFailureKind.execution,
        diagnostic: e.message,
      );
    } on PrivilegedHelperException catch (e) {
      // 授权组件不可用或会话中断：依赖更新无法凭本体版本证明成功，直接报 helper 不可用；
      // 安装与本体更新按既有口径先复验目标是否已落地（§8.2：中断 ≠ 取消成功）。
      final confirmed = isDepsOnly
          ? false
          : await _confirmInstalledTarget(
              taskAppId,
              kind: kind,
              version: kind == InstallTaskKind.install ? version : null,
              force: force,
              installedVersionsBefore: installedVersionsBefore,
            );
      if (confirmed) {
        yield InstallProgress(
          appId: appId,
          eventType: InstallProgressEventType.progress,
          status: InstallStatus.success,
          progress: 100,
          messageCode: AppOperationMessageCode.completed,
          outputLine: 'Operation result confirmed',
        );
      } else {
        yield _helperFailureProgress(
          appId,
          kind: kind,
          failureKind: AppOperationFailureKind.helperUnavailable,
          diagnostic: e.message,
        );
      }
    } on CliCancelledException {
      yield InstallProgress(
        appId: appId,
        eventType: InstallProgressEventType.cancelled,
        status: InstallStatus.cancelled,
        outputLine: 'Operation cancelled',
      );
    } catch (e, stack) {
      AppLogger.error('[LinglongCli] $operationLabel异常: $appId', e, stack);
      yield InstallProgress(
        appId: appId,
        eventType: InstallProgressEventType.error,
        status: InstallStatus.failed,
        outputLine: e.toString(),
        rawMessage: e.toString(),
        failure: AppOperationFailure(
          kind: AppOperationFailureKind.execution,
          diagnostic: e.toString(),
          guidanceScenario: _guidanceScenarioForKind(kind),
        ),
      );
    } finally {
      _taskTransports.remove(processId);
      _cancelFlags.remove(processId);
    }
  }

  /// 把 CLI 错误事实归类为稳定失败类型（docs/50 §7.3）。
  ///
  /// 识别依据是已核实的诊断契约：上游 `PermissionDenied` 的错误码为 2，
  /// 消息为 "not authorized"；D-Bus 层拒绝为 `AccessDenied`。不臆造 CLI 错误码，
  /// 也不把网络、仓库或下载失败误归类为授权问题。
  AppOperationFailureKind _failureKindForCliError({
    required int? cliCode,
    required String diagnostic,
  }) {
    final lower = diagnostic.toLowerCase();
    // 明确的用户取消事实优先沿用 authorizationCancelled。
    if (lower.contains('request dismissed') ||
        lower.contains('dismissed by user') ||
        lower.contains('authentication cancelled') ||
        lower.contains('authentication canceled')) {
      return AppOperationFailureKind.authorizationCancelled;
    }
    // linglong ErrorCode::PermissionDenied == 2（已核实）。
    if (cliCode == 2 ||
        lower.contains('not authorized') ||
        lower.contains('permission denied') ||
        lower.contains('access denied')) {
      return AppOperationFailureKind.authorizationDenied;
    }
    return AppOperationFailureKind.cli;
  }

  /// 建立特权 helper 任务并返回输出行流。
  ///
  /// ensureStarted 首次会触发一次 pkexec 授权；授权取消、组件不可用与
  /// ready 超时按 [PrivilegedHelperException] 向上抛，由调用方映射为稳定
  /// 失败事实。流在 exited 事件后结束；任务中会话中断以异常结束。
  Stream<String> _startHelperTaskLines(
    PrivilegedHelperTransport helper, {
    required String processId,
    required String appId,
    required InstallTaskKind kind,
    String? version,
    bool force = false,
    bool noAutoPrune = false,
    void Function(int exitCode)? onExited,
  }) async* {
    await helper.ensureStarted();
    final helperOperation = switch (kind) {
      InstallTaskKind.install => PrivilegedHelperOperation.install,
      InstallTaskKind.update => PrivilegedHelperOperation.update,
      InstallTaskKind.upgradeDeps => PrivilegedHelperOperation.upgradeDeps,
      InstallTaskKind.upgradeAllDeps => PrivilegedHelperOperation.upgradeAllDeps,
    };
    final events = helper.startTask(
      PrivilegedHelperStartRequest(
        requestId: processId,
        operation: helperOperation,
        appId: appId,
        version: kind == InstallTaskKind.install ? version : null,
        force: kind == InstallTaskKind.install && force,
        noAutoPrune: noAutoPrune,
      ),
    );
    await for (final event in events) {
      switch (event) {
        case PrivilegedHelperTaskLine(:final line):
          // 与旧直连路径一致：stdout/stderr 行都进入同一解析管道，ll-cli
          // --json 的阶段事件在 stdout，人类可读诊断在 stderr，由 parser 决定。
          yield line;
        case PrivilegedHelperTaskExited(:final exitCode):
          onExited?.call(exitCode);
          return;
      }
    }
  }

  /// helper 传输失败的统一进度事件构造（authorizationCancelled / helperUnavailable）。
  InstallProgress _helperFailureProgress(
    String appId, {
    required InstallTaskKind kind,
    required AppOperationFailureKind failureKind,
    required String diagnostic,
  }) {
    return InstallProgress(
      appId: appId,
      eventType: InstallProgressEventType.error,
      status: InstallStatus.failed,
      rawMessage: diagnostic,
      outputLine: diagnostic,
      failure: AppOperationFailure(
        kind: failureKind,
        diagnostic: diagnostic,
        guidanceScenario: _guidanceScenarioForKind(kind),
      ),
    );
  }

  Future<bool> _confirmInstalledTarget(
    String appId, {
    required InstallTaskKind kind,
    String? version,
    bool force = false,
    Set<String>? installedVersionsBefore,
  }) async {
    final installedVersionsAfter = await _getInstalledVersionsForApp(appId);

    if (kind == InstallTaskKind.update) {
      if (installedVersionsBefore == null || installedVersionsAfter.isEmpty) {
        return false;
      }
      return !_sameVersionSet(installedVersionsBefore, installedVersionsAfter);
    }

    if (version != null && version.isNotEmpty) {
      if (!installedVersionsAfter.contains(version)) {
        return false;
      }

      if (force &&
          installedVersionsBefore != null &&
          installedVersionsBefore.contains(version) &&
          _sameVersionSet(installedVersionsBefore, installedVersionsAfter)) {
        return false;
      }

      return true;
    }

    if (installedVersionsAfter.isEmpty) {
      return false;
    }

    if (installedVersionsBefore == null || installedVersionsBefore.isEmpty) {
      return true;
    }

    return !_sameVersionSet(installedVersionsBefore, installedVersionsAfter);
  }

  Future<Set<String>> _getInstalledVersionsForApp(String appId) async {
    final installedApps = await getInstalledApps();
    return installedApps
        .where((app) => app.appId == appId && app.version.isNotEmpty)
        .map((app) => app.version)
        .toSet();
  }

  bool _sameVersionSet(Set<String> left, Set<String> right) {
    return left.length == right.length && left.containsAll(right);
  }

  String _stripAnsi(String input) {
    return input.replaceAll(RegExp(r'\x1B\[[0-9;]*m'), '');
  }

  String? _stringValue(Object? value) {
    final stringValue = value?.toString().trim();
    return stringValue == null || stringValue.isEmpty ? null : stringValue;
  }

  int? _intValue(Object? value) {
    if (value is int) {
      return value;
    }
    return int.tryParse(value?.toString() ?? '');
  }

  LinglongRepoInfo? _mapRepoInfo(Map<String, dynamic> json) {
    final name = _stringValue(json['name'] ?? json['alias']);
    final url = _stringValue(json['url']);
    if (name == null || url == null) {
      return null;
    }

    return LinglongRepoInfo(
      name: name,
      url: url,
      alias: _stringValue(json['alias']),
      priority: _stringValue(json['priority']),
      // 文本回退及缺失字段没有开关证据，不能推断镜像已关闭。
      isMirrorEnabled: json['mirror_enabled'] is bool
          ? json['mirror_enabled'] as bool
          : null,
      region: json['region'] is String ? json['region'] as String : null,
    );
  }

  LinglongRepositoryConfig? _parseRepositoryConfigJson(String output) {
    try {
      final decoded = jsonDecode(output.trim());
      if (decoded is! Map<String, dynamic>) {
        return null;
      }

      final rawRepos = decoded['repos'];
      final repos = rawRepos is List<dynamic>
          ? rawRepos
                .whereType<Map<String, dynamic>>()
                .map(_mapRepoInfo)
                .whereType<LinglongRepoInfo>()
                .toList()
          : const <LinglongRepoInfo>[];

      return LinglongRepositoryConfig(
        defaultRepo: _stringValue(
          decoded['defaultRepo'] ??
              decoded['default_repo'] ??
              decoded['default'],
        ),
        version: _intValue(decoded['version']),
        repos: repos,
      );
    } catch (_) {
      return null;
    }
  }

  LinglongRepositoryConfig _parseRepositoryConfigText(String output) {
    final sanitizedOutput = _stripAnsi(output);
    final repos = <LinglongRepoInfo>[];
    String? defaultRepo;

    for (final rawLine in sanitizedOutput.split('\n')) {
      final line = rawLine.trim();
      if (line.isEmpty) {
        continue;
      }

      final defaultMatch = RegExp(
        r'^Default:\s*(.+)$',
        caseSensitive: false,
      ).firstMatch(line);
      if (defaultMatch != null) {
        defaultRepo = defaultMatch.group(1)?.trim();
        continue;
      }

      final lowerLine = line.toLowerCase();
      if (lowerLine.contains('name') && lowerLine.contains('url')) {
        continue;
      }

      final columns = line
          .split(RegExp(r'\s{2,}'))
          .map((part) => part.trim())
          .where((part) => part.isNotEmpty)
          .toList();
      if (columns.length < 2) {
        continue;
      }

      repos.add(
        LinglongRepoInfo(
          name: columns[0],
          url: columns[1],
          alias: columns.length > 2 ? columns[2] : null,
          priority: columns.length > 3 ? columns[3] : null,
        ),
      );
    }

    return LinglongRepositoryConfig(defaultRepo: defaultRepo, repos: repos);
  }

  Future<String> _runRepositoryCommand(List<String> args) async {
    return _guardCommand('repo', () async {
      final output = await _execute(args, timeout: kQueryTimeout);
      if (!output.success) {
        throw _commandOutputException('repo', output);
      }
      return output.stdout.trim();
    });
  }

  @override
  Future<LinglongRepositoryConfig> getRepositoryConfig() {
    return _guardCommand('repo show', () async {
      final jsonOutput = await _execute([
        '--json',
        'repo',
        'show',
      ], timeout: kQueryTimeout);
      if (jsonOutput.success) {
        final config = _parseRepositoryConfigJson(jsonOutput.stdout);
        if (config != null) {
          return config;
        }
      }

      final textOutput = await _execute([
        'repo',
        'show',
      ], timeout: kQueryTimeout);
      if (!textOutput.success) {
        throw _commandOutputException('repo show', textOutput);
      }

      final config = _parseRepositoryConfigText(textOutput.stdout);
      if (config.repos.isEmpty && config.defaultRepo == null) {
        throw const FormatException(
          'll-cli repo show output does not contain a repository',
        );
      }
      return config;
    });
  }

  @override
  Future<String> addRepository({
    required String name,
    required String url,
    String? alias,
  }) {
    return _runRepositoryCommand([
      'repo',
      'add',
      if (alias != null && alias.trim().isNotEmpty) ...['--alias', alias],
      name,
      url,
    ]);
  }

  @override
  Future<String> updateRepository({
    required String aliasOrName,
    required String url,
  }) {
    return _runRepositoryCommand(['repo', 'update', aliasOrName, url]);
  }

  @override
  Future<String> removeRepository(String aliasOrName) {
    return _runRepositoryCommand(['repo', 'remove', aliasOrName]);
  }

  @override
  Future<String> setDefaultRepository(String aliasOrName) {
    return _runRepositoryCommand(['repo', 'set-default', aliasOrName]);
  }

  @override
  Future<String> setRepositoryPriority(String aliasOrName, int priority) {
    return _runRepositoryCommand([
      'repo',
      'set-priority',
      aliasOrName,
      priority.toString(),
    ]);
  }

  @override
  Future<String> setRepositoryMirror(
    String aliasOrName, {
    required bool enabled,
    String? region,
  }) {
    // 上游直接把地区拼入 URL，调用方也必须拒绝结构性查询字符。
    if (enabled && region != null && !LinglongRepoInfo.isSafeMirrorRegion(region)) {
      throw ArgumentError.value(region, 'region', 'Unsafe mirror region code');
    }
    return _runRepositoryCommand([
      'repo',
      enabled ? 'enable-mirror' : 'disable-mirror',
      aliasOrName,
      // 关闭时保留上游已存地区；自动模式省略参数，让上游清除旧地区。
      if (enabled && region != null) ...['--region', region],
    ]);
  }

  @override
  Future<List<InstalledApp>> getInstalledApps({
    bool includeBaseService = false,
  }) {
    return _guardCommand('list', () async {
      final output = await _execute(
        includeBaseService
            ? ['list', '--json', '--type=all']
            : ['list', '--json'],
        timeout: kQueryTimeout,
      );

      if (!output.success) {
        throw _commandOutputException('list', output);
      }

      // list 全量输出是 CLI 最大的单体 JSON，且被运行进程页高频轮询；
      // 解析移入后台 isolate，避免主 isolate 周期性卡顿。
      final apps = await CliOutputParser.parseInstalledAppsInBackground(
        output.stdout,
      );

      // 过滤基础服务
      if (!includeBaseService) {
        // 与旧版 Rust 商店保持一致：默认仅展示 kind=app 的项目；
        // 若旧版/测试数据未携带 kind，则按普通应用兜底保留。
        return apps.where((app) => (app.kind ?? 'app') == 'app').toList();
      }

      return apps;
    });
  }

  @override
  Future<List<RunningApp>> getRunningApps() {
    return _guardCommand('ps', () async {
      final psOutput = await _execute(['--json', 'ps'], timeout: kQueryTimeout);

      if (!psOutput.success) {
        throw _commandOutputException('ps', psOutput);
      }

      final runningApps = CliOutputParser.parseRunningApps(psOutput.stdout);
      if (runningApps.isEmpty) {
        return const [];
      }

      // 与 Rust 版本保持一致：使用 list --json --type=all 的批量详情补齐
      // 版本、架构、渠道和来源，避免为每个进程额外执行一次外部命令。
      // 快照按短 TTL 复用，避免 3 秒轮询反复全量执行 list。
      final installedApps = await _installedAppsForRunningPanel();
      final installedByAppId = {
        for (final app in installedApps) app.appId: app,
      };

      return runningApps.map((app) {
        final installed = installedByAppId[app.appId];
        final source = _extractSource(installed?.runtime);
        return app.copyWith(
          name: installed != null && installed.name.isNotEmpty
              ? installed.name
              : app.appId,
          version: installed?.version ?? '',
          arch: installed?.arch ?? '',
          channel: installed?.channel ?? '',
          source: source,
          icon: installed?.icon,
        );
      }).toList();
    });
  }

  @override
  Stream<InstallProgress> installApp(
    String appId, {
    String? version,
    bool force = false,
    bool noAutoPrune = false,
  }) async* {
    yield* _runInstallLikeOperation(
      appId,
      kind: InstallTaskKind.install,
      version: version,
      force: force,
      noAutoPrune: noAutoPrune,
    );
  }

  @override
  Future<bool> cancelOperation(
    String appId, {
    required InstallTaskKind kind,
  }) async {
    final processId = _operationProcessId(appId, kind);
    final operationLabel = _operationLabel(kind);

    AppLogger.info('[LinglongCli] 开始取消$operationLabel: $appId');

    // 按任务启动时绑定的实际路径路由取消（docs/50 §7.2），不根据当前开关值、
    // helper 是否注入或 helper 是否仍存活来取消另一路任务。
    final transport = _taskTransports[processId];

    // 普通用户直连路径（免密与 docs/51 的 helper 不可信回退）：向本进程自己
    // 启动的普通 ll-cli 发 SIGTERM，由 CLI 的信号处理触发 cancelCurrentTask
    // → D-Bus Cancel；不复用旧 pkexec kill 分支，避免取消再次弹授权框，也不
    // 使用 killall、不杀 daemon。
    if (transport == _CliTaskTransport.passwordFreeCli ||
        transport == _CliTaskTransport.directCliFallback) {
      final accepted = _cancelProcess(processId);
      if (accepted) {
        _setOperationCancelled(appId, kind: kind);
        AppLogger.info('[LinglongCli] 已向普通 CLI 任务发送 SIGTERM: $appId');
      } else {
        // 信号失败、进程已退出或权限不足时不伪造 cancelled，任务保持运行。
        AppLogger.warning('[LinglongCli] 普通 CLI 取消信号未发送（进程已结束或权限不足）: $appId');
      }
      return accepted;
    }

    // 特权 helper 传输的活动任务：经 helper 的 requestId 取消，SIGTERM 由
    // root helper 直接发送，不再触发第二次 pkexec 授权（docs/47 §8.2）。
    final helper = _privilegedHelper;
    final helperOwnsTask =
        transport == _CliTaskTransport.privilegedHelper ||
        (transport == null && (helper?.hasActiveTask ?? false));
    if (helperOwnsTask) {
      if (helper == null || !helper.hasActiveTask) {
        // 没有经 helper 启动的任务（授权阶段被取消、尚未 start 或已退出）。
        AppLogger.warning(
          '[LinglongCli] 取消$operationLabel失败：helper 无活动任务: $appId',
        );
        return false;
      }
      final accepted = await helper.cancelTask(processId);
      if (accepted) {
        _setOperationCancelled(appId, kind: kind);
        AppLogger.info('[LinglongCli] 经 helper 取消$operationLabel已接受: $appId');
      } else {
        AppLogger.warning('[LinglongCli] helper 拒绝取消请求（任务可能已结束）: $appId');
      }
      return accepted;
    }

    // 旧直连路径（未注入 helper 的测试替身/过渡期）：保持精确 PID + pkexec kill。
    // 从 CliExecutor 的静态进程表读取该任务的 root ll-cli 进程 PID。
    //
    // 关键：必须用 CliExecutor 静态表，而非本实例的 _activeProcessPids。
    // 因为本 repository 所在的 provider 是 autoDispose，安装期间实例可能被
    // 销毁重建，导致实例字段丢失 PID。CliExecutor 的 _activeProcesses 是静态
    // 字段，且其清理绑定在进程真实退出（exitCode 回调）而非 stream 生命周期，
    // 只要 root ll-cli 进程还在跑，PID 就可查（详见 cli_executor.dart 注释）。
    final pid = CliExecutor.getProcessPid(processId);
    if (pid == null) {
      // PID 缺失：进程已真实退出（exitCode 回调已清理）或从未注册。
      // 视为取消失败，由上层 cancelTask 保持任务为 Installing（见 2026-05-31 约定）。
      AppLogger.warning(
        '[LinglongCli] 取消$operationLabel失败：未找到进程 PID（进程可能已结束）: $appId',
      );
      return false;
    }

    final success = await _cancelWithSystemKill(
      processId,
      pid: pid,
      force: true,
    );

    if (success) {
      // 只有系统级 kill 确认成功后，安装流才允许切换为 cancelled。
      _setOperationCancelled(appId);
      AppLogger.info('[LinglongCli] 取消$operationLabel成功: $appId');
    } else {
      AppLogger.warning(
        '[LinglongCli] 取消$operationLabel返回 false（系统级进程终止未成功）: $appId',
      );
    }

    return success;
  }

  @override
  Stream<InstallProgress> updateApp(
    String appId, {
    bool noAutoPrune = false,
  }) async* {
    // 升级和安装使用相同的清理偏好，但仍保留 upgrade 的版本语义。
    yield* _runInstallLikeOperation(
      appId,
      kind: InstallTaskKind.update,
      noAutoPrune: noAutoPrune,
    );
  }

  @override
  Stream<InstallProgress> upgradeAppDependencies(
    String appId, {
    bool noAutoPrune = false,
  }) async* {
    yield* _runInstallLikeOperation(
      appId,
      kind: InstallTaskKind.upgradeDeps,
      noAutoPrune: noAutoPrune,
    );
  }

  @override
  Stream<InstallProgress> upgradeAllDependencies({
    bool noAutoPrune = false,
  }) async* {
    yield* _runInstallLikeOperation(
      kUpgradeAllDepsTaskAppId,
      kind: InstallTaskKind.upgradeAllDeps,
      noAutoPrune: noAutoPrune,
    );
  }

  @override
  Future<void> uninstallApp(
    String appId,
    String? version, {
    bool noAutoPrune = false,
  }) {
    // version 为空时只传 appId，交由 ll-cli 自行解析目标（应用详情页头部
    // “整体卸载”场景）；version 非空时按 appId/version 精确卸载指定版本
    // （应用详情页历史版本列表场景）。ll-cli uninstall 会把 APP 解析为
    // FuzzyReference，两种形式均受支持。
    final hasVersion = version != null && version.isNotEmpty;
    final target = hasVersion ? '$appId/$version' : appId;

    return _guardCommand('uninstall', () async {
      AppLogger.info('[LinglongCli] 卸载应用: $target');

      final output = await _execute([
        'uninstall',
        target,
        // 仅控制未使用依赖，卸载目标及系统授权路径保持统一。
        if (noAutoPrune) '--no-auto-prune',
      ], timeout: const Duration(minutes: 5));

      if (output.success) {
        AppLogger.info('[LinglongCli] 卸载成功: $appId');
        // 卸载确定改变已装集合，立即失效进程面板快照
        _invalidateRunningPanelSnapshot();
        return;
      }

      throw _commandOutputException('uninstall', output);
    });
  }

  @override
  Future<void> runApp(String appId) {
    return _guardCommand('run', () async {
      AppLogger.info('[LinglongCli] 运行应用: $appId');

      // run 命令不等待完成，后台运行
      final process = await Process.start(
        'll-cli',
        ['run', appId],
        environment: {'LC_ALL': 'C.UTF-8', 'LANG': 'C.UTF-8'},
        mode: ProcessStartMode.detached,
      );

      // 不等待结果，直接返回
      AppLogger.info('[LinglongCli] 应用已启动: $appId (pid: ${process.pid})');
    });
  }

  @override
  Future<void> killApp(String appName) {
    return _guardCommand('kill', () async {
      AppLogger.info('[LinglongCli] 终止应用: $appName');

      CliOutput? lastOutput;
      for (var attempt = 1; attempt <= 5; attempt++) {
        final runningApps = await getRunningApps();
        final isStillRunning = runningApps.any((app) => app.appId == appName);
        if (!isStillRunning) {
          return;
        }

        lastOutput = await _execute([
          'kill',
          '-s',
          '9',
          appName,
        ], timeout: const Duration(seconds: 10));

        if (!lastOutput.success && attempt == 5) {
          throw _commandOutputException('kill', lastOutput);
        }

        if (attempt < 5) {
          await Future<void>.delayed(const Duration(seconds: 1));
        }
      }

      final runningApps = await getRunningApps();
      if (runningApps.any((app) => app.appId == appName)) {
        throw LinglongCliException(
          LinglongCliFailure(
            kind: LinglongCliFailureKind.commandFailed,
            command: 'kill',
            diagnostic: lastOutput?.primaryMessage.isNotEmpty == true
                ? lastOutput!.primaryMessage
                : 'Target process is still running after kill attempts',
            exitCode: lastOutput?.exitCode,
          ),
        );
      }
    });
  }

  String _extractSource(String? runtime) {
    if (runtime == null || runtime.isEmpty) {
      return '';
    }

    return runtime.split(':').first;
  }

  /// 根据 XDG Base Directory Specification 获取桌面目录路径
  ///
  /// 优先级顺序：
  /// 1. XDG_DESKTOP_DIR 环境变量
  /// 2. xdg-user-dir DESKTOP 命令
  /// 3. $XDG_CONFIG_HOME/user-dirs.dirs 配置文件
  /// 4. 默认 ~/Desktop
  Future<String> _getDesktopDirectory() async {
    final home = Platform.environment['HOME'];

    // 优先级1: XDG_DESKTOP_DIR 环境变量
    final xdgDesktop = Platform.environment['XDG_DESKTOP_DIR'];
    if (xdgDesktop != null && xdgDesktop.isNotEmpty) {
      final resolvedPath = _expandHome(xdgDesktop, home);
      if (_isUsableDesktopPath(resolvedPath)) {
        AppLogger.debug('[LinglongCli] 使用 XDG_DESKTOP_DIR: $resolvedPath');
        return resolvedPath;
      }
    }

    // 优先级2: 通过 xdg-user-dir 命令获取
    try {
      final result = await Process.run('xdg-user-dir', ['DESKTOP']);
      if (result.exitCode == 0) {
        final path = (result.stdout as String).trim();
        if (_isUsableDesktopPath(path)) {
          AppLogger.debug('[LinglongCli] 使用 xdg-user-dir: $path');
          return path;
        }
      }
    } catch (e) {
      AppLogger.debug('[LinglongCli] xdg-user-dir 命令不可用: $e');
    }

    // 优先级3: 按 XDG Base Directory 规范解析 user-dirs.dirs。
    try {
      if (home != null && home.isNotEmpty) {
        final configuredRoot = Platform.environment['XDG_CONFIG_HOME'];
        final configRoot =
            configuredRoot != null && configuredRoot.startsWith('/')
            ? _expandHome(configuredRoot, home)
            : '$home/.config';
        final userDirsFile = File('$configRoot/user-dirs.dirs');
        if (await userDirsFile.exists()) {
          final content = await userDirsFile.readAsString();
          final match = RegExp(
            r'XDG_DESKTOP_DIR="([^"]+)"',
          ).firstMatch(content);
          if (match != null) {
            final rawPath = match.group(1)!;
            final path = _expandHome(rawPath, home);
            if (_isUsableDesktopPath(path)) {
              AppLogger.debug('[LinglongCli] 使用 user-dirs.dirs: $path');
              return path;
            }
          }
        }
      }
    } catch (e) {
      AppLogger.debug('[LinglongCli] 解析 user-dirs.dirs 失败: $e');
    }

    // Fallback: 默认 ~/Desktop
    if (home == null || home.isEmpty) {
      throw const FileSystemException(
        'HOME is unavailable while resolving the XDG desktop directory',
      );
    }
    final fallbackPath = '$home/Desktop';
    AppLogger.debug('[LinglongCli] 使用 fallback 路径: $fallbackPath');
    return fallbackPath;
  }

  /// XDG 用户目录必须是绝对路径，并拒绝把文件直接写入根目录。
  bool _isUsableDesktopPath(String path) {
    return path.startsWith('/') && path != '/';
  }

  /// 展开 user-dirs.dirs 允许使用的 HOME 表达式。
  String _expandHome(String path, String? home) {
    if (home == null || home.isEmpty) {
      return path;
    }
    return path
        .replaceAll(r'\$HOME', home)
        .replaceAll(r'$HOME', home)
        .replaceFirst(RegExp(r'^~(?=/|$)'), home);
  }

  @override
  Future<DesktopShortcutResult> createDesktopShortcut(String appId) {
    return _guardCommand('create-desktop-shortcut', () async {
      AppLogger.info('[LinglongCli] 创建桌面快捷方式: $appId');

      // 1. 检查应用是否已安装
      final installedApps = await getInstalledApps();
      final isInstalled = installedApps.any((app) => app.appId == appId);
      if (!isInstalled) {
        throw LinglongCliException(
          LinglongCliFailure(
            kind: LinglongCliFailureKind.commandFailed,
            command: 'create-desktop-shortcut',
            diagnostic: 'Application is not installed: $appId',
          ),
        );
      }

      // 2. 使用 ll-cli content 获取应用导出的文件列表
      final output = await _execute([
        'content',
        appId,
      ], timeout: const Duration(seconds: 10));

      if (!output.success) {
        throw _commandOutputException('content', output);
      }

      // 3. 从输出中找到 .desktop 文件路径
      final lines = output.stdout.split('\n');
      String? desktopSource;
      for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.isNotEmpty && trimmed.endsWith('.desktop')) {
          desktopSource = trimmed;
          break;
        }
      }

      if (desktopSource == null) {
        throw LinglongCliException(
          LinglongCliFailure(
            kind: LinglongCliFailureKind.invalidOutput,
            command: 'content',
            diagnostic: 'No exported desktop file found for $appId',
          ),
        );
      }

      // 4. 根据 XDG 规范获取桌面目录路径
      final desktopDir = await _getDesktopDirectory();

      // 5. 确保桌面目录存在
      final desktopDirFile = Directory(desktopDir);
      if (!await desktopDirFile.exists()) {
        await desktopDirFile.create(recursive: true);
      }

      // 6. 构建目标路径
      final desktopFileName = desktopSource.split('/').last;
      final targetPath = '$desktopDir/$desktopFileName';

      // 7. 检查是否已存在
      final targetFile = File(targetPath);
      if (await targetFile.exists()) {
        return DesktopShortcutResult(
          path: targetPath,
          disposition: DesktopShortcutDisposition.alreadyExists,
        );
      }

      // 8. 复制 .desktop 文件到桌面
      final sourceFile = File(desktopSource);
      if (!await sourceFile.exists()) {
        throw FileSystemException(
          'Exported desktop file does not exist',
          desktopSource,
        );
      }
      await sourceFile.copy(targetPath);

      // 9. 设置可执行权限 (0o755)
      final chmodResult = await Process.run('chmod', ['755', targetPath]);
      if (chmodResult.exitCode != 0) {
        final diagnostic = chmodResult.stderr.toString().trim();
        throw FileSystemException(
          diagnostic.isEmpty
              ? 'Failed to mark desktop file as executable'
              : diagnostic,
          targetPath,
        );
      }

      AppLogger.info('[LinglongCli] 桌面快捷方式创建成功: $appId -> $targetPath');

      return DesktopShortcutResult(
        path: targetPath,
        disposition: DesktopShortcutDisposition.created,
      );
    });
  }

  @override
  Future<List<InstalledApp>> searchVersions(String appId) {
    return _guardCommand('search', () async {
      final output = await _execute([
        'search',
        appId,
        '--json',
      ], timeout: kQueryTimeout);

      if (!output.success) {
        throw _commandOutputException('search', output);
      }

      return CliOutputParser.parseSearchResults(output.stdout);
    });
  }

  @override
  Future<void> pruneApps() {
    return _guardCommand('prune', () async {
      AppLogger.info('[LinglongCli] 开始清理废弃服务');

      final output = await _execute([
        'prune',
      ], timeout: const Duration(minutes: 5));

      if (output.success) {
        // 清理废弃服务同样改变已装集合，失效进程面板快照
        _invalidateRunningPanelSnapshot();
        return;
      }

      throw _commandOutputException('prune', output);
    });
  }

  @override
  Future<String> getLlCliVersion() {
    return _guardCommand('version', () async {
      final output = await _execute([
        '--version',
      ], timeout: const Duration(seconds: 5));

      if (!output.success) {
        throw _commandOutputException('version', output);
      }

      final version = output.stdout.trim();
      if (version.isEmpty) {
        throw const FormatException('ll-cli version output is empty');
      }
      return version;
    });
  }
}
