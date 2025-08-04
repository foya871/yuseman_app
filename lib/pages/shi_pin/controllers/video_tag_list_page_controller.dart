import 'package:collection/collection.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:yuseman_app/utils/consts.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/tag/tags_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;
const _tagPageSize = 67;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final VideoMarkType videoMark;
  final String Function() tagsTitleGetter;
  final int Function() sortTypeGetter;

  _DataKeeper({
    required this.tabKey,
    required this.videoMark,
    required this.tagsTitleGetter,
    required this.sortTypeGetter,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByTagsTitle(
      tagsTitle: tagsTitleGetter(),
      mark: ClassifyMarkEnum.shiPin,
      videoMark: videoMark,
      page: page,
      pageSize: _pageSize,
      sortType: sortTypeGetter(),
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;
}

class VideoTagListPageController extends BaseRefreshDefaultTabController
    with StateMixin {
  static final typeTabs = ['长视频', '短视频'];
  static const typeTabIndexLong = 0;
  static const typeTabIndexShort = 1;
  static final sortTabs = ['最新', '推荐', '人气'];
  static const sortTabIndexLatest = 0;
  static const sortTabIndexRec = 1;
  static const sortTabIndexFav = 2;

  static int getSortTypeBySortTabIndex(int sortTabIndex) {
    return switch (sortTabIndex) {
      sortTabIndexLatest => 1,
      sortTabIndexRec => 2,
      sortTabIndexFav => 3,
      _ => 1,
    };
  }

  static int getVideoMarkByTypeTabIndex(int typeTabIndex) {
    return switch (typeTabIndex) {
      typeTabIndexLong => VideoMarkTypeEnum.long,
      typeTabIndexShort => VideoMarkTypeEnum.short,
      _ => VideoMarkTypeEnum.long,
    };
  }

  List<List<TagsModel>> tagList = [];
  // <typeTabIndex, model>
  final selectedTags = <int, TagsModel>{}.obs;
  final selectedSortIndex = <int, int>{}.obs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;

    return _DataKeeper(
      tabKey: key,
      videoMark: getVideoMarkByTypeTabIndex(key.index),
      tagsTitleGetter: () => selectedTags[key.index]!.tagsTitle ?? '',
      sortTypeGetter: () =>
          getSortTypeBySortTabIndex(selectedSortIndex[key.index]!),
    );
  }

  void onTapTag(int typeTabIndex, TagsModel tag) {
    if (selectedTags[typeTabIndex]?.tagsId == tag.tagsId) {
      return;
    }
    selectedTags[typeTabIndex] = tag;
    final tabKey = BaseRefreshTabIndexKey(typeTabIndex);
    FutureLoadingDialog(onRefresh(tabKey)).show();
  }

  void onTapSortTab(int typeTabIndex, int sortTabIndex) {
    if (selectedSortIndex[typeTabIndex] == sortTabIndex) return;
    selectedSortIndex[typeTabIndex] = sortTabIndex;

    final tabKey = BaseRefreshTabIndexKey(typeTabIndex);
    FutureLoadingDialog(onRefresh(tabKey)).show();
  }

  void fetchClassify() async {
    change(null, status: RxStatus.loading());
    // 需要和typeTabs对应
    final resp = await Api.fetchVideoTagsList(
      page: Consts.pageFirst,
      pageSize: _tagPageSize,
    );
    if (resp == null) {
      change(null, status: RxStatus.error());
    } else {
      tagList = [resp, resp];
      typeTabs.forEachIndexed((i, e) {
        selectedTags[i] = tagList[i].firstOrNull ?? TagsModel.empty();
        selectedSortIndex[i] = sortTabIndexLatest;
      });
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    fetchClassify();
    super.onInit();
  }
}
