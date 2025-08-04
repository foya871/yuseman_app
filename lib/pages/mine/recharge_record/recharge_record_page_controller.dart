import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../model/pay/user_recharge_historys_model.dart';

class RechargeRecordPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, UserRechargeHistorysModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getRechargeRecord(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getRechargeRecord();
  }

  //获取充值记录
  Future<IndicatorResult> getRechargeRecord({bool isRefresh = false}) async {
    try {
      final response =
          await Api.getUserPurchaseHistorys(page: page, rechType: 3);

      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingController.refresh();
        }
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

  getPayTypeImage(int payType) {
    switch (payType) {
      case 0:
        return AppImagePath.pay_balance;
      case 1:
        return AppImagePath.pay_ali;
      case 2:
        return AppImagePath.pay_we_chat;
    }
  }
}
