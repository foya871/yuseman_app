import 'package:get/get.dart';

import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/model/classify/classify_models.dart';
import 'shi_pin_tab_actress_controller.dart';
import 'shi_pin_tab_actress_widget.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_empty_widget.dart';
import 'shi_pin_tab_stations_general_controller.dart';
import 'shi_pin_tab_stations_general_widget.dart';
import 'shi_pin_tab_stations_tui_jian_controller.dart';
import 'shi_pin_tab_stations_tui_jian_widget.dart';
import 'shi_pin_tab_videos_big_controller.dart';
import 'shi_pin_tab_videos_big_widget.dart';
import 'shi_pin_tab_videos_latest_controller.dart';
import 'shi_pin_tab_videos_latest_widget.dart';
import 'shi_pin_tab_videos_sort_and_layout/shi_pin_tab_videos_with_blogger_collection_controller.dart';
import 'shi_pin_tab_videos_sort_and_layout/shi_pin_tab_videos_with_blogger_collection_widget.dart';
import 'shi_pin_tab_videos_sort_and_layout/shi_pin_tab_videos_with_tags_controller.dart';
import 'shi_pin_tab_videos_sort_and_layout/shi_pin_tab_videos_with_tags_widget.dart';
import 'shi_pin_tab_videos_vertical_controller.dart';
import 'shi_pin_tab_videos_vertical_widget.dart';

abstract class ShiPinTabFactory {
  static ShiPinTabBaseWidget create(ClassifyModel classify) {
    final tag = _tagBuilder(classify.classifyId);
    return switch (classify.type) {
      ClassifyTypeEnum.tuiJian =>
        ShiPinTabStationsTuiJianWidget(controllerTag: tag),
      ClassifyTypeEnum.latest =>
        ShiPinTabVideosLatestWidget(controllerTag: tag),
      ClassifyTypeEnum.videoVertical =>
        ShiPinTabVideosVerticalWidget(controllerTag: tag),
      ClassifyTypeEnum.vidoeBig => ShiPinTabVideosBigWidget(controllerTag: tag),
      ClassifyTypeEnum.station =>
        ShiPinTabStationsGeneralWidget(controllerTag: tag),
      ClassifyTypeEnum.actress => ShiPinTabActressWidget(controllerTag: tag),
      ClassifyTypeEnum.videosWithTags =>
        ShiPinTabVideosWithTagsWidget(controllerTag: tag),
      ClassifyTypeEnum.videosWithBloggerCollection =>
        ShiPinTabVideosWithBloggerCollectionWidget(controllerTag: tag),
      _ => ShiPinTabEmptyWidget(controllerTag: tag),
    };
  }

  static String _tagBuilder(int classifyId) => '$classifyId';

  static void bind(ClassifyModel classify) {
    final tag = _tagBuilder(classify.classifyId);
    switch (classify.type) {
      case ClassifyTypeEnum.tuiJian:
        Get.lazyPut(
          () => ShiPinTabStationsTuiJianController(classify),
          tag: tag,
        );
        break;
      case ClassifyTypeEnum.latest:
        Get.lazyPut(
          () => ShiPinTabVideosLatestController(classify),
          tag: tag,
        );
        break;
      case ClassifyTypeEnum.videoVertical:
        Get.lazyPut(
          () => ShiPinTabVideosVerticalController(classify),
          tag: tag,
        );
        break;
      case ClassifyTypeEnum.vidoeBig:
        Get.lazyPut(
          () => ShiPinTabVideosBigController(classify),
          tag: tag,
        );
        break;
      case ClassifyTypeEnum.station:
        Get.lazyPut(
          () => ShiPinTabStationsGeneralController(classify),
          tag: tag,
        );
        break;
      case ClassifyTypeEnum.actress:
        Get.lazyPut(
          () => ShiPinTabActressController(classify),
          tag: tag,
        );
        break;
      case ClassifyTypeEnum.videosWithTags:
        Get.lazyPut(
          () => ShiPinTabVideosWithTagsController(classify),
          tag: tag,
        );
      case ClassifyTypeEnum.videosWithBloggerCollection:
        Get.lazyPut(
          () => ShiPinTabVideosWithBloggerCollectionController(classify),
          tag: tag,
        );
      default:
      // assert(false, 'unknown classifyType ${classify.type}');
    }
  }
}
