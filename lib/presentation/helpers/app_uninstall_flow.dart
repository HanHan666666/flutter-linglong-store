import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/providers/app_uninstall_provider.dart';
import '../../application/services/app_uninstall_service.dart';
import '../../core/i18n/l10n/app_localizations.dart';
import '../../core/utils/app_notification_helpers.dart';
import '../../domain/models/installed_app.dart';
import '../../domain/models/uninstall_result.dart';
import '../widgets/app_data_dialog.dart';
import '../widgets/download_manager_dialog.dart';
import '../widgets/uninstall_blocked_dialog.dart';
import 'linglong_environment_access.dart';

/// 统一的卸载流程辅助类
///
/// 在 Presentation 层编排完整的卸载交互：
/// 1. 检查活跃安装/更新任务 -> 显示拦截弹窗
/// 2. 检查运行中实例 -> 显示对应的确认弹窗
/// 3. 调用 [AppUninstallService.executeUninstall] 执行
/// 4. 统一反馈卸载与回收结果
class AppUninstallFlow {
  /// 执行完整卸载流程
  ///
  /// [includeVersion] 透传给 [AppUninstallService.executeUninstall]，
  /// 控制 ll-cli 卸载命令是否精确携带 `app.version`：
  /// - 应用详情页头部“整体卸载”入口必须传 `false`，避免误用详情接口
  ///   返回的“最新版本号”卸载一个实际并未安装的版本。
  /// - 历史版本列表按版本精确卸载、我的应用列表按真实安装实例卸载时，
  ///   保持默认 `true`。
  ///
  /// 返回 `true` 表示卸载成功，`false` 表示取消或失败。
  static Future<bool> run(
    BuildContext context,
    InstalledApp app, {
    required WidgetRef ref,
    AppUninstallService? service,
    bool includeVersion = true,
  }) async {
    if (!context.mounted) return false;

    // 所有卸载入口共享环境检查，跳过启动提醒仅允许浏览，不能授权本机操作。
    if (!await ensureLinglongEnvironment(context, ref) || !context.mounted) {
      return false;
    }

    if (service != null) {
      return await _run(context, app, service, includeVersion);
    }

    // 卸载服务依赖自动释放的 Ref，弹窗确认及收尾期间须保持订阅。
    final subscription = ProviderScope.containerOf(
      context,
      listen: false,
    ).listen(appUninstallServiceProvider, (_, _) {});
    try {
      return await _run(context, app, subscription.read(), includeVersion);
    } finally {
      subscription.close();
    }
  }

  /// 保留运行中强制关闭确认，清理只接在卸载成功分支。
  static Future<bool> _run(
    BuildContext context,
    InstalledApp app,
    AppUninstallService service,
    bool includeVersion,
  ) async {
    // 1. 检查活跃任务拦截
    final blockingTask = service.getActiveBlockingTask();
    if (blockingTask != null) {
      final (taskName, taskId) = blockingTask;
      if (!context.mounted) return false;

      final action = await showUninstallBlockedDialog(
        context,
        activeTaskName: taskName,
        fallbackAppId: taskId,
      );

      if (!context.mounted) return false;

      if (action == UninstallBlockedAction.openDownloadManager) {
        await showDownloadManagerDialog(context);
      }

      return false;
    }

    final outcome = await showDialog<AppDataOutcome>(
      context: context,
      builder: (_) => AppDataDialog(
        app: app,
        running: service.getRunningInstances(app.appId).isNotEmpty,
        uninstall: () async {
          final task = service.getActiveBlockingTask();
          if (task != null) {
            return UninstallResultBlockedByInstall(task.$1, task.$2);
          }
          return service.executeUninstall(app, includeVersion: includeVersion);
        },
      ),
    );
    final result = outcome?.uninstall;
    if (result is UninstallResultSuccess) {
      if (context.mounted) {
        final message = AppLocalizations.of(
          context,
        )!.uninstallSuccess(app.name.isEmpty ? app.appId : app.name);
        if (outcome?.cleanup case final cleanup?) {
          notifyDataResult(context, cleanup, uninstalled: message);
        } else {
          showAppSuccess(context, message);
        }
      }
      return true;
    }
    if (result is UninstallResultBlockedByInstall && context.mounted) {
      final action = await showUninstallBlockedDialog(
        context,
        activeTaskName: result.activeTaskName,
        fallbackAppId: result.appId,
      );
      if (context.mounted &&
          action == UninstallBlockedAction.openDownloadManager) {
        await showDownloadManagerDialog(context);
      }
      return false;
    }

    if (result is UninstallResultKillFailed && context.mounted) {
      final l10n = AppLocalizations.of(context)!;
      showAppError(
        context,
        l10n.uninstallFailedWithError(l10n.appRunningMessage),
      );
      return false;
    }

    if (result is UninstallResultError && context.mounted) {
      final l10n = AppLocalizations.of(context)!;
      showAppError(context, l10n.uninstallFailedWithError(result.message));
      return false;
    }

    // 取消或拦截场景不弹错误提示
    return false;
  }
}
