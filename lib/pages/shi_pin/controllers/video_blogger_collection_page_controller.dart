import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:yuseman_app/http/api_code.dart';
import 'package:yuseman_app/popups/buy_fail_dialog.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/services/user_service.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<BloggerVideoCollectionModel> {
  final BaseRefreshTabIndexKey tabKey;
  final int videoMark;

  _DataKeeper({required this.tabKey, required this.videoMark});

  @override
  bool get useObs => _useObs;

  @override
  Future<List<BloggerVideoCollectionModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideoBloggerCollectionList(
      page: page,
      pageSize: _pageSize,
      videoMark: videoMark,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class VideoBloggerCollectionPageController
    extends BaseRefreshDefaultTabController {
  static final typeTabs = ['长视频', '短视频'];
  static const typeTabLongIndex = 0;
  static const typeTabShortIndex = 1;

  static int getVideoMarkByIndex(int index) {
    return switch (index) {
      typeTabLongIndex => 1,
      typeTabShortIndex => 2,
      _ => 1
    };
  }

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(tabKey: key, videoMark: getVideoMarkByIndex(key.index));
  }

  void onTapBuy(BloggerVideoCollectionModel collection) async {
    final userService = Get.find<UserService>();
    if (!userService.checkGold(collection.price)) {
      BuyFailDialog().show();
      return;
    }
    final future = Api.buyBloggerCollection(collection.collectionId);
    final resp = await FutureLoadingDialog(future).show();
    if (resp == null) return;
    ApiCode.handle(resp, successToast: '购买成功');
  }
}
