import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:yuseman_app/api/api.dart';

class NovelTabListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final Map<int, Map<int, PagingController<int, NovelModel>>>
      pagingControllers = {};

  final Map<int, Map<int, int>> pageIndices = {};

  int currentCategoriesIndex = 0;
  int currentFilterIndex = 2;

  void initializePagingControllers(int categoriesIndex, int filterIndex) {
    currentCategoriesIndex = categoriesIndex;
    currentFilterIndex = _normalizeFilterIndex(filterIndex + 1);
    _initializePagingControllerAndPageIndex();
  }

  void _initializePagingControllerAndPageIndex() {
    if (pagingControllers[currentCategoriesIndex] == null) {
      pagingControllers[currentCategoriesIndex] = {};
    }

    if (pagingControllers[currentCategoriesIndex]?[currentFilterIndex] ==
        null) {
      pagingControllers[currentCategoriesIndex]?[currentFilterIndex] =
          PagingController<int, NovelModel>(firstPageKey: 1);
    }
    if (pageIndices[currentCategoriesIndex] == null) {
      pageIndices[currentCategoriesIndex] = {};
    }

    if (pageIndices[currentCategoriesIndex]?[currentFilterIndex] == null) {
      pageIndices[currentCategoriesIndex]?[currentFilterIndex] = 1;
    }
  }

  int _normalizeFilterIndex(int filterIndex) {
    // if (filterIndex == 1) return 2;
    // if (filterIndex == 2) return 1;
    return filterIndex;
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    return await getNovelDatas(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return await getNovelDatas();
  }

  Future<IndicatorResult> getNovelDatas({bool isRefresh = false}) async {
    try {
      // 获取当前 tab 和 filter 的分页控制器
      var currentPagingController =
          pagingControllers[currentCategoriesIndex]?[currentFilterIndex];
      if (currentPagingController == null) {
        return IndicatorResult.fail; // 防止分页控制器为空
      }

      if (isRefresh) {
        // 刷新时重置页码
        pageIndices[currentCategoriesIndex]?[currentFilterIndex] = 1;
        currentPagingController.refresh();
      } else {
        // 加载更多时增加页码
        pageIndices[currentCategoriesIndex]?[currentFilterIndex] =
            (pageIndices[currentCategoriesIndex]?[currentFilterIndex]!)! + 1;
      }
      final response = await Api.getNovelList(
        classId: currentCategoriesIndex,
        sortType: currentFilterIndex,
        page: page,
        pageSize: 60,
      );

      if (response.isNotEmpty) {
        // 请求成功，追加数据
        currentPagingController.appendPage(response,
            pageIndices[currentCategoriesIndex]?[currentFilterIndex]!);
        return IndicatorResult.success;
      } else {
        // 如果没有更多数据
        currentPagingController.appendLastPage([]);
        return isRefresh ? IndicatorResult.success : IndicatorResult.noMore;
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
