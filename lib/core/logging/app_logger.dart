import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

import '../storage/app_xdg_paths.dart';

/// 日志文件最大容量 10 MB，超出后滚动轮转
const _kMaxFileSize = 10 * 1024 * 1024;

/// 保留的历史日志文件数量（.1, .2, .3），最多占用约 40MB
const _kMaxHistoryFiles = 3;

/// 应用日志服务
///
/// 同时输出到控制台和文件，文件达到 10MB 时自动滚动轮转。
class AppLogger {
  AppLogger._();

  static late final Logger _logger;

  /// 初始化日志
  static Future<void> init() async {
    final logFilePath = AppXdgPaths.resolveCurrentLogFilePath();

    _logger = Logger(
      // Release 模式下普通日志不捕获 StackTrace.current（避免高频日志产生大量
      // 堆栈字符串分配与正则解析开销），仅 error/fatal 保留 8 层堆栈用于排障。
      printer: PrettyPrinter(
        methodCount: kReleaseMode ? 0 : 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: !kReleaseMode,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
      ),
      output: _MultiOutput([
        ConsoleOutput(),
        if (logFilePath != null)
          _RollingFileOutput(
            filePath: logFilePath,
            maxFileSize: _kMaxFileSize,
            maxHistoryFiles: _kMaxHistoryFiles,
          ),
      ]),
    );
  }

  /// 调试日志
  static void debug(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  /// 信息日志
  static void info(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  /// 警告日志
  static void warning(
    dynamic message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  /// 错误日志
  static void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// 致命错误日志
  static void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }
}

/// 多目标输出：将日志同时分发到多个 [LogOutput]
class _MultiOutput extends LogOutput {
  final List<LogOutput> _outputs;

  _MultiOutput(this._outputs);

  @override
  Future<void> init() async {
    await Future.wait(_outputs.map((o) => o.init()));
  }

  @override
  void output(OutputEvent event) {
    for (final output in _outputs) {
      // 单个输出失败不影响其他输出
      try {
        output.output(event);
      } catch (_) {}
    }
  }

  @override
  Future<void> destroy() async {
    await Future.wait(_outputs.map((o) => o.destroy()));
  }
}

/// 滚动文件输出：日志写入文件，达到 [maxFileSize] 时自动轮转。
///
/// 轮转策略：当前日志文件达到大小上限后，
/// 删除最老的历史文件，依次重命名 .log.2 → .log.3, .log.1 → .log.2,
/// 当前文件 → .log.1，然后创建新的空日志文件继续写入。
class _RollingFileOutput extends LogOutput {
  final String filePath;
  final int maxFileSize;
  final int maxHistoryFiles;

  IOSink? _sink;
  int _writtenBytes = 0;

  _RollingFileOutput({
    required this.filePath,
    required this.maxFileSize,
    required this.maxHistoryFiles,
  });

  @override
  Future<void> init() async {
    // 确保日志目录存在
    final dir = Directory(File(filePath).parent.path);
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    _openSink();
  }

  @override
  void output(OutputEvent event) {
    final sink = _sink;
    if (sink == null) return;

    for (final line in event.lines) {
      sink.writeln(line);
      // 内存累加已写字节数，避免每条日志都同步调用 existsSync/lengthSync 阻塞主线程。
      _writtenBytes += utf8.encode(line).length + 1;
    }

    if (_writtenBytes >= maxFileSize) {
      _rotate();
    }
  }

  @override
  Future<void> destroy() async {
    await _sink?.flush();
    await _sink?.close();
    _sink = null;
  }

  /// 打开文件追加写入流并同步初始文件大小
  void _openSink() {
    final file = File(filePath);
    _writtenBytes = file.existsSync() ? file.lengthSync() : 0;
    _sink = file.openWrite(mode: FileMode.append);
  }

  /// 达到容量上限时执行滚动轮转
  void _rotate() {
    final file = File(filePath);
    if (!file.existsSync()) {
      _writtenBytes = 0;
      return;
    }

    // 先关闭当前写入流
    _sink?.close();

    // 删除最老的历史文件
    final oldest = File('$filePath.$maxHistoryFiles');
    if (oldest.existsSync()) {
      oldest.deleteSync();
    }

    // 依次重命名历史文件：.log.(n-1) → .log.n
    for (var i = maxHistoryFiles - 1; i >= 1; i--) {
      final src = File('$filePath.$i');
      if (src.existsSync()) {
        src.renameSync('$filePath.${i + 1}');
      }
    }

    // 当前日志文件重命名为 .log.1
    file.renameSync('$filePath.1');

    // 创建新的空日志文件并打开写入流
    _openSink();
  }
}
