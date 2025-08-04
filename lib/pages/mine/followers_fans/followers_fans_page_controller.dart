import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/mine/fans_follower_model.dart';

class FollowersFansPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  var title = '我的关注'.obs;
  final String getParameters = Get.parameters['title'] ?? "我的关注";
  final PagingController<int, FansFollowerModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    title.value = getParameters;
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await initHttpDatas(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await initHttpDatas();
  }

  Future<IndicatorResult> initHttpDatas({bool isRefresh = false}) {
    if (title.value == "我的关注") {
      return getFollowers(isRefresh: isRefresh);
    } else {
      return getFans(isRefresh: isRefresh);
    }
  }

  //获取关注列表
  Future<IndicatorResult> getFollowers({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getFollowers(page: page);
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

  //获取粉丝列表
  Future<IndicatorResult> getFans({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getFans(page: page);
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

  followersOrCanelFollowers(int? userId, bool? isAttention) async {
    SmartDialog.showLoading(msg: '加载中...');
    if (title.value == "我的关注") {
      await follwersCancel(toUserId: userId ?? 0);
    } else {
      if (isAttention == true) {
        await follwersCancel(toUserId: userId ?? 0);
      } else {
        await follwers(toUserId: userId ?? 0);
      }
    }
    onRefresh();
    SmartDialog.dismiss();
  }

  follwers({required int toUserId}) async {
    try {
      final response = await Api.follwers(toUserId: toUserId);
      if (response) {}
    } catch (e) {
      logger.e(e);
    }
  }

  follwersCancel({required int toUserId}) async {
    try {
      final response = await Api.follwersCancel(toUserId: toUserId);
      if (response) {}
    } catch (e) {
      logger.e(e);
    }
  }
}
