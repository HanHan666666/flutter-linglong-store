import '../models/installed_app.dart';
import '../models/running_app.dart';
import '../models/install_progress.dart';
import '../models/install_task.dart';
import '../models/linglong_cli_failure.dart';

/// ll-cli 操作 Repository 接口
abstract class LinglongCliRepository {
  /// 获取已安装应用列表
  Future<List<InstalledApp>> getInstalledApps({
    bool includeBaseService = false,
  });

  /// 获取运行中进程
  Future<List<RunningApp>> getRunningApps();

  /// 安装应用（返回进度流）
  ///
  /// [appId] 应用ID
  /// [version] 目标版本，不指定则安装最新版
  /// [force] 是否强制重新安装
  /// [noAutoPrune] 由已确认版本能力和入队偏好冻结，只跳过未使用依赖清理。
  Stream<InstallProgress> installApp(
    String appId, {
    String? version,
    bool force = false,
    bool noAutoPrune = false,
  });

  /// 更新应用（返回进度流）
  ///
  /// 始终更新到最新版，不接受版本参数。
  Stream<InstallProgress> updateApp(String appId, {bool noAutoPrune = false});

  /// 仅更新单个已安装应用的依赖，保留应用本体版本（`ll-cli upgrade --deps-only <appId>`）。
  Stream<InstallProgress> upgradeAppDependencies(
    String appId, {
    bool noAutoPrune = false,
  });

  /// 更新本机全部已安装应用的依赖，保留各应用本体版本（`ll-cli upgrade --deps-only`）。
  Stream<InstallProgress> upgradeAllDependencies({bool noAutoPrune = false});

  /// 取消安装/更新任务
  ///
  /// 返回：
  /// - `true` - 取消成功
  /// - `false` - 没有正在进行的安装或取消失败
  ///
  /// 参考 Rust 版本的 `cancel_linglong_install` 实现：
  /// 1. 标记取消状态
  /// 2. 通过 pkexec 向本任务的精确 PID 发送 SIGTERM
  /// 3. 发送取消事件
  Future<bool> cancelOperation(String appId, {required InstallTaskKind kind});

  /// 卸载应用
  ///
  /// [version] 为可选精确版本号：
  /// - 传入具体版本时，卸载命令按 `appId/version` 精确匹配指定版本
  ///   （用于应用详情页历史版本列表的按版本卸载场景）。
  /// - 传 `null` 或空字符串时，卸载命令只使用 `appId`，由 ll-cli
  ///   自身解析目标（用于应用详情页头部“整体卸载”场景，此处不应
  ///   依赖详情接口返回的“最新版本号”，因为该版本号不一定对应
  ///   实际已安装实例）。
  /// [noAutoPrune] 不阻止旧应用替换或不可达对象回收，不能承诺保留历史版本。
  Future<void> uninstallApp(
    String appId,
    String? version, {
    bool noAutoPrune = false,
  });

  /// 运行应用
  Future<void> runApp(String appId);

  /// 停止应用
  Future<void> killApp(String appName);

  /// 创建桌面快捷方式
  Future<DesktopShortcutResult> createDesktopShortcut(String appId);

  /// 搜索版本
  Future<List<InstalledApp>> searchVersions(String appId);

  /// 清理废弃服务
  Future<void> pruneApps();

  /// 获取 ll-cli 版本
  Future<String> getLlCliVersion();
}
