import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/model/tag/tags_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'shi_pin_tab_videos_sort_and_layout_base_widget.dart';
import 'shi_pin_tab_videos_with_tags_controller.dart';

class ShiPinTabVideosWithTagsWidget
    extends ShiPinTabVideosSortAndLayoutBaseWidget {
  const ShiPinTabVideosWithTagsWidget(
      {super.key, required super.controllerTag});
  @override
  ShiPinTabVideosWithTagsController get controller =>
      Get.find<ShiPinTabVideosWithTagsController>(tag: controllerTag);

  Widget _buildOne(TagsModel tag) => Container(
        width: 82.w,
        height: 35.w,
        decoration: BoxDecoration(
            color: COLOR.color_f5f5f5,
            borderRadius: Styles.borderRadius.all(5.w)),
        alignment: Alignment.center,
        child: Text(
          tag.tagsTitle ?? '',
          overflow: TextOverflow.ellipsis,
        ),
      ).onOpaqueTap(
        () => Get.toVideoTagDetail(
          tagsTitle: tag.tagsTitle ?? '',
          mark: ClassifyMarkEnum.shiPin,
          classifyId: controller.classify.classifyId,
        ),
      );

  Widget _buildTags() => Obx(
        () => Column(
          mainAxisSize: MainAxisSize.min,
          children: controller.tags
              .slices(4)
              .map(
                (r) => Row(
                  spacing: 5.5.w,
                  children: r.map((e) => _buildOne(e)).toList(),
                ),
              )
              .toList(),
        ),
      );
  @override
  Widget buildHeader() => _buildTags();
}
