import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

class RecordsComicPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final Map<int, Map<int, PagingController<int, ComicCellModel>>>
      pagingControllers = {};

  final Map<int, Map<int, int>> pageIndices = {};

  int tabIndex = 0;
  int filterIndex = 0;

  void initializePagingControllers(int tabIndex, int filterIndex) {
    this.tabIndex = tabIndex;
    this.filterIndex = filterIndex;

    // 确保 pagingControllers[tabIndex] 被初始化
    if (pagingControllers[tabIndex] == null) {
      pagingControllers[tabIndex] = {};
    }

    // 确保 filterIndex 在 tabIndex 对应的 pagingControllers 内被初始化
    if (pagingControllers[tabIndex]?[filterIndex] == null) {
      pagingControllers[tabIndex]?[filterIndex] =
          PagingController<int, ComicCellModel>(firstPageKey: 1);
    }

    // 确保 pageIndices 对应的值被初始化
    if (pageIndices[tabIndex] == null) {
      pageIndices[tabIndex] = {};
    }

    if (pageIndices[tabIndex]?[filterIndex] == null) {
      pageIndices[tabIndex]?[filterIndex] = 1;
    }
  }

  // 初始化 tabIndex 和 filterIndex
  void initIndex(int tabIndex, int filterIndex) {
    this.tabIndex = tabIndex;
    this.filterIndex = filterIndex;
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    return await getData(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return await getData();
  }

  Future<IndicatorResult> getData({bool isRefresh = false}) async {
    try {
      // 获取当前 tab 和 filter 的分页控制器
      var currentPagingController = pagingControllers[tabIndex]?[filterIndex];
      if (currentPagingController == null) {
        return IndicatorResult.fail; // 防止分页控制器为空
      }

      if (isRefresh) {
        // 刷新时重置页码
        pageIndices[tabIndex]?[filterIndex] = 1;
        currentPagingController.refresh();
      } else {
        // 加载更多时增加页码
        pageIndices[tabIndex]?[filterIndex] =
            (pageIndices[tabIndex]?[filterIndex]!)! + 1;
      }

      final resp = await Api.getUserWatchRecords<ComicCellModel>(
          searchType: 1,
          page: pageIndices[tabIndex]?[filterIndex] ?? 1,
          complete: ComicCellModel.fromJson);

      if (resp.isNotEmpty) {
        // 请求成功，追加数据
        currentPagingController.appendPage(
            resp, pageIndices[tabIndex]?[filterIndex]!);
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
