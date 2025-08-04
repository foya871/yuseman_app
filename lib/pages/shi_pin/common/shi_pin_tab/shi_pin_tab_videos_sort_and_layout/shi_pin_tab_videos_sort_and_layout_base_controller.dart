import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_share_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/classify/classify_models.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import '../../base/shi_pin_sort_layout_controller.dart';
import '../shi_pin_tab_base_controller.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final ClassifyModel classify;
  final int sortType;

  _DataKeeper({required this.classify, required this.sortType});

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.fetchVideosByClassifyId(
        classifyId: classify.classifyId,
        page: page,
        pageSize: _pageSize,
        sortType: sortType,
        mark: ClassifyMarkEnum.shiPin,
      );

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class ShiPinTabVideosSortAndLayoutBaseController
    extends ShiPinTabShareTabController
    with ShiPinSortLayoutController, GetSingleTickerProviderStateMixin {
  ShiPinTabVideosSortAndLayoutBaseController(super.classify)
      : super(enableJump: false);

  final tabs = ['最近更新', '本周最热', '最多观看', '十分钟以上'];
  static const tabIndexLatest = 0;
  static const tabIndexWeekHot = 1;
  static const tabIndexMostPlayed = 2;
  static const tabIndex10Min = 3;

  late final TabController tabController;
  int _getSortTypeByIndex(int index) => index + 1;

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      classify: classify,
      sortType: _getSortTypeByIndex(key.index),
    );
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this)
      ..addListener(() {
        if (tabController.indexIsChanging) return;
        onTabChange(BaseRefreshTabIndexKey(tabController.index));
      });
    currentTabKey = BaseRefreshTabIndexKey(0);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
