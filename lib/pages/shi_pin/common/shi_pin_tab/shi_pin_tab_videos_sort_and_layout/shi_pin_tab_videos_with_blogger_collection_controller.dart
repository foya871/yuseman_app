import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/utils/consts.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'shi_pin_tab_videos_sort_and_layout_base_controller.dart';

const _pageSize = 5;

class ShiPinTabVideosWithBloggerCollectionController
    extends ShiPinTabVideosSortAndLayoutBaseController {
  ShiPinTabVideosWithBloggerCollectionController(super.classify);
  final bloggerCollections = <BloggerVideoCollectionModel>[].obs;

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final bloggerCollectionFuture = Api.getBloggerCollectionByClassify(
      classifyId: classify.classifyId,
      page: Consts.pageFirst,
      pageSize: _pageSize,
    );
    final future = super.onRefresh(checkNoMore);
    final bloggerCollections = await bloggerCollectionFuture;
    if (bloggerCollections != null) {
      this.bloggerCollections.assignAll(bloggerCollections);
    }
    return await future;
  }
}
