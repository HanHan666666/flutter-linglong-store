import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'app_operation_failure.dart';
import 'app_operation_target_snapshot.dart';
import 'install_progress.dart';

part 'install_task.freezed.dart';
part 'install_task.g.dart';

/// 更新全部应用依赖任务的稳定哨兵标识，不对应任何真实应用 ID。
const String kUpgradeAllDepsTaskAppId = '__all_apps_deps__';

/// 队列任务类型。
///
/// `install`、`update`、`upgradeDeps` 和 `upgradeAllDeps` 共用同一套串行状态机，
/// 但在执行命令、完成核验、取消文案和成功文案上必须显式区分，避免依赖调用方猜测。
enum InstallTaskKind { install, update, upgradeDeps, upgradeAllDeps }

/// 安装任务状态机
///
/// 状态流转：
/// pending → installing → success/failed/cancelled
///
/// 严格串行安装：同一时间只允许一个安装任务执行
/// 失败隔离：单个任务失败不影响队列中其他任务
@freezed
sealed class InstallTask with _$InstallTask {
  const factory InstallTask({
    /// 唯一任务ID
    required String id,

    /// 应用ID
    required String appId,

    /// 应用名称
    required String appName,

    /// 应用图标URL
    String? icon,

    /// 队列任务类型
    @Default(InstallTaskKind.install) InstallTaskKind kind,

    /// 所属批次 ID；单任务和人工重试不属于批次。
    String? batchId,

    /// 入队时冻结的完整目标身份。
    ///
    /// 旧版持久化任务可能为空，恢复时必须按中断处理，禁止仅凭 appId
    /// 乐观判断更新已经成功。
    AppOperationTargetSnapshot? target,

    /// 目标版本
    String? version,

    /// 是否强制安装
    @Default(false) bool force,

    /// 入队时冻结的依赖清理策略，重试复用；旧快照缺字段时使用上游默认。
    @Default(false) bool noAutoPrune,

    /// 当前状态
    @Default(InstallStatus.pending) InstallStatus status,

    /// 安装进度（`0.0..1.0` 比例值，由 [progressValue] 归一化后供 UI 消费）。
    @Default(0.0) double progress,

    /// 旧快照中的状态文案；新任务不得写入本地化字符串。
    String? message,

    /// 可在当前语言下重新格式化的稳定阶段代码。
    AppOperationMessageCode? messageCode,

    /// 安装链路中保留的原始 message 文本，用于诊断。
    String? rawMessage,

    /// 当前任务累计的 ll-cli 命令与原始输出，随下载中心 item 生命周期保存。
    @Default('') String commandOutput,

    /// 按实际 CLI 输出顺序观察到的依赖 ID；不代表完整依赖树或安装成功。
    @Default(<String>[]) List<String> observedDependencyIds,

    /// 最近一条明确的依赖处理身份；未知阶段保持为空，不能推断逐项百分比。
    String? activeDependencyId,

    /// ll-cli 最近明确报告的处理包 ID，包含父应用；不以任务 appId 猜测当前阶段。
    String? currentProcessingPackageId,

    /// 旧快照中的错误文案；新任务不得写入本地化字符串。
    String? errorMessage,

    /// 错误代码
    int? errorCode,

    /// 错误详情
    String? errorDetail,

    /// 与 locale 无关的结构化失败事实。
    AppOperationFailure? failure,

    /// 任务创建时间戳
    required int createdAt,

    /// 任务开始时间戳
    int? startedAt,

    /// 任务完成时间戳
    int? finishedAt,
  }) = _InstallTask;

  factory InstallTask.fromJson(Map<String, dynamic> json) =>
      _$InstallTaskFromJson(json);
}

/// 从 rawMessage 尾部提取 CLI 速度信息的正则。
///
/// 匹配格式：`[90.56MB/s]`、`[256.17KB/s]`、`[45.25B/s]` 等。
final _cliSpeedRegex = RegExp(r'\[(\d+\.?\d*\s*(?:B|KB|MB|GB)/s)\]$');

/// InstallTask 扩展方法
extension InstallTaskX on InstallTask {
  /// 是否为应用本体更新任务。
  bool get isUpdateTask => kind == InstallTaskKind.update;

  /// 是否为单应用仅更新依赖任务。
  bool get isUpgradeDepsTask => kind == InstallTaskKind.upgradeDeps;

  /// 是否为全部应用仅更新依赖任务。
  bool get isUpgradeAllDepsTask => kind == InstallTaskKind.upgradeAllDeps;

  /// 是否为仅更新依赖类任务（单应用或全部应用）。
  bool get isDepsOnlyTask => isUpgradeDepsTask || isUpgradeAllDepsTask;

  /// 是否为升级类任务（应用本体更新或仅更新依赖），用于错误引导场景等共用语义。
  bool get isUpgradeLikeTask => isUpdateTask || isDepsOnlyTask;

