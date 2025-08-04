import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

import '../../../api/api.dart';

class MyPurchasesCommunityPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, CommunityModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getHttpData(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getHttpData();
  }

  Future<IndicatorResult> getHttpData({bool isRefresh = false}) async {
    try {
      final response = await Api.getBuyCommunityList(page: page);

      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingController.refresh();
        }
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
