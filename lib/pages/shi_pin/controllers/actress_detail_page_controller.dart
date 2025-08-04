import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_share_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/actress/actress_models.dart';
import 'package:yuseman_app/model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final int? actressId;
  final int sortType;

  _DataKeeper({
    required this.tabKey,
    required this.actressId,
    required this.sortType,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    if (actressId == null) return Future.value();
    return Api.fetchActressDetailVideoList(
      actressId: actressId!,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;
}

class ActressDetailPageController extends BaseRefreshShareTabController
    with GetSingleTickerProviderStateMixin {
  static final sortTabs = ['最新', '推荐', '人气'];
  static const sortTabLatestIndex = 0;
  static const sortTabRecIndex = 1;
  static const sortTabFavIndex = 2;

  static int getSortTypeByIndex(int index) {
    return switch (index) {
      sortTabLatestIndex => 1,
      sortTabRecIndex => 2,
      sortTabFavIndex => 3,
      _ => 1
    };
  }

  late final TabController tabController;
  int? _actressId = 0;
  final actress = ActressModel.empty().obs;

  ActressDetailPageController() : super(enableJump: false);

  @override
  bool get useObs => _useObs;

  // @override
  // BaseRefreshDataKeeperWithERController initDataKeeper(
  //     BaseRefreshTabKey tabKey) {
  //   final key = tabKey as BaseRefreshTabIndexKey;
  //   return _DataKeeper(tabKey: tabKey, sortType: getSortTypeByIndex(key.index));
  // }

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tabKey: tabKey,
      actressId: _actressId,
      sortType: getSortTypeByIndex(key.index),
    );
  }

  void onTabIndexChange(int index) {
    onTabChange(BaseRefreshTabIndexKey(index));
  }

  void toogleFavorite() async {
    if (actress.value.isEmpty) return;
    final ok = await Api.toogleFavoriteActress(
      actress.value.actressId,
      favorite: actress.value.favorite,
    );
    if (ok) {
      actress.update((v) {
        if (v == null) return;
        v.favorite = !v.favorite;
      });
    }
  }

  @override
  void onInit() {
    tabController = TabController(length: sortTabs.length, vsync: this);
    currentTabKey = BaseRefreshTabIndexKey(tabController.index);
    // 两种, 一种id， 一种model
    final actressId = Get.arguments?['actressId'];
    final showV = Get.arguments?['showV'] ?? false;
    _actressId = actressId;
    if (actressId is int) {
      Api.fetchActressDetail(actressId).then((v) {
        if (v != null) {
          v.showV = showV;
          actress.value = v;
        }
      });
      super.onInit();
    }
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
