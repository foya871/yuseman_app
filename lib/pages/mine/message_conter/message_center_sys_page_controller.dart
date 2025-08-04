import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/mine/sys_notice_model.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';

import '../../../api/api.dart';

class MessageCenterSysPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  String title = '公告';
  final PagingController<int, SysNoticeModelResp> pagingController =
      PagingController(firstPageKey: 1);
  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    getHttpData(isRefresh: true);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    getHttpData(isRefresh: false);
    return IndicatorResult.success;
  }

  Future<IndicatorResult> getHttpData({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getSysNotice(page: page, pageSize: 20);
      if (response != null && response.isNotEmpty) {
        pagingController.appendPage(response, page);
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
