/// 统一预览私有数据。空选择仍可正常卸载，其他入口必须明确勾选才能回收。
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/app_data_provider.dart';
import '../../application/providers/installed_apps_provider.dart';
import '../../core/accessibility/accessibility.dart';
import '../../core/config/theme.dart';
import '../../core/i18n/l10n/app_localizations.dart';
import '../../core/utils/app_notification_helpers.dart';
import '../../core/utils/format_utils.dart';
import '../../domain/models/app_local_data.dart';
import '../../domain/models/installed_app.dart';
import '../../domain/models/uninstall_result.dart';
import 'app_icon.dart';
import 'linglong_environment_management/disk_analysis_tab.dart'
    show AnalysisErrorPanel;

/// 清理和卸载的结果独立，部分失败不能覆盖已经成功的包操作。
typedef AppDataOutcome = ({
  UninstallResult? uninstall,
  LocalDataResult? cleanup,
});

/// 所有入口一致提示回收站语义，不把文件大小误报为已释放空间。
void notifyDataResult(
  BuildContext context,
  LocalDataResult result, {
  String? uninstalled,
}) {
  final l = AppLocalizations.of(context)!;
  final message = switch (result) {
    LocalDataResult.moved => l.localMoved,
    LocalDataResult.partial => l.localPartial,
    LocalDataResult.retained => l.localRetained,
    LocalDataResult.inUse => l.localBusy,
  };
  final notify = result == LocalDataResult.moved
      ? showAppSuccess
      : showAppWarning;
  notify(context, uninstalled == null ? message : '$uninstalled\n$message');
}

/// 统一将私有目录类别映射为本地化展示名称。
String _kindLabel(AppLocalizations l, LocalDataKind kind) => switch (kind) {
  LocalDataKind.cache => l.localCache,
  LocalDataKind.config => l.localPrefs,
  LocalDataKind.state => l.localState,
  LocalDataKind.data => l.localContent,
};

/// 文件逻辑大小仅用于确认选择。
String _total(Iterable<LocalDataItem> rows) => FormatUtils.formatFileSize(
  rows.fold<int>(0, (sum, item) => sum + item.bytes),
);

/// 已安装应用的缓存管理或历史残留入口。仅打开时才枚举历史数据。
Future<void> _manage(BuildContext context, InstalledApp? app) async {
  final outcome = await showDialog<AppDataOutcome>(
    context: context,
    builder: (_) => AppDataDialog(app: app),
  );
  if (context.mounted && outcome?.cleanup != null) {
    notifyDataResult(context, outcome!.cleanup!);
  }
}

/// 详情只在有私有数据时展示明细卡片，环境管理固定提供手动检查入口。
class AppDataEntry extends ConsumerWidget {
  const AppDataEntry({this.app, super.key});

