import 'package:get/get.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/popups/buy_fail_dialog.dart';
import 'package:yuseman_app/utils/utils.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:yuseman_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:yuseman_app/http/api_code.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/services/user_service.dart';

const _pageSize = 60;
const _useObs = true;

class BloggerCollectionDetailPageController
    extends BaseRefreshSimpleController<VideoBaseModel> with StateMixin {
  int? collectionId;
  final collection = BloggerVideoCollectionModel.empty().obs;

  final isBuy = false.obs;

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    if (collectionId == null) return Future.value(null);
    final resp = await Api.fetchVideosByCollection(
      collectionId: collectionId!,
      page: page,
      pageSize: _pageSize,
    );
    if (resp == null) return null;
    if (isRefresh) {
      isBuy.value = resp.isBuy;
      collection.value = BloggerVideoCollectionModel.custom(
        collectionId: collectionId!,
        collectionName: resp.collectionName,
        price: resp.price,
        videoMark: resp.videoMark,
      );
    }
    return resp.list;
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  void onTapBuy() async {
    if (collectionId == null) return;
    final userService = Get.find<UserService>();
    if (!userService.checkGold(collection.value.price)) {
      BuyFailDialog().show();
      return;
    }
    final future = Api.buyBloggerCollection(collectionId!);
    final resp = await FutureLoadingDialog(future).show();
    if (resp == null) return;
    ApiCode.handle(resp, successToast: '购买成功');
  }

  @override
  void onInit() {
    collectionId = Utils.asType(Get.arguments?['collectionId']);
    super.onInit();
  }
}
