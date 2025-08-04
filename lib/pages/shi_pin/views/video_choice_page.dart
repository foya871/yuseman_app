import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/components/short_widget/choice/video_choice_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';
import '../controllers/video_choice_page_controller.dart';

// 专题列表页

class VideoChoicePage extends GetView<VideoChoicePageController> {
  const VideoChoicePage({super.key});

  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        Obx(() {
          return NoDataSliverList.separated(
            itemCount: controller.data.length,
            itemBuilder: (ctx, i) => VideoChoiceCell(controller.data[i]),
            separatorBuilder: (ctx, i) => SizedBox(height: 15.w),
            noData: controller.dataInited,
          );
        })
      ],
    ).baseMarginHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarView(
        titleText: '专题',
        backgroundColor: COLOR.white,
        leadingIconColor: COLOR.black,
      ),
      backgroundColor: COLOR.white,
      body: BaseRefreshSimpleWidget(controller, child: _buildBody()),
    );
  }
}
