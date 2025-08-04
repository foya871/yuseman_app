import 'package:yuseman_app/model/classify/classify_models.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'shi_pin_tab_base_controller.dart';

const _pageSize = 50;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final ClassifyModel classify;
  final int sortType;

  _DataKeeper({
    required this.tabKey,
    required this.classify,
    required this.sortType,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByClassifyId(
      classifyId: classify.classifyId,
      mark: classify.mark,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;
}

class ShiPinTabVideosVerticalController extends ShiPinTabDefaultTabController {
  ShiPinTabVideosVerticalController(super.classify);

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

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tabKey: key,
      classify: classify,
      sortType: getSortTypeByIndex(key.index),
    );
  }
}
