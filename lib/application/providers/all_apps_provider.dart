import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/config/app_config.dart';
import '../../core/logging/app_logger.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exceptions.dart';
import '../../core/utils/locale_utils.dart';
import '../../data/mappers/app_list_mapper.dart';
import '../../data/models/api_dto.dart';
import '../../domain/models/recommend_models.dart';
import 'api_provider.dart';
import 'global_provider.dart';

part 'all_apps_provider.freezed.dart';
part 'all_apps_provider.g.dart';

/// 全部应用页数据
class AllAppsData {
  const AllAppsData({required this.categories, required this.apps});

  final List<CategoryInfo> categories;
  final PaginatedResponse<RecommendAppInfo> apps;

  /// 创建副本
  AllAppsData copyWith({
    List<CategoryInfo>? categories,
    PaginatedResponse<RecommendAppInfo>? apps,
  }) {
    return AllAppsData(
      categories: categories ?? this.categories,
      apps: apps ?? this.apps,
    );
  }
}

/// 全部应用页状态
@freezed
sealed class AllAppsState with _$AllAppsState {
  const factory AllAppsState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? error,
    AllAppsData? data,
    @Default(0) int selectedCategoryIndex,
    @Default(1) int currentPage,
  }) = _AllAppsState;
}

/// 全部应用页分页大小，与 Rust 旧版保持一致
const int _allAppsPageSize = 30;

/// 全部应用页状态 Provider
@riverpod
class AllApps extends _$AllApps {
  /// 切换分类时废弃上一轮首屏及补页，避免旧结果覆盖当前标题和数量。
  int _requestGeneration = 0;

  String get _arch => resolveRequestArch(ref);

  @override
  AllAppsState build() {
    // 初始化时加载数据
    Future.microtask(() => loadData());
    return const AllAppsState();
  }

  /// 加载初始数据
  Future<void> loadData({bool refreshCategories = true}) async {
    final generation = ++_requestGeneration;
    state = state.copyWith(isLoading: true, isLoadingMore: false, error: null);

    try {
      final apiService = ref.read(appApiServiceProvider);

      // 获取选中的分类 ID
      final categoryId = _getSelectedCategoryId();

      // 切换时复用当前导航；主动刷新后按分类 ID 匹配，兼容服务端调整顺序。
      final categories = refreshCategories || state.data == null
          ? _convertCategories(
              (await apiService.getDisCategoryList()).data.data,
            )
          : state.data!.categories;
      if (!ref.mounted || generation != _requestGeneration) return;
      final index = categoryId == null
          ? 0
          : categories.indexWhere((item) => item.code == categoryId);
      final apps = await _fetchApps(1, index > 0 ? categoryId : null);
      if (!ref.mounted || generation != _requestGeneration) return;
      state = state.copyWith(
        selectedCategoryIndex: index > 0 ? index : 0,
        isLoading: false,
        data: AllAppsData(categories: categories, apps: apps),
        currentPage: 1,
      );
    } catch (e, s) {
      if (!ref.mounted || generation != _requestGeneration) return;
      AppLogger.error('加载全部应用数据失败', e, s);
      state = state.copyWith(isLoading: false, error: presentAppError(e));
    }
  }

  /// 获取选中的分类 ID（来自 getDisCategoryList 返回的 categoryId）
  String? _getSelectedCategoryId() {
    final categories = state.data?.categories ?? [];
    // index=0 是"全部"虚拟项，返回 null 表示全部应用
    if (categories.isEmpty || state.selectedCategoryIndex == 0) {
      return null;
    }
    if (state.selectedCategoryIndex < categories.length) {
      return categories[state.selectedCategoryIndex].code;
    }
    return null;
  }

  /// 刷新数据
  Future<void> refresh() async {
    await loadData();
  }

  /// 加载更多应用
  Future<void> loadMore() async {
    final generation = _requestGeneration;
    if (state.isLoading ||
        state.error != null ||
        state.isLoadingMore ||
        state.data?.apps.hasMore != true) {
      return;
    }

    // 达到列表内存上限：置 hasMore=false 终止自动补页（页面常驻 IndexedStack，
    // 无限累积会让多份全量列表同时驻留内存），更深的检索应走搜索/分类。
    final currentItems = state.data?.apps.items;
    if (currentItems != null && currentItems.length >= AppConfig.maxListItems) {
      final apps = state.data!.apps;
      state = state.copyWith(
        data: state.data?.copyWith(
          apps: PaginatedResponse<RecommendAppInfo>(
            items: apps.items,
            total: apps.total,
            page: apps.page,
            pageSize: apps.pageSize,
            hasMore: false,
          ),
        ),
      );
      return;
    }

    state = state.copyWith(isLoadingMore: true);

    try {
      final nextPage = state.currentPage + 1;
      final categoryId = _getSelectedCategoryId();
      final newApps = await _fetchApps(nextPage, categoryId);

      if (!ref.mounted || generation != _requestGeneration) return;
      final currentApps = state.data?.apps.items ?? [];
      final mergedApps = <RecommendAppInfo>[...currentApps, ...newApps.items];

      state = state.copyWith(
        isLoadingMore: false,
        currentPage: nextPage,
        data: state.data?.copyWith(
          apps: PaginatedResponse<RecommendAppInfo>(
            items: mergedApps,
            total: newApps.total,
            page: nextPage,
            pageSize: _allAppsPageSize,
            hasMore: newApps.hasMore,
          ),
        ),
      );
    } catch (e, s) {
      if (!ref.mounted || generation != _requestGeneration) return;
      AppLogger.error('加载更多应用失败', e, s);
      state = state.copyWith(isLoadingMore: false);
    }
  }

  /// 选择分类
  void selectCategory(int index) {
    if (index == state.selectedCategoryIndex) return;

    state = state.copyWith(selectedCategoryIndex: index);
    loadData(refreshCategories: false);
  }

  /// 获取应用列表
  ///
  /// 统一使用 `/visit/getSearchAppList`，与 Rust 旧版行为一致：
  /// - [categoryId] == null：查询全部应用
  /// - [categoryId] != null：按真实 categoryId 过滤
  Future<PaginatedResponse<RecommendAppInfo>> _fetchApps(
    int page,
    String? categoryId,
  ) async {
    final apiService = ref.read(appApiServiceProvider);

    final response = await apiService.getSearchAppList(
      SearchAppListRequest(
        keyword: '',
        categoryId: categoryId,
        pageNo: page,
        pageSize: _allAppsPageSize,
        arch: _arch,
        lan: resolveApiLang(ApiClient.getLocale?.call()),
      ),
    );
    return mapAppListToRecommendApps(
      response.data.data,
      pageSize: _allAppsPageSize,
    );
  }

  /// 转换分类数据
  List<CategoryInfo> _convertCategories(List<CategoryDTO> dtos) {
    // 添加"全部"分类
    final categories = <CategoryInfo>[
      const CategoryInfo(code: 'all', name: '全部', appCount: 0),
    ];

    categories.addAll(
      dtos.map(
        (dto) => CategoryInfo(
          code: dto.categoryId,
          name: dto.categoryName,
          icon: dto.categoryIcon,
          appCount: dto.appCount ?? 0,
        ),
      ),
    );

    return categories;
  }
}
