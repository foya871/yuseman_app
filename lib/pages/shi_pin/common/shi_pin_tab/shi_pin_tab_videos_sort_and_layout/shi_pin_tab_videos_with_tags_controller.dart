import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/utils/consts.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/tag/tags_model.dart';
import 'shi_pin_tab_videos_sort_and_layout_base_controller.dart';

const _tagSize = 16;

class ShiPinTabVideosWithTagsController
    extends ShiPinTabVideosSortAndLayoutBaseController {
  ShiPinTabVideosWithTagsController(super.classify);
  final tags = <TagsModel>[].obs;

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final tagsFuture = Api.fetchVideoTagsList(
      page: Consts.pageFirst,
      pageSize: _tagSize,
    );
    final future = super.onRefresh(checkNoMore);
    final tags = await tagsFuture;
    if (tags != null) {
      this.tags.assignAll(tags);
    }
    return await future;
  }
}
