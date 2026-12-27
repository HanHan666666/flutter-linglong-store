/// 私有数据预览和卸载分支测试。所有扫描与回收均使用内存替身。
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/application/providers/app_data_provider.dart';
import 'package:linglong_store/application/providers/installed_apps_provider.dart';
import 'package:linglong_store/application/services/app_data_service.dart';
import 'package:linglong_store/core/config/theme.dart';
import 'package:linglong_store/core/i18n/l10n/app_localizations.dart';
import 'package:linglong_store/core/platform/app_data_gateway.dart';
import 'package:linglong_store/domain/models/app_local_data.dart';
import 'package:linglong_store/domain/models/installed_app.dart';
import 'package:linglong_store/domain/models/uninstall_result.dart';
import 'package:linglong_store/presentation/widgets/app_data_dialog.dart';

const app = InstalledApp(
  appId: 'com.tencent.wechat',
  name: '微信',
  version: '4.1.1.7',
);
const data = [
  LocalDataItem('com.tencent.wechat', LocalDataKind.cache, 404921100, 'c'),
  LocalDataItem('com.tencent.wechat', LocalDataKind.config, 2516582, 'b'),
  LocalDataItem('com.tencent.wechat', LocalDataKind.data, 966891929, 'a'),
];

/// 预览可延迟完成，便于确认普通卸载不依赖磁盘读取。
class _Memory implements AppDataGateway {
  final moved = <LocalDataItem>[];
  Future<List<LocalDataItem>> scanResult = Future.value(data);
  @override
  Future<List<LocalDataItem>> scan(String? id) => scanResult;
  @override
  Future<bool> trash(LocalDataItem item, bool installed) async {
    moved.add(item);
    return true;
  }
}