  /// 是否正在处理中
  bool get isProcessing => status == InstallStatus.installing;

  /// 是否已完成（成功或失败）
  bool get isCompleted =>
      status == InstallStatus.success ||
      status == InstallStatus.failed ||
      status == InstallStatus.cancelled ||
      status == InstallStatus.interrupted;

  /// 是否失败
  bool get isFailed => status == InstallStatus.failed;

  /// 是否成功
  bool get isSuccess => status == InstallStatus.success;

  /// 归一化后的进度值，统一转换为 `0.0..1.0` 供 UI 进度组件消费。
  double get progressValue {
    final raw = progress.isNaN ? 0.0 : progress;
    final normalized = raw > 1 ? raw / 100 : raw;
    return normalized.clamp(0.0, 1.0);
  }

  /// 百分比文案（基于归一化后的 [progressValue] 计算）。
  String get progressPercentLabel =>
      '${(progressValue * 100).round().clamp(0, 100)}%';

  /// 推断任务真正开始执行的时间。
  DateTime? get executionStartedAt {
    final timestamp = startedAt ?? createdAt;
    if (timestamp <= 0) {
      return null;
    }
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  /// 从 rawMessage 中提取 CLI 返回的下载速度（如 `"90.56MB/s"`）。
  ///
  /// 新版 ll-cli 在 message 尾部附加 `[90.56MB/s]` 格式的速度标记，
  /// 此方法提取纯速度文本。旧版 ll-cli 无此标记时返回 `null`。
  String? get cliSpeed {
    final raw = rawMessage;
    if (raw == null || raw.isEmpty) return null;
    return _cliSpeedRegex.firstMatch(raw)?.group(1);
  }

  /// 对旧任务或异常任务兜底，避免把整段 JSON 原文直接渲染到 UI。
  ///
  /// 同时去除 CLI 速度标记 `[XX/s]`，避免消息和速度区域重复展示。
  String? get displayMessage {
    final normalizedMessage = _extractMessageText(message);
    final normalizedRawMessage = _extractMessageText(rawMessage);
    final source =
        _isEllipsizedPrefixOf(normalizedMessage, normalizedRawMessage)
        // 兼容旧版本持久化的 50 字符省略文案，Tooltip 和复制必须回到完整原文。
        ? normalizedRawMessage
        : normalizedMessage;
    return _stripSpeedSuffix(source);
  }

  /// 保留原始 message 里的纯文本内容，供诊断或次级展示使用。
  String? get displayRawMessage => _extractMessageText(rawMessage);

  /// 提供给后端错误解决方案匹配的 ll-cli 原始 message。
  ///
  /// 新任务的 [errorDetail] 已是解析器逐字保留的 ll-cli message，因此禁止
  /// trim、JSON 重解析或其他本地适配。只有旧任务缺少 errorDetail 时，才使用
  /// 历史兼容提取逻辑读取 rawMessage/errorMessage。
  String? get diagnosticMessage {
    final structuredDiagnostic = failure?.diagnostic;
    if (structuredDiagnostic != null && structuredDiagnostic.isNotEmpty) {
      return structuredDiagnostic;
    }
    final exactMessage = errorDetail;
    if (exactMessage != null && exactMessage.isNotEmpty) {
      return exactMessage;
    }
    return displayRawMessage ?? _extractMessageText(errorMessage);
  }

  /// 是否需要提示“安装较慢，可能在处理依赖”。
  bool shouldShowSlowInstallHint(
    DateTime now, {
    Duration threshold = const Duration(seconds: 30),
  }) {
    if (status != InstallStatus.installing) {
      return false;
    }
    if (progressValue < 0.95) {
      return false;
    }
    final startedAtTime = executionStartedAt;
    if (startedAtTime == null) {
      return false;
    }
    return now.difference(startedAtTime) >= threshold;
  }

  /// 转换为 JSON 字符串（用于持久化）
  String toJsonString() => toJson().toString();

  static String? _extractMessageText(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<String, dynamic>) {
        final message = decoded['message']?.toString().trim();
        if (message != null && message.isNotEmpty) {
          return message;
        }
      }
    } catch (_) {
      // 非 JSON 字符串按普通文案处理。
    }

    return trimmed;
  }

  static bool _isEllipsizedPrefixOf(String? value, String? fullValue) {
    if (value == null || fullValue == null || !value.endsWith('...')) {
      return false;
    }
    final prefix = value.substring(0, value.length - 3);
    return fullValue.length > value.length && fullValue.startsWith(prefix);
  }

  /// 去除消息尾部的 CLI 速度标记 `[XX MB/s]`。
  static String? _stripSpeedSuffix(String? text) {
    if (text == null || text.isEmpty) return text;
    return text.replaceAll(RegExp(r'\s*\[\d+\.?\d*\s*(?:B|KB|MB|GB)/s\]$'), '');
  }
}
