import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/mine/withdraw_record_model.dart';

class WithdrawRecordsPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, WithdrawRecordModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getWithdrawRecords(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getWithdrawRecords();
  }

  Future<IndicatorResult> getWithdrawRecords({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getWithdrawRecords(page: page);
      if (response.isNotEmpty) {
        pagingController.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        pagingController.appendLastPage([]);
        if (isRefresh) {
          return IndicatorResult.success;
        } else {
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
