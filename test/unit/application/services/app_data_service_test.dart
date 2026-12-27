/// 应用私有数据服务单元测试：覆盖历史过滤、并发锁与各类安全边界。
library;

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:linglong_store/application/services/app_data_service.dart';
import 'package:linglong_store/core/platform/app_data_gateway.dart';
import 'package:linglong_store/domain/models/app_local_data.dart';
import 'package:linglong_store/domain/models/installed_app.dart';

class _FakeAppDataGateway implements AppDataGateway {
  List<LocalDataItem> scanItems = const [];
  final trashed = <(LocalDataItem, bool)>[];
  bool Function(LocalDataItem item, bool installed)? trashHandler;
  Completer<bool>? blockTrash;

  @override
  Future<List<LocalDataItem>> scan(String? id) async => scanItems;

  @override
  Future<bool> trash(LocalDataItem item, bool installed) async {
    if (blockTrash != null) {
      final ok = await blockTrash!.future;
      if (ok) {
        trashed.add((item, installed));
      }
      return ok;
    }
    final ok = trashHandler?.call(item, installed) ?? true;
    if (ok) {
      trashed.add((item, installed));
    }
    return ok;
  }
}

void main() {
  group('AppDataService.preview', () {
    test('单应用预览直接返回网关结果，不额外调用 CLI', () async {
      var cliCalls = 0;
      final gateway = _FakeAppDataGateway()
        ..scanItems = const [
          LocalDataItem('org.demo', LocalDataKind.cache, 1024, 's1'),
        ];
      final service = AppDataService(
        gateway: gateway,
        readInstalled: () async {
          cliCalls++;
          return const [];
        },
        readRunning: () async {
          cliCalls++;
          return const {};
        },
        hasTask: (_) => false,
      );

      final result = await service.preview('org.demo');
      expect(result, gateway.scanItems);
      expect(cliCalls, 0);
    });

    test('历史扫描过滤已安装、运行中及活跃任务应用，并按 ID 与类别排序', () async {
      final gateway = _FakeAppDataGateway()
        ..scanItems = const [
          LocalDataItem('org.z', LocalDataKind.data, 300, 'z2'),
          LocalDataItem('org.installed', LocalDataKind.cache, 100, 'i1'),
          LocalDataItem('org.base', LocalDataKind.cache, 100, 'b1'),
          LocalDataItem('org.running', LocalDataKind.config, 200, 'r1'),
          LocalDataItem('org.busy', LocalDataKind.state, 200, 't1'),
          LocalDataItem('org.z', LocalDataKind.cache, 50, 'z1'),
          LocalDataItem('org.a', LocalDataKind.config, 150, 'a1'),
        ];
      final service = AppDataService(
        gateway: gateway,
        readInstalled: () async => const [
          InstalledApp(
            appId: 'org.installed',
            name: 'Installed',
            version: '1.0',
          ),
          InstalledApp(
            appId: 'org.base',
            name: 'Base',
            version: '1.0',
            kind: 'runtime',
          ),
        ],
        readRunning: () async => {'org.running'},
        hasTask: (id) => id == 'org.busy',
      );

      final result = await service.preview(null);
      expect(
        result.map((e) => (e.id, e.kind)).toList(),
        equals([
          ('org.a', LocalDataKind.config),
          ('org.z', LocalDataKind.cache),
          ('org.z', LocalDataKind.data),
        ]),
      );
    });
  });

  group('AppDataService.move', () {
    const cacheItem = LocalDataItem(
      'org.demo',
      LocalDataKind.cache,
      1024,
      's1',
    );
    const configItem = LocalDataItem(
      'org.demo',
      LocalDataKind.config,
      512,
      's2',
    );
    const otherCache = LocalDataItem(
      'org.other',
      LocalDataKind.cache,
      256,
      's3',
    );

    test('已安装模式拒绝非缓存项、多应用批次、多版本、非 app 模块或运行中应用', () async {
      final gateway = _FakeAppDataGateway();
      var installed = const [
        InstalledApp(
          appId: 'org.demo',
          name: 'Demo',
          version: '1.0',
          kind: 'app',
        ),
      ];
      var running = const <String>{};
      final service = AppDataService(
        gateway: gateway,
        readInstalled: () async => installed,
        readRunning: () async => running,
        hasTask: (_) => false,
      );

      // 非缓存目录
      expect(
        await service.move(const [configItem], installed: true),
        LocalDataResult.retained,
      );
      // 跨应用混合提交
      expect(
        await service.move(const [cacheItem, otherCache], installed: true),
        LocalDataResult.retained,
      );
      // 多版本共存
      installed = const [
        InstalledApp(
          appId: 'org.demo',
          name: 'Demo',
          version: '1.0',
          kind: 'app',
        ),
        InstalledApp(
          appId: 'org.demo',
          name: 'Demo',
          version: '2.0',
          kind: 'app',
        ),
      ];
      expect(
        await service.move(const [cacheItem], installed: true),
        LocalDataResult.inUse,
      );
      // 非 app 模块（runtime）
      installed = const [
        InstalledApp(
          appId: 'org.demo',
          name: 'Demo',
          version: '1.0',
          kind: 'runtime',
        ),
      ];
      expect(
        await service.move(const [cacheItem], installed: true),
        LocalDataResult.inUse,
      );
      // 运行中
      installed = const [
        InstalledApp(
          appId: 'org.demo',
          name: 'Demo',
          version: '1.0',
          kind: 'app',
        ),
      ];
      running = const {'org.demo'};
      expect(
        await service.move(const [cacheItem], installed: true),
        LocalDataResult.inUse,
      );
      expect(gateway.trashed, isEmpty);

      // 单版本且未运行：允许清缓存
      running = const {};
      expect(
        await service.move(const [cacheItem], installed: true),
        LocalDataResult.moved,
      );
      expect(gateway.trashed, [(cacheItem, true)]);
    });

    test('卸载/历史模式实时复核 CLI：仍在列表返回 inUse，支持 moved/partial/retained', () async {
      final gateway = _FakeAppDataGateway();
      var installed = const [
        InstalledApp(appId: 'org.demo', name: 'Demo', version: '1.0'),
      ];
      final service = AppDataService(
        gateway: gateway,
        readInstalled: () async => installed,
        readRunning: () async => const {},
        hasTask: (_) => false,
      );

      // 仍存在已安装记录时禁止清理
      expect(
        await service.move(const [cacheItem, configItem]),
        LocalDataResult.inUse,
      );
      expect(gateway.trashed, isEmpty);

      // 卸载后部分成功返回 partial
      installed = const [];
      gateway.trashHandler = (item, _) => item.kind == LocalDataKind.cache;
      expect(
        await service.move(const [cacheItem, configItem]),
        LocalDataResult.partial,
      );
      expect(gateway.trashed, [(cacheItem, false)]);

      // 全部失败返回 retained
      gateway.trashHandler = (_, _) => false;
      expect(await service.move(const [configItem]), LocalDataResult.retained);
    });

    test('CLI 异常与同应用并发重复提交均安全保留数据', () async {
      final blocker = Completer<bool>();
      final gateway = _FakeAppDataGateway()..blockTrash = blocker;
      final service = AppDataService(
        gateway: gateway,
        readInstalled: () async => const [],
        readRunning: () async => const {},
        hasTask: (_) => false,
      );

      final first = service.move(const [cacheItem]);
      // 同一 appId 并发提交会被互斥锁拒绝
      final second = await service.move(const [configItem]);
      expect(second, LocalDataResult.retained);
      blocker.complete(true);
      expect(await first, LocalDataResult.moved);

      // CLI 读取失败时绝不继续清理
      final throwingService = AppDataService(
        gateway: _FakeAppDataGateway(),
        readInstalled: () async => throw StateError('cli down'),
        readRunning: () async => const {},
        hasTask: (_) => false,
      );
      expect(
        await throwingService.move(const [cacheItem]),
        LocalDataResult.retained,
      );
    });
  });
}