/// 入口与生产环境一致，通过 Navigator 弹出浮层。
Widget _app(
  _Memory memory, {
  bool running = false,
  bool cacheOnly = false,
  bool history = false,
  bool fail = false,
  String language = 'zh',
  double scale = 1,
  bool dark = false,
  List<InstalledApp> installed = const [],
  void Function()? onConfirm,
}) {
  final theme = dark ? AppTheme.darkTheme : AppTheme.lightTheme;
  return ProviderScope(
    overrides: [
      appDataServiceProvider.overrideWithValue(
        AppDataService(
          gateway: memory,
          readInstalled: () async => installed,
          readRunning: () async => {},
          hasTask: (_) => false,
        ),
      ),
      installedAppsProvider.overrideWith(() => _Installed(installed)),
    ],
    child: MaterialApp(
      theme: theme,
      debugShowCheckedModeBanner: false,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      locale: Locale(language),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () {
              showDialog<AppDataOutcome>(
                context: context,
                builder: (_) => AppDataDialog(
                  app: history ? null : app,
                  running: running,
                  uninstall: history || cacheOnly
                      ? null
                      : () async {
                          onConfirm?.call();
                          return fail
                              ? UninstallResultError('fail')
                              : UninstallResultSuccess();
                        },
                ),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
}

class _Installed extends InstalledApps {
  _Installed(this.list);
  final List<InstalledApp> list;
  @override
  InstalledAppsState build() => InstalledAppsState(apps: list);
}

Future<void> _open(WidgetTester tester, Widget app) async {
  await tester.pumpWidget(app);
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('默认保留数据，敏感项明确警告，只回收确认的目录', (tester) async {
    final memory = _Memory();
    await _open(tester, _app(memory));
    expect(find.text('卸载「微信」？'), findsOneWidget);
    expect(find.text('默认保留本地数据。'), findsOneWidget);
    await tester.tap(find.text('应用数据'));
    await tester.pumpAndSettle();
    expect(find.textContaining('聊天记录'), findsOneWidget);
    await tester.tap(find.text('卸载并清理'));
    await tester.pumpAndSettle();
    expect(memory.moved, [data.last]);
  });
  testWidgets('取消及卸载失败不回收数据', (tester) async {
    final memory = _Memory();
    await _open(tester, _app(memory, fail: true, running: true));
    await tester.tap(find.text('应用缓存'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(memory.moved, isEmpty);
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('应用缓存'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('强制关闭、卸载并清理'));
    await tester.pumpAndSettle();
    expect(memory.moved, isEmpty);
  });
  testWidgets('不等扫描即可卸载', (tester) async {
    final pending = Completer<List<LocalDataItem>>();
    final memory = _Memory()..scanResult = pending.future;
    var confirmed = false;
    await tester.pumpWidget(_app(memory, onConfirm: () => confirmed = true));
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    pending.complete(data);
    await tester.pumpAndSettle();
    expect(confirmed, isTrue);
    expect(memory.moved, isEmpty);
  });
  testWidgets('多个版本保留共用数据', (tester) async {
    await _open(
      tester,
      _app(
        _Memory(),
        installed: [
          app,
          app.copyWith(version: '1'),
        ],
      ),
    );
    expect(find.textContaining('多个版本'), findsOneWidget);
    expect(find.byType(Checkbox), findsNothing);
  });
  testWidgets('缓存管理仅开放缓存，历史入口允许单独选择', (tester) async {
    final memory = _Memory();
    await _open(tester, _app(memory, cacheOnly: true, installed: [app]));
    await tester.tap(find.text('应用数据'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    await tester.tap(find.text('应用缓存'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('移入回收站'));
    await tester.pumpAndSettle();
    expect(memory.moved, [data.first]);
    await tester.pumpWidget(const SizedBox());
    await _open(tester, _app(memory, history: true));
    await tester.tap(find.text('偏好设置'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('移入回收站'));
    await tester.pumpAndSettle();
    expect(memory.moved, [data.first, data[1]]);
  });
  testWidgets('无私有数据时卸载弹窗隐藏清理区域且正常卸载', (tester) async {
    final memory = _Memory()..scanResult = Future.value(const []);
    var confirmed = false;
    await _open(tester, _app(memory, onConfirm: () => confirmed = true));
    expect(find.text('卸载「微信」？'), findsOneWidget);
    expect(find.byType(Checkbox), findsNothing);
    expect(find.text('默认保留本地数据。'), findsNothing);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(confirmed, isTrue);
    expect(memory.moved, isEmpty);
  });
  testWidgets('AppDataEntry 展示单应用分类明细并在为空时隐藏，历史入口常驻', (tester) async {
    final memory = _Memory();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDataServiceProvider.overrideWithValue(
            AppDataService(
              gateway: memory,
              readInstalled: () async => const [app],
              readRunning: () async => const {},
              hasTask: (_) => false,
            ),
          ),
          installedAppsProvider.overrideWith(() => _Installed(const [app])),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: Column(
              children: [
                AppDataEntry(app: app),
                AppDataEntry(),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('本地数据'), findsOneWidget);
    expect(find.text('应用缓存'), findsOneWidget);
    expect(find.text('偏好设置'), findsOneWidget);
    expect(find.text('应用数据'), findsOneWidget);
    expect(find.text('已卸载应用的残留数据'), findsOneWidget);

    // 点击单应用入口打开缓存管理弹窗
    await tester.tap(find.text('本地数据'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();

    // 空数据时隐藏单应用入口
    await tester.pumpWidget(const SizedBox());
    final emptyMemory = _Memory()..scanResult = Future.value(const []);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDataServiceProvider.overrideWithValue(
            AppDataService(
              gateway: emptyMemory,
              readInstalled: () async => const [app],
              readRunning: () async => const {},
              hasTask: (_) => false,
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: AppDataEntry(app: app)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('本地数据'), findsNothing);
  });
  for (final language in ['zh', 'de', 'ar']) {
    testWidgets('窄窗口大字号 $language', (tester) async {
      await tester.binding.setSurfaceSize(const Size(380, 510));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await _open(
        tester,
        _app(_Memory(), language: language, scale: 1.4, running: true),
      );
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.byType(Checkbox).last);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Checkbox).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
