import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/utils/extension.dart';

import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/theme/color.dart';
import 'shi_pin_tab_videos_sort_and_layout_base_widget.dart';
import 'shi_pin_tab_videos_with_blogger_collection_controller.dart';

class ShiPinTabVideosWithBloggerCollectionWidget
    extends ShiPinTabVideosSortAndLayoutBaseWidget {
  const ShiPinTabVideosWithBloggerCollectionWidget(
      {super.key, required super.controllerTag});
  @override
  ShiPinTabVideosWithBloggerCollectionController get controller =>
      Get.find<ShiPinTabVideosWithBloggerCollectionController>(
          tag: controllerTag);

  Widget _buildOne(BloggerVideoCollectionModel model) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5.w,
        children: [
          ImageView(
            model.coverImg,
            width: 61.w,
            height: 72.w,
            fit: BoxFit.cover,
          ),
          Container(
            width: 61.w,
            alignment: Alignment.center,
            child: Text(
              model.collectionName,
              style: TextStyle(color: COLOR.black, fontSize: 13.w),
              overflow: TextOverflow.ellipsis,
            ),
          )
        ],
      ).onOpaqueTap(() => Get.toBloggerCollectionDetail2(
            controller.classify.classifyId,
            model,
          ));

  Widget _buildBloggerCollections() => Obx(
        () => Column(
          children: controller.bloggerCollections
              .slices(5)
              .map(
                (r) => Row(
                  spacing: 10.w,
                  children: r.map((e) => _buildOne(e)).toList(),
                ),
              )
              .toList(),
        ),
      );
  @override
  Widget buildHeader() => _buildBloggerCollections();
}
