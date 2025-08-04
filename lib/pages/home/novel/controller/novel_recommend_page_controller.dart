import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/utils/logger.dart';

import '../../../../services/user_service.dart';

class NovelRecommendPageController extends GetxController {
  final userService = Get.find<UserService>();

  final PagingController<int, NovelModel> pagingController =
      PagingController(firstPageKey: 1);

  int fictionId = 1;
  int lastPageIndex = 0;

  initData(int fictionId) {
    this.fictionId = fictionId;
    lastPageIndex = 0;
    pagingController.refresh();
    pagingController.addPageRequestListener((pageKey) {
      if (lastPageIndex == pageKey) {
        lastPageIndex++;
      } else {
        lastPageIndex = pageKey;
      }
      getNovelRecommendDatas(lastPageIndex);
    });
  }

  ///获取推荐列表
  getNovelRecommendDatas(int pageIndex) async {
    try {
      final response = await Api.getNovelRecommendations(
          fictionId: fictionId, page: pageIndex);
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
      } else {
        pagingController.appendLastPage([]);
      }
    } catch (e) {
      logger.e(e);
    }
  }
}
