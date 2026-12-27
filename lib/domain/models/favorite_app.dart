/// 用户本地收藏的应用记录。
///
/// 该模型保存收藏时的轻量展示快照，使离线或应用目录尚未拉取完成时仍能正常展示；
/// 真正去重与匹配的唯一身份始终是 [appId]。
library;

import 'installed_app.dart';

class FavoriteApp {
  /// 创建一条已校验的本地收藏记录。
  const FavoriteApp({
    required this.appId,
    required this.name,
    required this.favoritedAt,
    this.icon,
    this.description,
    this.version,
    this.arch,
    this.channel,
    this.module,
    this.repoName,
  });

  /// 从应用快照构造收藏记录。
  factory FavoriteApp.fromInstalledApp(
    InstalledApp app, {
    int? favoritedAt,
  }) {
    final normalizedId = app.appId.trim();
    final normalizedName = app.name.trim();
    return FavoriteApp(
      appId: normalizedId,
      name: normalizedName.isEmpty ? normalizedId : normalizedName,
      favoritedAt: favoritedAt ?? DateTime.now().millisecondsSinceEpoch,
      icon: _normalizeOptional(app.icon),
      description: _normalizeOptional(app.description),
      version: _normalizeOptional(app.version),
      arch: _normalizeOptional(app.arch),
      channel: _normalizeOptional(app.channel),
      module: _normalizeOptional(app.module),
      repoName: _normalizeOptional(app.repoName),
    );
  }

  /// 应用唯一标识。
  final String appId;

  /// 收藏时的应用名称快照。
  final String name;

  /// 收藏时间的毫秒时间戳，用于倒序展示。
  final int favoritedAt;

  /// 收藏时的图标地址快照。
  final String? icon;

  /// 收藏时的简介快照。
  final String? description;

  /// 收藏时的版本号快照（可能为空）。
  final String? version;

  /// 收藏时的架构快照。
  final String? arch;

  /// 收藏时的渠道快照。
  final String? channel;

  /// 收藏时的模块快照。
  final String? module;

  /// 收藏时的仓库名快照。
  final String? repoName;

  /// 转换为通用 [InstalledApp] 供列表卡片与详情页跳转复用。
  ///
  /// 若本机已安装或远端目录已加载最新元数据，优先合并最新字段，同时保留
  /// 本地快照中缺失字段的兜底值。
  InstalledApp toDisplayApp({InstalledApp? installedMatch}) {
    if (installedMatch != null) {
      return installedMatch.copyWith(
        name: installedMatch.name.isNotEmpty ? installedMatch.name : name,
        icon: _normalizeOptional(installedMatch.icon) ?? icon,
        description:
            _normalizeOptional(installedMatch.description) ?? description,
      );
    }
    return InstalledApp(
      appId: appId,
      name: name,
      version: version ?? '',
      arch: arch,
      channel: channel,
      description: description,
      icon: icon,
      module: module,
      repoName: repoName,
    );
  }

  /// 从本地 JSON 容错恢复收藏记录。
  static FavoriteApp? tryFromJson(Object? value) {
    if (value is! Map<String, dynamic>) {
      return null;
    }
    final appId = _normalizeOptional(value['appId']);
    final favoritedAtValue = value['favoritedAt'];
    if (appId == null || favoritedAtValue is! num) {
      return null;
    }
    return FavoriteApp(
      appId: appId,
      name: _normalizeOptional(value['name']) ?? appId,
      favoritedAt: favoritedAtValue.toInt(),
      icon: _normalizeOptional(value['icon']),
      description: _normalizeOptional(value['description']),
      version: _normalizeOptional(value['version']),
      arch: _normalizeOptional(value['arch']),
      channel: _normalizeOptional(value['channel']),
      module: _normalizeOptional(value['module']),
      repoName: _normalizeOptional(value['repoName']),
    );
  }

  /// 序列化为 SharedPreferences 存储格式。
  Map<String, Object?> toJson() {
    return <String, Object?>{
      'appId': appId,
      'name': name,
      'favoritedAt': favoritedAt,
      'icon': icon,
      'description': description,
      'version': version,
      'arch': arch,
      'channel': channel,
      'module': module,
      'repoName': repoName,
    };
  }

  /// 按收藏时间倒序、appId 正序排序，保证展示顺序稳定。
  static int compareForDisplay(FavoriteApp left, FavoriteApp right) {
    final timeResult = right.favoritedAt.compareTo(left.favoritedAt);
    return timeResult != 0 ? timeResult : left.appId.compareTo(right.appId);
  }

  static String? _normalizeOptional(Object? value) {
    if (value is! String) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
