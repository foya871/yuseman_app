import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/components/short_widget/blogger_video_collection_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/anime_blogger_collection_page_controller.dart';

class AnimeBloggerCollectionPage
    extends GetView<AnimeBloggerCollectionPageController> {
  const AnimeBloggerCollectionPage({super.key});

  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        Obx(() {
          return NoDataSliverList.separated(
            itemCount: controller.data.length,
            itemBuilder: (ctx, i) => BloggerVideoCollectionCell(
              controller.data[i],
              onTapBuy: () => controller.onTapBuy(controller.data[i]),
            ),
            separatorBuilder: (ctx, i) => SizedBox(height: 10.w),
            noData: controller.dataInited,
          );
        })
      ],
    ).baseMarginHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: const AppBarView(
        titleText: '合集列表',
        leadingIconColor: COLOR.black,
        backgroundColor: COLOR.white,
      ),
      body: BaseRefreshSimpleWidget(
        controller,
        child: _buildBody(),
      ),
    );
  }
}
