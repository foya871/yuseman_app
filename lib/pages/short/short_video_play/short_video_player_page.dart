import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/player/views/av_player_loading.dart';
import 'package:yuseman_app/components/app_bar/extend_transparent_app_bar.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
// import 'package:yuseman_app/assets/styles.dart';
// import 'package:yuseman_app/utils/consts.dart';
import 'package:yuseman_app/theme/color.dart';
// import '../../player/views/av_change_line_pop.dart';
import 'short_v_p_cell.dart';
import 'short_video_player_controller.dart';

class ShortVideoPlayerPage extends StatelessWidget {
  final ShortVideoPlayType type;
  const ShortVideoPlayerPage({super.key, required this.type});

  _buildCenterPlayBtn(ShortVideoPlayerController controller) {
    final itemW = 70.w;
    return Positioned(
      left: Get.width / 2 - 35.w,
      top: Get.height / 2 - 35.w,
      width: itemW,
      height: itemW,
      child: Visibility(
        visible: controller.videoPaused,
        child: Image.asset(
          AppImagePath.short_play_btn,
          fit: BoxFit.cover,
          width: itemW,
          height: itemW,
        ).onTap(controller.playToggele),
      ),
    );
  }

  // _buildHeader(ShortVideoPlayerController controller) {
  //   final line = controller.currentVideo?.cdnRes?.line ?? '';
  //   final decoration = BoxDecoration(
  //       color: COLOR.white.withOpacity(0.5),
  //       borderRadius: BorderRadius.circular(15.w));

  //   return Positioned(
  //     left: 10.w,
  //     right: 10.w,
  //     child: SafeArea(
  //       bottom: false,
  //       right: false,
  //       left: false,
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         crossAxisAlignment: CrossAxisAlignment.center,
  //         children: [
  //           IconButton(
  //             onPressed: () => Get.back(),
  //             icon: Icon(
  //               Consts.defaultBackButtonIcon,
  //               color: Colors.white,
  //               size: 23.w,
  //             ),
  //           ),
  //           if (controller.currentVideo?.cdnRes != null)
  //             Container(
  //               width: 90.w,
  //               height: 30.w,
  //               decoration: decoration,
  //               child: Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 crossAxisAlignment: CrossAxisAlignment.center,
  //                 children: [
  //                   Text(line,
  //                       style: kTextStyle(COLOR.white,
  //                           fontsize: 14.w, weight: FontWeight.w600)),
  //                   SizedBox(width: 3.w),
  //                   Image.asset(AppImagePath.short_line_arrow_down,
  //                       width: 7.w, height: 5.5.w)
  //                 ],
  //               ),
  //             ).onOpaqueTap(() => _chooseLineAction(controller))
  //         ],
  //       ),
  //     ),
  //   );
  // }

  ///线路切换
  // _chooseLineAction(ShortVideoPlayerController _) {
  //   Get.bottomSheet(
  //     AvChangeLinePop(
  //       items: _.lines,
  //       current: _.currentVideo!.cdnRes,
  //       tap: (line) {
  //         _.changeLine(line);
  //       },
  //     ),
  //   );
  // }

  _buildMainArea(ShortVideoPlayerController controller) {
    return Positioned.fill(
      child: CustomScrollView(
        controller: controller.pageController,
        physics: const PageScrollPhysics(),
        slivers: [
          SliverGrid.builder(
            itemCount: controller.videoIdList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 0,
              crossAxisSpacing: 0,
              childAspectRatio: Get.width / Get.height,
            ),
            itemBuilder: (context, index) {
              return ShortVPCell(
                index: index,
                tag: type,
              );
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCommon = type == ShortVideoPlayTypeValue.common;
    return Scaffold(
      backgroundColor: COLOR.black,
      extendBodyBehindAppBar: isCommon ? true : false,
      appBar: isCommon
          ? ExtendTransparentAppBar(
              backColor: COLOR.white,
              // actions: [ShortVPSelectLineCell(type)],
            )
          : null,
      body: GetBuilder<ShortVideoPlayerController>(
        tag: type,
        id: type,
        autoRemove: false,
        builder: (_) {
          if (_.currentVideo == null) return const AvPlayerLoading();
          return NotificationListener(
            onNotification: (ScrollNotification notification) {
              if (notification.depth == 0 &&
                  notification is ScrollEndNotification) {
                final PageMetrics metrics = notification.metrics as PageMetrics;
                final int currentPage = metrics.page?.round() ?? 0;
                if (currentPage != _.currentIndex) {
                  _.changeIndex(currentPage);
                }
              }
              return false;
            },
            child: SizedBox.expand(
              child: Stack(
                children: [
                  _buildMainArea(_),
                  _buildCenterPlayBtn(_),
                  // if (type == ShortVideoPlayTypeValue.common) _buildHeader(_),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
