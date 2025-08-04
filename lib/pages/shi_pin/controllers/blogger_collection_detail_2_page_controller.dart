import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final int classifyId;
  final int collectionId;
  final int sortType;

  _DataKeeper({
    required this.classifyId,
    required this.collectionId,
    required this.sortType,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final resp = await Api.fetchVideosByClassifyId(
      collectionId: collectionId,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
      classifyId: classifyId,
      mark: ClassifyMarkEnum.shiPin,
    );
    return resp;
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class BloggerCollectionDetail2PageController
    extends BaseRefreshDefaultTabController {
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

  late final int classifyId;
  late final BloggerVideoCollectionModel model;
  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      classifyId: classifyId,
      collectionId: model.collectionId,
      sortType: getSortTypeByIndex(key.index),
    );
  }

  @override
  void onInit() {
    classifyId = Utils.asType<int>(Get.arguments['classifyId'])!;
    model =
        Utils.asType<BloggerVideoCollectionModel>(Get.arguments['collection'])!;
    super.onInit();
  }
}
