/// 只描述经系统校验的私有数据，不能由展示路径反推待删除文件。
library;

/// 与 Linux 端固定目录一一对应。已安装时只允许清理缓存。
enum LocalDataKind { cache, config, state, data }

/// 一次预览的不可变凭证。目录在确认期间变化时，旧凭证会被拒绝。
class LocalDataItem {
  const LocalDataItem(this.id, this.kind, this.bytes, this.stamp);

  /// 同一应用的多个版本共用私有目录。
  final String id;
  final LocalDataKind kind;

  /// 文件逻辑大小，与玲珑模块分摊估算分开统计。
  final int bytes;

  /// 原生层生成的目录元数据指纹。
  final String stamp;

  /// 仅供展示，执行时不接受路径输入。
  String get label => '~/.linglong/$id/${kind.name}';
}

/// 返回部分成功，避免把已经卸载的应用提示成卸载失败。
enum LocalDataResult { moved, partial, retained, inUse }
