/// 「我的应用」页内的本地收藏应用面板（#40）。
///
/// 复用通用 AppCard、状态索引与详情跳转，不新增常驻 IndexedStack 页面，
/// 在零额外常驻内存开销的前提下提供常用应用集中入口。
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers/application_card_state_provider.dart';
import '../../../application/providers/favorite_apps_provider.dart';
import '../../../application/providers/installed_apps_provider.dart';
import '../../../core/config/routes.dart';
import '../../../core/config/theme.dart';
import '../../../core/i18n/l10n/app_localizations.dart';
import '../../../core/utils/app_notification_helpers.dart';
import '../../../core/utils/version_compare.dart';
import '../../../domain/models/installed_app.dart';
import '../../widgets/app_card_actions.dart';
import '../../widgets/widgets.dart';

/// 本地收藏应用列表面板。
class FavoriteAppsPanel extends ConsumerStatefulWidget {
  const FavoriteAppsPanel({super.key});

  @override
  ConsumerState<FavoriteAppsPanel> createState() => _FavoriteAppsPanelState();
}

class _FavoriteAppsPanelState extends ConsumerState<FavoriteAppsPanel> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// 按 appId 合并本机已安装最高版本，用于补齐收藏条目的最新展示信息。
  Map<String, InstalledApp> _indexInstalledByAppId(List<InstalledApp> apps) {
    final map = <String, InstalledApp>{};
    for (final app in apps) {
      final current = map[app.appId];
      if (current == null ||
          VersionCompare.greaterThan(app.version, current.version)) {
        map[app.appId] = app;
      }
    }
    return map;
  }

  List<InstalledApp> _filterApps(List<InstalledApp> apps) {
    if (_searchQuery.isEmpty) {
      return apps;
    }
    final query = _searchQuery.toLowerCase();
    return apps
        .where(
          (app) =>
              app.name.toLowerCase().contains(query) ||
              app.appId.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> _removeFavorite(InstalledApp app) async {
    final removed = await ref
        .read(favoriteAppsProvider.notifier)
        .removeFavorite(app.appId);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (removed) {
      showAppNotification(context, l10n.favoriteRemovedMessage(app.name));
    } else {
      showAppError(context, l10n.favoriteSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final favoritesState = ref.watch(favoriteAppsProvider);
    final installedApps = ref.watch(
      installedAppsProvider.select((state) => state.apps),
    );
    final cardStateIndex = ref.watch(applicationCardStateIndexProvider);

    final installedById = _indexInstalledByAppId(installedApps);
    final displayApps = favoritesState.records
        .map(
          (record) => record.toDisplayApp(
            installedMatch: installedById[record.appId],
          ),
        )
        .toList(growable: false);
    final filteredApps = _filterApps(displayApps);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            key: const Key('favorite-apps-search-field'),
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            decoration: InputDecoration(
              hintText: l10n.searchFavoriteApps,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: context.appColors.surfaceContainerLow,
            ),
          ),
        ),
        Expanded(
          child: _buildContent(
            context,
            l10n: l10n,
            hasAnyFavorites: displayApps.isNotEmpty,
            filteredApps: filteredApps,
            cardStateIndex: cardStateIndex,
          ),
        ),
      ],
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required AppLocalizations l10n,
    required bool hasAnyFavorites,
    required List<InstalledApp> filteredApps,
    required ApplicationCardStateIndex cardStateIndex,
  }) {
    if (!hasAnyFavorites) {
      return EmptyState(
        icon: Icons.star_outline_rounded,
        title: l10n.favoritesEmptyTitle,
        description: l10n.favoritesEmptyDescription,
      );
    }

    if (filteredApps.isEmpty) {
      return EmptyState(
        icon: Icons.search_off,
        title: l10n.noMatchingApp,
        description: l10n.noMatchingAppHint(_searchQuery),
        retryText: l10n.clearSearch,
        onRetry: () {
          _searchController.clear();
          setState(() {
            _searchQuery = '';
          });
        },
      );
    }

    return Semantics(
      label: l10n.a11yAppListArea,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: filteredApps.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          final app = filteredApps[index];
          final cardState = cardStateIndex.resolve(appId: app.appId);
          return AppCard(
            key: ValueKey('favorite-card-${app.appId}'),
            appId: app.appId,
            name: app.name,
            description:
                app.description ??
                (app.version.isNotEmpty ? 'v${app.version}' : app.appId),
            iconUrl: app.icon,
            buttonState: cardState.buttonState,
            progress: cardState.progress,
            isInstalling: cardState.isInstalling,
            onTap: () => context.goToAppDetail(app.appId, appInfo: app),
            onPrimaryPressed: (sourceIconKey) => handleAppCardPrimaryAction(
              context: context,
              ref: ref,
              buttonState: cardState.buttonState,
              appId: app.appId,
              appName: app.name,
              sourceIconKey: sourceIconKey,
              icon: app.icon,
            ),
            menuActions: [
              AppCardMenuAction(
                value: 'remove_favorite',
                label: l10n.favoriteRemove,
                icon: Icons.star_border_rounded,
                onSelected: () => _removeFavorite(app),
              ),
            ],
          );
        },
      ),
    );
  }
}
