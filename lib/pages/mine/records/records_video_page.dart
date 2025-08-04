import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/mine/records/records_video_page_controller.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/aspect_video_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:yuseman_app/utils/extension.dart';

class RecordsVideoPage extends GetView<RecordsVideoPageController> {
  final int searchType;
  const RecordsVideoPage({super.key, required this.searchType});

  _buildVideoList(RecordsVideoPageController _) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      clipBehavior: Clip.hardEdge,
      margin: EdgeInsets.only(top: 15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.w),
          topRight: Radius.circular(15.w),
        ),
      ),
      child: NoDataMasonryGridView.builder(
        mainAxisSpacing: 15.w,
        crossAxisSpacing: 10.w,
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        paddingTop: 88,
        itemBuilder: (context, index) {
          final item = _.items[index];
          return AspectVideoView(
            aspectRatio: item.height == 0 || item.width == 0
                ? 168 / 95
                : item.width! / item.height!,
            item: item,
          ).onOpaqueTap(
            () {
              Get.toPlayVideo(videoId: item.videoId!);
            },
          );
        },
        itemCount: _.items.length,
      ).marginHorizontal(15.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<RecordsVideoPageController>(tag: "$searchType");
    return BaseRefreshWidget(
      _,
      enableLoad: true,
      // refreshOnStart: true,
      child: GetBuilder<RecordsVideoPageController>(
        init: _,
        tag: "$searchType",
        builder: (controller) {
          return _buildVideoList(controller);
        },
      ),
    );
  }
}
