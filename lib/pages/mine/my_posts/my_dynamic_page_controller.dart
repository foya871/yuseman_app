import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/services/user_service.dart';

class MyDynamicPageController extends BaseRefreshController
    with BaseRefreshPageCounter, GetSingleTickerProviderStateMixin {
  late final TabController tabController;

  final UserService userService = Get.find<UserService>();
  final Map<int, Map<int, PagingController<int, CommunityModel>>>
      pagingControllers = {};

  final currentIndex = 0.obs;
  final Map<int, Map<int, int>> pageIndices = {};
  int tabIndex = 0;
  int filterIndex = 0;

  late List<Tab> tabs;

  Map<int, int> itemTotal = {0: 0, 1: 0, 2: 0}.obs;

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
          PagingController<int, CommunityModel>(firstPageKey: 1);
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
  void onInit() {
    tabController = TabController(length: 3, vsync: this);
    tabs = const [
      Tab(text: "已通过"),
      Tab(text: "审核中"),
      Tab(text: "未通过"),
    ];
    tabController.animation?.addListener(() {
      onChangeTabIndex(tabController.index);
    });
    tabController.addListener(() {
      onChangeTabIndex(tabController.index);
    });
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    return await getHttpData(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return await getHttpData();
  }

  Future<IndicatorResult> getHttpData({bool isRefresh = false}) async {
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

      final response = await Api.getMyDynamic(
        page: pageIndices[tabIndex]?[filterIndex] ?? 1,
        pageSize: 20,
        status: getStatus(),
        // userId: userService.user.userId!,
        type: 0,
      );

      if (response.isNotEmpty) {
        // 请求成功，追加数据
        currentPagingController.appendPage(
            response, pageIndices[tabIndex]?[filterIndex]!);
        itemTotal[tabIndex] = currentPagingController.itemList?.length ?? 0;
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

  ///删除审核不通过的帖子
  Future<void> communityDel() async {
    final result = await Api.communityDel();
    if (result) {
      EasyToast.show('删除成功');
      onRefresh();
    }
  }

  // RxInt itemCount = 0.obs;

  int getStatus() {
    switch (tabIndex) {
      case 0:
        return 2;
      case 1:
        return 1;
      case 2:
        return 3;
      default:
        return 2;
    }
  }

  void onChangeTabIndex(int index) {
    if (currentIndex.value != index) {
      currentIndex.value = index;
    }
  }
}
