import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:yuseman_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:yuseman_app/http/api_code.dart';
import 'package:yuseman_app/popups/buy_fail_dialog.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/services/user_service.dart';

const _pageSize = 60;
const _useObs = true;

class AnimeBloggerCollectionPageController
    extends BaseRefreshSimpleController<BloggerVideoCollectionModel> {
  @override
  bool get useObs => _useObs;

  @override
  Future<List<BloggerVideoCollectionModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchAnimeBloggerCollectionList(page: page, pageSize: _pageSize);
  }

  @override
  bool noMoreChecker(List<BloggerVideoCollectionModel> resp) =>
      resp.length < _pageSize;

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
