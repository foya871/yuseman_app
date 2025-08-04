import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/video_tag_detail_page_controller.dart';

class VideoTagDetailPage extends GetView<VideoTagDetailPageController> {
  const VideoTagDetailPage({super.key});

  Widget _buildBody() {
    return Obx(
      () {
        return NoDataMasonryGridView.count(
          crossAxisCount: 2,
          itemBuilder: (ctx, i) => VideoBaseCell.smallAuto(
            controller.data[i],
            videoListGetter: () => controller.data,
          ),
          itemCount: controller.data.length,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 15.w,
          noData: controller.dataInited,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_1a1d29,
      appBar: AppBarView(
        titleText: '#${controller.tagsTitle}',
        titleTextColor: COLOR.white,
        backgroundColor: COLOR.color_1a1d29,
        leadingIconColor: COLOR.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.top(14.5.w),
        ),
        padding: EdgeInsets.only(top: 14.5.w),
        child: BaseRefreshSimpleWidget(
          controller,
          child: _buildBody(),
        ).baseMarginLtr,
      ),
    );
  }
}