  /// 非空表示单应用「空间与依赖」内的本地数据入口，空值表示全局历史残留入口。
  final InstalledApp? app;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l = AppLocalizations.of(context)!;
    final id = app?.appId;
    final title = id == null ? l.localHistory : l.localFiles;
    List<LocalDataItem> rows = const [];
    String? size;
    if (id != null) {
      final preview = ref.watch(appDataPreviewProvider(id));
      if (!preview.hasError) {
        final loaded = preview.value;
        if (loaded == null || loaded.isEmpty) {
          return const SizedBox.shrink();
        }
        rows = loaded;
        size = _total(loaded);
      }
    }
    final sizeStyle = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: context.appFontWeight(FontWeight.w500),
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Material(
        color: colors.surfaceContainerLow,
        borderRadius: AppRadius.mdRadius,
        clipBehavior: Clip.antiAlias,
        child: A11yButton(
          semanticsLabel: title,
          semanticsValue: size,
          onTap: () => _manage(context, app),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        id == null
                            ? Icons.folder_delete_outlined
                            : Icons.folder_outlined,
                        size: 20,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: context.appFontWeight(FontWeight.w600),
                        ),
                      ),
                    ),
                    if (size != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        size,
                        textDirection: TextDirection.ltr,
                        style: sizeStyle,
                      ),
                    ],
                    const SizedBox(width: 6),
                    ExcludeSemantics(
                      child: Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                // 与 AppModuleUsage 保持一致的分项明细视觉语言，便于不卸载时快速查看构成。
                if (rows.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  for (final (index, item) in rows.indexed) ...[
                    if (index > 0) const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _kindLabel(l, item.kind),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            FormatUtils.formatFileSize(item.bytes),
                            textDirection: TextDirection.ltr,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                              fontWeight: context.appFontWeight(
                                FontWeight.w500,
                              ),
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 有卸载回调为卸载确认，仅有应用为缓存管理，两者皆空为历史残留。
class AppDataDialog extends ConsumerStatefulWidget {
  const AppDataDialog({
    super.key,
    this.app,
    this.uninstall,
    this.running = false,
  }) : assert(uninstall == null || app != null);

  final InstalledApp? app;
  final Future<UninstallResult> Function()? uninstall;
  final bool running;

  @override
  ConsumerState<AppDataDialog> createState() => _AppDataDialogState();
}

/// 选择仅绑定预览对象，重试或刷新后不会继承上次勾选。
class _AppDataDialogState extends ConsumerState<AppDataDialog> {
  final _selected = <LocalDataItem>{};
  bool _busy = false;

  /// 确认后冻结选择，必须先卸载成功才可提交回收；不因页面离开而重复执行。
  Future<void> _submit(List<LocalDataItem> items) async {
    if (_busy) {
      return;
    }
    setState(() => _busy = true);
    final service = ref.read(appDataServiceProvider);
    UninstallResult? result;
    LocalDataResult? cleanup;
    try {
      result = await widget.uninstall?.call();
      if ((widget.uninstall == null || result is UninstallResultSuccess) &&
          items.isNotEmpty) {
        cleanup = await service.move(
          items,
          installed: widget.uninstall == null && widget.app != null,
        );
        if (mounted) {
          ref.invalidate(appDataPreviewProvider(widget.app?.appId));
        }
      }
    } catch (error) {
      if (result == null && widget.uninstall != null) {
        result = UninstallResultError(error.toString());
      } else {
        cleanup = LocalDataResult.retained;
      }
    }
    if (mounted) {
      Navigator.of(
        context,
      ).pop<AppDataOutcome>((uninstall: result, cleanup: cleanup));
    }
  }

  /// 构建数据项列表的切换回调；已安装缓存管理模式下仅允许勾选缓存项。
  ValueChanged<bool?>? _rowOnChanged(LocalDataItem item, bool cacheOnly) {
    if (_busy || (cacheOnly && item.kind != LocalDataKind.cache)) {
      return null;
    }
    return (value) => setState(() {
      if (value == true) {
        _selected.add(item);
      } else {
        _selected.remove(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l = AppLocalizations.of(context)!;
    final app = widget.app;
    final removing = widget.uninstall != null;
    final cacheOnly = !removing && app != null;
    final shared =
        app != null &&
        ref.watch(
          installedAppsProvider.select(
            (s) => s.apps.where((a) => a.appId == app.appId).take(2).length > 1,
          ),
        );
    final provider = appDataPreviewProvider(app?.appId);
    final preview = shared ? null : ref.watch(provider);
    final rows = preview?.asData?.value ?? const <LocalDataItem>[];
    final chosen = rows.where(_selected.contains).toList();
    final sensitive = chosen.any((r) => r.kind != LocalDataKind.cache);
    final name = app == null
        ? l.localHistory
        : app.name.isEmpty
        ? app.appId
        : app.name;
    final title = removing
        ? l.localAsk(name)
        : app == null
        ? l.localHistory
        : l.localFiles;
    final action = !removing
        ? l.localTrash
        : chosen.isEmpty
        ? (widget.running ? l.forceCloseAndUninstall : l.uninstall)
        : (widget.running ? l.localForce : l.localUninstall);
    final enabled = !_busy && (removing || chosen.isNotEmpty);
    void accept() => _submit(chosen);
    void cancel() => Navigator.pop(context);
    final subtitle = app == null
        ? null
        : removing
        ? '${l.analysisInstalledVersion} ${app.version}'
        : name;

    final header = _buildHeader(
      context: context,
      theme: theme,
      colors: colors,
      l: l,
      app: app,
      name: name,
      title: title,
      subtitle: subtitle,
      removing: removing,
      cacheOnly: cacheOnly,
      shared: shared,
      preview: preview,
      rows: rows,
      provider: provider,
    );

    // 常规数量直接放入 SingleChildScrollView，保证窄窗和大字号下所有复选框
    // 均立即可达且带分组边框；仅当历史条目特别多时切换虚拟化 ListView.builder。
    final Widget body;
    if (rows.length <= 24) {
      body = SingleChildScrollView(
        primary: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            if (rows.isNotEmpty)
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: AppRadius.mdRadius,
                  border: Border.all(
                    color: colors.outlineVariant.withValues(alpha: 0.35),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: AppRadius.mdRadius,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final (index, item) in rows.indexed) ...[
                        if (index > 0)
                          Divider(
                            height: 1,
                            indent: 46,
                            endIndent: 16,
                            color: colors.outlineVariant.withValues(
                              alpha: 0.45,
                            ),
                          ),
                        _DataRow(
                          item: item,
                          selected: _selected.contains(item),
                          history: app == null,
                          first: index == 0,
                          last: index == rows.length - 1,
                          onChanged: _rowOnChanged(item, cacheOnly),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      );
    } else {
      body = ListView.builder(
        shrinkWrap: true,
        primary: false,
        itemCount: rows.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return header;
          }
          final item = rows[index - 1];
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (index > 1)
                Divider(
                  height: 1,
                  indent: 46,
                  endIndent: 16,
                  color: colors.outlineVariant.withValues(alpha: 0.45),
                ),
              _DataRow(
                item: item,
                selected: _selected.contains(item),
                history: app == null,
                first: index == 1,
                last: index == rows.length,
                onChanged: _rowOnChanged(item, cacheOnly),
              ),
            ],
          );
        },
      );
    }

    return PopScope(
      canPop: !_busy,
      child: A11yFocusScope(
        child: AlertDialog(
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.lgRadius),
          constraints: const BoxConstraints(maxWidth: 492, maxHeight: 640),
          contentPadding: const EdgeInsetsDirectional.fromSTEB(24, 22, 24, 4),
          actionsPadding: const EdgeInsetsDirectional.fromSTEB(24, 12, 24, 20),
          content: SizedBox(width: 444, child: body),
          actions: [
            SizedBox(
              width: 444,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (rows.isNotEmpty && !cacheOnly)
                    _FooterSummary(
                      message: sensitive
                          ? l.localPrivateWarning
                          : removing
                          ? l.localKeep
                          : l.localSelect,
                      selectedSize: chosen.isEmpty ? null : _total(chosen),
                      warning: sensitive,
                    )
                  else if (cacheOnly && chosen.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            _total(chosen),
                            textDirection: TextDirection.ltr,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.primary,
                              fontWeight: context.appFontWeight(
                                FontWeight.w600,
                              ),
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  OverflowBar(
                    alignment: MainAxisAlignment.end,
                    overflowAlignment: OverflowBarAlignment.end,
                    spacing: 10,
                    overflowSpacing: 8,
                    children: [
                      A11yButton(
                        semanticsLabel: l.cancel,
                        wrapWithInkWell: false,
                        enabled: !_busy,
                        onTap: cancel,
                        child: TextButton(
                          onPressed: _busy ? null : cancel,
                          child: Text(l.cancel),
                        ),
                      ),
                      A11yButton(
                        semanticsLabel: action,
                        wrapWithInkWell: false,
                        enabled: enabled,
                        onTap: accept,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: removing || sensitive
                                ? colors.error
                                : colors.primary,
                            foregroundColor: removing || sensitive
                                ? colors.onError
                                : colors.onPrimary,
                            minimumSize: const Size(96, 38),
                          ),
                          onPressed: enabled ? accept : null,
                          child: _busy
                              ? Semantics(
                                  label: l.loading,
                                  child: const SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                )
                              : Text(action, textAlign: TextAlign.center),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建弹窗头部、状态说明与列表标题区。
  Widget _buildHeader({
    required BuildContext context,
    required ThemeData theme,
    required ColorScheme colors,
    required AppLocalizations l,
    required InstalledApp? app,
    required String name,
    required String title,
    required String? subtitle,
    required bool removing,
    required bool cacheOnly,
    required bool shared,
    required AsyncValue<List<LocalDataItem>>? preview,
    required List<LocalDataItem> rows,
    required FutureProvider<List<LocalDataItem>> provider,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: app == null
                  ? DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.primaryContainer.withValues(alpha: 0.45),
                        borderRadius: AppRadius.mdRadius,
                      ),
                      child: SizedBox.square(
                        dimension: 46,
                        child: Icon(
                          Icons.folder_delete_outlined,
                          size: 24,
                          color: colors.primary,
                        ),
                      ),
                    )
                  : AppIcon(iconUrl: app.icon, appName: name, size: 48),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Tooltip(
                    message: title,
                    child: Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 19,
                        height: 1.25,
                        fontWeight: context.appFontWeight(FontWeight.w600),
                      ),
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        if (widget.running)
          _Note(l.appRunningUninstallMessage(name), warning: true),
        if (shared)
          _Note(l.localVersions)
        else if (preview!.hasError)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: AnalysisErrorPanel(
              error: l.localUnavailable,
              onRetry: () => ref.invalidate(provider),
            ),
          )
        else if (preview.isLoading)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Semantics(
              label: l.loading,
              child: ClipRRect(
                borderRadius: AppRadius.smRadius,
                child: const LinearProgressIndicator(minHeight: 2),
              ),
            ),
          )
        else if (rows.isEmpty) ...[
          // 卸载且未发现有效私有数据时隐藏清理区域，保持普通卸载弹窗克制清爽。
          if (!removing) _Note(l.localEmpty),
        ] else ...[
          if (cacheOnly) _Note(l.localClosed),
          Padding(
            padding: const EdgeInsets.only(top: 18, bottom: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.localSelect,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: context.appFontWeight(FontWeight.w500),
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _total(rows),
                  textDirection: TextDirection.ltr,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: context.appFontWeight(FontWeight.w600),
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// 底部提示条：涉及个人数据时用柔和警示底色突出风险，常规状态保持克制。
class _FooterSummary extends StatelessWidget {
  const _FooterSummary({
    required this.message,
    required this.selectedSize,
    required this.warning,
  });

  final String message;
  final String? selectedSize;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final scaledBody = MediaQuery.textScalerOf(context).scale(14);
    final sizeWidget = selectedSize == null
        ? null
        : Semantics(
            liveRegion: true,
            child: Text(
              selectedSize!,
              textDirection: TextDirection.ltr,
              style: theme.textTheme.titleSmall?.copyWith(
                color: warning ? colors.error : colors.primary,
                fontWeight: context.appFontWeight(FontWeight.w600),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          );
    final messageRow = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: ExcludeSemantics(
            child: Icon(
              warning
                  ? Icons.warning_amber_rounded
                  : Icons.info_outline_rounded,
              size: 15,
              color: warning ? colors.error : colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            message,
            style: theme.textTheme.bodySmall?.copyWith(
              color: warning ? colors.error : colors.onSurfaceVariant,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
    // AlertDialog 外层使用 IntrinsicWidth，不能放 LayoutBuilder；改用窗口宽度和字号缩放判断。
    final inline =
        sizeWidget != null &&
        MediaQuery.sizeOf(context).width >= 440 &&
        scaledBody <= 16.5;
    final Widget body = inline
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: messageRow),
              const SizedBox(width: 12),
              sizeWidget,
            ],
          )
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              messageRow,
              if (sizeWidget != null) ...[
                const SizedBox(height: 4),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: sizeWidget,
                ),
              ],
            ],
          );
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: warning
          ? DecoratedBox(
              decoration: BoxDecoration(
                color: colors.errorContainer.withValues(alpha: 0.42),
                borderRadius: AppRadius.smRadius,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: body,
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: body,
            ),
    );
  }
}

/// 复用同一种行高与选中反馈，直接展示私有目录或应用 ID 并支持悬停查看完整路径。
class _DataRow extends StatelessWidget {
  const _DataRow({
    required this.item,
    required this.selected,
    required this.history,
    required this.first,
    required this.last,
    required this.onChanged,
  });

  final LocalDataItem item;
  final bool selected;
  final bool history;
  final bool first;
  final bool last;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final colors = theme.colorScheme;
    final label = _kindLabel(l, item.kind);
    final sensitive = item.kind != LocalDataKind.cache;
    final readOnly = onChanged == null;
    const radius = Radius.circular(12);
    final size = FormatUtils.formatFileSize(item.bytes);
    final accent = sensitive ? colors.error : colors.primary;
    return Material(
      color: selected
          ? accent.withValues(alpha: 0.08)
          : colors.surfaceContainerLow,
      borderRadius: BorderRadius.vertical(
        top: first ? radius : Radius.zero,
        bottom: last ? radius : Radius.zero,
      ),
      clipBehavior: Clip.antiAlias,
      child: Tooltip(
        message: item.label,
        child: CheckboxListTile(
          value: selected,
          onChanged: onChanged,
          activeColor: accent,
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: const EdgeInsetsDirectional.only(start: 6, end: 16),
          dense: true,
          visualDensity: VisualDensity.standard,
          title: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: selected
                  ? context.appFontWeight(FontWeight.w600)
                  : context.appFontWeight(FontWeight.w500),
              color: readOnly
                  ? colors.onSurfaceVariant.withValues(alpha: 0.72)
                  : colors.onSurface,
            ),
          ),
          subtitle: Text(
            history ? item.id : item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textDirection: TextDirection.ltr,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant.withValues(
                alpha: readOnly ? 0.65 : 0.85,
              ),
            ),
          ),
          secondary: Text(
            size,
            textDirection: TextDirection.ltr,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: selected ? accent : colors.onSurfaceVariant,
              fontWeight: context.appFontWeight(FontWeight.w500),
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}

/// 用于无可选数据以及运行中、共享版本等状态的解释，视觉与 AppAllocationNotice 对齐。
class _Note extends StatelessWidget {
  const _Note(this.text, {this.warning = false});

  final String text;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final foreground = warning ? colors.error : colors.onSurfaceVariant;
    final content = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: ExcludeSemantics(
            child: Icon(
              warning
                  ? Icons.warning_amber_rounded
                  : Icons.info_outline_rounded,
              size: 16,
              color: foreground,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: foreground,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
    if (warning) {
      return Padding(
        padding: const EdgeInsets.only(top: 14),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.errorContainer.withValues(alpha: 0.42),
            borderRadius: AppRadius.smRadius,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: content,
          ),
        ),
      );
    }
    return Padding(padding: const EdgeInsets.only(top: 14), child: content);
  }
}
