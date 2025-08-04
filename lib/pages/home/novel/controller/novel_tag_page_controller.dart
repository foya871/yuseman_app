import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

class NovelTagPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final getArguments = Get.arguments;
  var tagId = 0;
  var tagName = "".obs;
  final PagingController<int, NovelModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    tagId = getArguments['tagId'] ?? 0;
    tagName.value = getArguments['tagName'] ?? "";
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getNovelListByTag(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getNovelListByTag();
  }

  Future<IndicatorResult> getNovelListByTag({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getNovelListByTag(page: page, tagId: tagId);
      if (response.isNotEmpty) {
        pagingController.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingController.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingController.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
