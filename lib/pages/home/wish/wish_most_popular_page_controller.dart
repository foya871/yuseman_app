import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/wish/wish_ranking_model.dart';
import 'package:yuseman_app/services/user_service.dart';

class WishMostPopularPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final userService = Get.find<UserService>();
  final getArguments = Get.arguments;

  final PagingController<int, WishRankingModel> pagingController =
      PagingController(firstPageKey: 1);

  var deadline = "".obs; //截止时间
  var currentRanking = 0.obs;

  @override
  void onInit() {
    currentRanking.value = getArguments['currentRanking'] ?? 0;
    super.onInit();
    deadline.value = getCurrentSundayEndOfDay();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    return await getWishFountain(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getWishFountain();
  }

  ///获取当前星期天的最后时间(xxxx-xx-xx 23:59:59)
  String getCurrentSundayEndOfDay() {
    DateTime now = DateTime.now();
    int daysToSunday = DateTime.sunday - now.weekday;
    DateTime sunday = now.add(Duration(days: daysToSunday));
    DateTime sundayEndOfDay =
        DateTime(sunday.year, sunday.month, sunday.day, 23, 59, 59);
    return sundayEndOfDay.toString().split(".").first;
  }

  Future<IndicatorResult> getWishFountain({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        resetPage();
        pagingController.refresh();
      }
      final response = await Api.getWishFountain(page: page);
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

  ///许愿池助力
  wishHelp(WishRankingModel wish) async {
    SmartDialog.showLoading(msg: '操作中...');
    final response = await Api.wishHelp(wishId: wish.wishId ?? 0);
    if (response) {
      wish.toggleSupport();
      pagingController.notifyListeners(); // 通知刷新
      showToast("助力成功");
    }
    SmartDialog.dismiss();
  }
}
