import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/application/providers/application_dependency_providers.dart';
import 'package:linglong_store/application/providers/linglong_cli_capabilities_provider.dart';
import 'package:linglong_store/core/i18n/l10n/app_localizations.dart';
import 'package:linglong_store/core/config/theme.dart';
import 'package:linglong_store/domain/models/installed_app.dart';
import 'package:linglong_store/domain/models/linglong_app_analysis.dart';
import 'package:linglong_store/domain/models/linglong_cli_capabilities.dart';
import 'package:linglong_store/domain/repositories/linglong_app_analysis_repository.dart';
import 'package:linglong_store/presentation/pages/app_detail/app_detail_content_sections.dart';
import 'package:linglong_store/presentation/widgets/linglong_app_analysis_dialog.dart';
import 'package:linglong_store/presentation/widgets/app_anchored_menu.dart';

/// fixture 只在测试中生成，不污染生产依赖或真实系统。
class _Repository implements LinglongAppAnalysisRepository {
  /// 第二个模块与主模块共用包名，检验搜索是否识别模块名。
  _Repository({this.extraModule = false});
  final bool extraModule;
  int scans = 0;

  /// 记录实际所选本地 reference。
  final references = <String>[];
  @override
  Future<LinglongDiskUsage> analyzeSize() async {
    scans++;
    return LinglongDiskUsage(
      modules: [
        for (final version in ['1', '2'])
          for (final module in [
            'binary',
            if (extraModule && version == '1') 'develop',
          ])
            LinglongModuleUsage(
              id: 'demo',
              name: 'Example application with a long descriptive name',
              version: version,
              channel: 'main',
              module: module,
              exclusiveSize: 4194304,
              sharedSize: 16777216,
              logicalSize: 20971520,
              actualSize: 12582912,
            ),
      ],
      calculatedExclusiveSize: 8388608,
      calculatedSharedSize: 16777216,
      calculatedLogicalSize: 41943040,
      calculatedActualSize: 25165824,
      repositoryRealSize: 33554432,
    );
  }

  @override
  Future<List<LinglongDependencyNode>> analyzeDepends(String appRef) async {
    references.add(appRef);
    return [
      LinglongDependencyNode(
        ref: 'main:org.deepin.base/25.2/x86_64',
        kind: 'base',
        children: [
          LinglongDependencyNode(
            ref: 'main:org.deepin.runtime/25.2/x86_64',
            kind: 'runtime',
            children: [
              LinglongDependencyNode(ref: appRef, kind: 'app', children: []),
            ],
          ),
        ],
      ),
    ];
  }
}

/// 复用正式本地化与Provider，只替换只读仓储。
Widget _app(
  _Repository repository, {
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
  double textScale = 1,
  Key? captureKey,
  Widget? content,
}) => ProviderScope(
  overrides: [
    linglongAppAnalysisRepositoryProvider.overrideWithValue(repository),
    linglongCliCapabilitiesProvider.overrideWithValue(
      LinglongCliCapabilities.fromVersion('1.14.0'),
    ),
  ],
  child: MaterialApp(
    locale: locale,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    theme:
        (brightness == Brightness.light
                ? AppTheme.lightTheme
                : AppTheme.darkTheme)
            .copyWith(
              textTheme:
                  (brightness == Brightness.light
                          ? AppTheme.lightTheme
                          : AppTheme.darkTheme)
                      .textTheme
                      .apply(fontFamily: 'AnalysisTest'),
            ),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: RepaintBoundary(
      key: captureKey,
      child: Scaffold(
        body:
            content ??
            const LinglongAppAnalysisDialog(
              installedApps: [
                InstalledApp(
                  appId: 'demo',
                  name: 'Demo',
                  version: '1',
                  channel: 'main',
                  arch: 'x86_64',
                ),
                InstalledApp(
                  appId: 'demo',
                  name: 'Demo',
                  version: '2',
                  channel: 'main',
                  arch: 'x86_64',
                ),
              ],
            ),
      ),
    ),
  ),
);

