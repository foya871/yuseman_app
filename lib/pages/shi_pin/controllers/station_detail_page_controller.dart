import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/station_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final int stationId;
  final int sortType;

  _DataKeeper({
    required this.tabKey,
    required this.stationId,
    required this.sortType,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosMoreByStationId(
      stationId: stationId,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class StationDetailPageController extends BaseRefreshDefaultTabController {
  static final sortTabs = ['最新', '推荐', '人气'];
  static const sortTypeLatestIndex = 0;
  static const sortTypeRecIndex = 1;
  static const sortTypeHotIndex = 2;

  static int getSortTypeByIndex(int index) {
    return switch (index) {
      sortTypeLatestIndex => 1,
      sortTypeRecIndex => 2,
      sortTypeHotIndex => 3,
      _ => 1
    };
  }

  var station = StationModel.empty();
  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tabKey: tabKey,
      stationId: station.stationId,
      sortType: getSortTypeByIndex(key.index),
    );
  }

  @override
  void onInit() {
    final station = Get.arguments['station'];
    if (station is StationModel) {
      this.station = station;
    }
    super.onInit();
  }
}
