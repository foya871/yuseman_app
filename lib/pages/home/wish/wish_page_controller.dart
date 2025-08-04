import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

import '../../../api/api.dart';
import '../../../model/wish/wish_comics_model.dart';
import '../../../services/user_service.dart';

class WishPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final userService = Get.find<UserService>();
  final PagingController<int, WishComicsModel> pagingController =
      PagingController(firstPageKey: 1);

  var currentRanking = 1.obs;

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getWishHistory(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getWishHistory();
  }

  Future<IndicatorResult> getWishHistory({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getWishHistory(page: page);
      if (response.isNotEmpty) {
        pagingController.appendPage(response, page);
        currentRanking.value =
            (pagingController.itemList?.first.number ?? 0) + 1;
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingController.refresh();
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
