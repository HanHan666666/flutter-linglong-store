/// Linux 用户级私有目录访问。禁止命令拼接及永久删除回退。
library;

import 'package:flutter/services.dart';
import '../../domain/models/app_local_data.dart';

/// 无状态通道，不接收外部自定义文件路径。
class AppDataGateway {
  const AppDataGateway();
  static const _channel = MethodChannel('linglong_store/app_data');

  /// 仅显式请求历史残留时允许枚举全部应用。
  Future<List<LocalDataItem>> scan(String? id) async {
    if (id != null && id.isEmpty) return const [];
    final rows = await _channel.invokeListMethod<Map>('scan', {'id': id ?? ''});
    if (rows == null) throw const FormatException('scan');
    return [
      for (final row in rows)
        if ((id == null || row['id'] == id) && (row['bytes'] as int) > 0)
          LocalDataItem(
            row['id'] as String,
            LocalDataKind.values.byName(row['kind'] as String),
            row['bytes'] as int,
            row['stamp'] as String,
          ),
    ];
  }

  /// 传回原始预览凭证，由原生端再次校验。
  Future<bool> trash(LocalDataItem item, bool installed) async =>
      await _channel.invokeMethod<bool>('trash', {
        'id': item.id,
        'kind': item.kind.name,
        'bytes': item.bytes,
        'stamp': item.stamp,
        'installed': installed,
      }) ==
      true;
}
