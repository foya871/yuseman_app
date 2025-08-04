import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/choice/choice_models.dart';
import 'package:yuseman_app/model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final int choiceId;
  final int sortType;

  _DataKeeper({
    required this.tabKey,
    required this.choiceId,
    required this.sortType,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByChoice(
      choiceId: choiceId,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;
}

class AnimeChoiceDetailPageController extends BaseRefreshDefaultTabController {
  static final sortTabs = ['最新', '推荐', '最热'];
  static const sortTabLatestIndex = 0;
  static const sortTabRecIndex = 1;
  static const sortTabHotIndex = 2;

  ChoiceBaseModel choice = ChoiceBaseModel.empty();

  @override
  bool get useObs => _useObs;

  @override
  void onInit() {
    final choice = Get.arguments['choice'];
    if (choice is ChoiceBaseModel) {
      this.choice = choice;
    }
    super.onInit();
  }

  static int getSortTypeByIndex(int index) {
    return switch (index) {
      sortTabLatestIndex => 1,
      sortTabRecIndex => 2,
      sortTabHotIndex => 3,
      _ => 1
    };
  }

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tabKey: tabKey,
      choiceId: choice.choiceId,
      sortType: getSortTypeByIndex(key.index),
    );
  }
}