/// 可选视觉验收仅写 /tmp，普通测试不依赖开发机字体或截图目录。
Future<void> _capture(WidgetTester tester, GlobalKey key, String name) async {
  if (Platform.environment['LL_STORE_ANALYSIS_CAPTURE'] != '1') return;
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 1);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    await File('/tmp/$name.png').writeAsBytes(bytes!.buffer.asUint8List());
    image.dispose();
  });
}

/// 依赖查询必须使用本地完整身份，不猜测缺失架构或渠道。
void main() {
  test('已安装完整身份生成 reference', () {
    const app = InstalledApp(
      appId: 'demo',
      name: 'Demo',
      version: '1',
      channel: 'main',
      arch: 'x86_64',
    );
    expect(installedAnalysisReference(app), 'main:demo/1/x86_64');
  });
  test('缺失字段使用已有版本而不猜测架构渠道', () {
    const app = InstalledApp(appId: 'demo', name: 'Demo', version: '1');
    expect(installedAnalysisReference(app), 'demo/1');
  });
  testWidgets('详情入口整行可点，没有可用回调时隐藏', (tester) async {
    var count = 0;
    final repository = _Repository();
    Widget fixture(bool enabled) => _app(
      repository,
      content: AppDetailMetadataSection(
        app: const InstalledApp(appId: 'demo', name: 'Demo', version: '3'),
        detail: null,
        onShowAnalysis: enabled ? () => count++ : null,
      ),
    );
    await tester.pumpWidget(fixture(false));
    expect(find.text('Space and dependencies'), findsNothing);
    await tester.pumpWidget(fixture(true));
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.tap(find.text('Space and dependencies'));
    expect(count, 2);
    expect(repository.scans, 0);
  });

  testWidgets('悬停时页签底色限制在圆角内，点击区域仍覆盖外沿', (tester) async {
    final key = GlobalKey();
    await tester.pumpWidget(_app(_Repository(), captureKey: key));
    await tester.pumpAndSettle();
    final tab = find
        .ancestor(of: find.text('Environment'), matching: find.byType(InkWell))
        .first;
    final rect = tester.getRect(tab);
    expect(rect.height, 48);
    final edge = rect.topCenter + const Offset(0, 1);
    // 分别采样外沿和内部的空白位置，避免文字抗锯齿与主题颜色影响断言。
    Future<List<int>> sample() async {
      // 页签内容高度可能不同，切换后按当前布局取样。
      final bounds = tester.getRect(tab);
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final result = await tester.runAsync(() async {
        final image = await boundary.toImage();
        final bytes = (await image.toByteData())!;
        int pixel(Offset point) => bytes.getUint32(
          (point.dy.floor() * image.width + point.dx.floor()) * 4,
        );
        final colors = [
          pixel(bounds.topCenter + const Offset(0, 1)),
          pixel(bounds.centerLeft + const Offset(20, 0)),
        ];
        image.dispose();
        return colors;
      });
      return result!;
    }

    final before = await sample();
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: rect.center);
    await tester.pumpAndSettle();
    final hovered = await sample();
    expect(hovered.first, before.first);
    expect(hovered.last, isNot(before.last));
    await mouse.moveTo(edge);
    await mouse.down(edge);
    await mouse.up();
    await tester.pumpAndSettle();
    expect(find.text('Base environment'), findsOneWidget);
    // 选中后再悬停，不应让选中块与轨道变成同色。
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    final afterClick = await sample();
    await mouse.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    final selected = await sample();
    expect(afterClick, selected);
    await mouse.moveTo(tester.getCenter(tab));
    await tester.pumpAndSettle();
    expect(await sample(), selected);
    await mouse.removePointer();
  });

  testWidgets('单模块直接展示四个口径，刷新仅请求当前页', (tester) async {
    final repository = _Repository();
    await tester.pumpWidget(_app(repository));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
    expect(find.byType(AppAnchoredMenuButton<String>), findsNothing);
    for (final value in ['12.0 MB', '4.0 MB', '16.0 MB', '20.0 MB']) {
      expect(find.text(value), findsOneWidget);
    }
    // 以文本实际绘制边界检查行尾对齐，避免两列内容挤在起点。
    expect(
      tester.getTopRight(find.text('4.0 MB')).dx,
      tester.getTopRight(find.text('16.0 MB')).dx,
    );
    await tester.tap(find.byTooltip('Refresh'));
    await tester.pumpAndSettle();
    expect(repository.scans, 2);
    expect(repository.references, isEmpty);
  });

  testWidgets('搜索模块名后仍可调整筛选，切换单模块版本清空搜索', (tester) async {
    final repository = _Repository(extraModule: true);
    await tester.pumpWidget(_app(repository));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'missing');
    await tester.pumpAndSettle();
    expect(find.text('No matching modules'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'DEV');
    await tester.pumpAndSettle();
    expect(find.text('develop'), findsOneWidget);
    expect(find.text('binary'), findsNothing);
    expect(find.byType(AppAnchoredMenuButton<String>), findsOneWidget);
    await tester.tap(find.byType(AppAnchoredMenuButton<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('main:demo/2/x86_64'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
    expect(find.text('binary'), findsOneWidget);
    expect(repository.scans, 1);
  });

  testWidgets('多版本依赖查询只使用所选本地身份且保留上游树', (tester) async {
    final repository = _Repository();
    await tester.pumpWidget(_app(repository));
    await tester.pumpAndSettle();
    expect(repository.references, isEmpty);
    await tester.tap(find.text('Environment'));
    await tester.pumpAndSettle();
    expect(repository.references, ['main:demo/1/x86_64']);
    expect(find.text('Base environment'), findsOneWidget);
    expect(find.text('Runtime'), findsOneWidget);
    expect(find.text('Application'), findsOneWidget);
    await tester.tap(find.byTooltip('Refresh'));
    await tester.pumpAndSettle();
    expect(repository.references, ['main:demo/1/x86_64', 'main:demo/1/x86_64']);
    expect(repository.scans, 1);
    await tester.tap(find.byType(AppAnchoredMenuButton<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('main:demo/2/x86_64'));
    await tester.pumpAndSettle();
    expect(repository.references.last, 'main:demo/2/x86_64');
    expect(tester.takeException(), isNull);
  });
  testWidgets('浅色与窄窗口RTL布局无溢出', (tester) async {
    if (Platform.environment['LL_STORE_ANALYSIS_CAPTURE'] == '1') {
      await tester.runAsync(() async {
        final bytes = await File(
          '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf',
        ).readAsBytes();
        await (FontLoader(
          'AnalysisTest',
        )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
        final icons = await File(
          '/home/han/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
        ).readAsBytes();
        await (FontLoader(
          'MaterialIcons',
        )..addFont(Future.value(ByteData.sublistView(icons)))).load();
      });
    }
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(900, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_app(_Repository(), captureKey: key));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await _capture(tester, key, 'll-cli-analysis-light');
    await tester.pumpWidget(const SizedBox());
    await tester.binding.setSurfaceSize(const Size(420, 680));
    final rtlKey = GlobalKey();
    await tester.pumpWidget(
      _app(
        _Repository(),
        locale: const Locale('ar'),
        brightness: Brightness.dark,
        captureKey: rtlKey,
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await _capture(tester, rtlKey, 'll-cli-analysis-rtl-dark');
    await tester.pumpWidget(const SizedBox());
    await tester.binding.setSurfaceSize(const Size(420, 520));
    final scaledKey = GlobalKey();
    await tester.pumpWidget(
      _app(
        _Repository(),
        locale: const Locale('ar'),
        brightness: Brightness.dark,
        textScale: 1.5,
        captureKey: scaledKey,
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    // 短窗口保持正文可滚动访问，不通过压缩字体隐藏占用信息。
    await tester.scrollUntilVisible(
      find.text('20.0 MB'),
      80,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    expect(find.text('20.0 MB'), findsOneWidget);
    await _capture(tester, scaledKey, 'll-cli-analysis-rtl-large-text');
    await tester.tap(find.text('بيئة التشغيل'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('main:org.deepin.base/25.2/x86_64'), findsOneWidget);
  });
}
