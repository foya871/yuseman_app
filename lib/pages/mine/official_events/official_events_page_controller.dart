import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

import 'package:yuseman_app/model/mine/activity_center_model.dart';

class OfficialEventsPageController extends BaseRefreshController
    with BaseRefreshPageCounter, GetSingleTickerProviderStateMixin {
  late int tabIndex;
  PageController pageController = PageController();

  final Map<int, PagingController<int, ActivityCenterModel>> pagingControllers =
      {};
  final Map<int, int> pageIndices = {
    0: 1, // "官方活动"
    1: 1, // "日常活动"
    2: 1, // "社区活动"
  };

  @override
  void onInit() {
    super.onInit();
    pagingControllers[0] = PagingController(firstPageKey: 1);
    pagingControllers[1] = PagingController(firstPageKey: 1);
    pagingControllers[2] = PagingController(firstPageKey: 1);
  }

  void initTabIndex(int tabIndex) {
    this.tabIndex = tabIndex;
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getActivityCenterDatas(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getActivityCenterDatas();
  }

  Future<IndicatorResult> getActivityCenterDatas(
      {bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pageIndices[tabIndex] = 1;
        pagingControllers[tabIndex]?.refresh();
      } else {
        pageIndices[tabIndex] = pageIndices[tabIndex]! + 1;
      }
      final response = await Api.getActivityList(
          classifyType: tabIndex + 1, page: pageIndices[tabIndex]!);
      if (response.isNotEmpty) {
        pagingControllers[tabIndex]
            ?.appendPage(response, pageIndices[tabIndex]);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingControllers[tabIndex]?.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingControllers[tabIndex]?.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  // int _getStatusForTab(int tabIndex) {
  //   switch (tabIndex) {
  //     case 0:
  //       return 1; // "官方活动"
  //     case 1:
  //       return 2; // "日常活动"
  //     case 2:
  //       return 3; // "社区活动"
  //     default:
  //       return 0;
  //   }
  // }
}
