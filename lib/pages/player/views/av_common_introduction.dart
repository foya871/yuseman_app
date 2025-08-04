/*
 * @Author: wangdazhuang
 * @Date: 2024-11-25 21:45:04
 * @LastEditTime: 2024-11-26 10:36:04
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_common_introduction.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/pages/player/views/av_introduction_pop.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class AvCommonIntroduction extends StatelessWidget {
  final VideoPlayController vc;
  final bool? hideArrow;
  const AvCommonIntroduction({super.key, required this.vc, this.hideArrow});

  _showIntroductionPop() {
    Get.bottomSheet(AvIntroductionPop(vc: vc));
    // final h = Get.height;
    // showModalBottomSheet(
    //   context: Get.context!,
    //   constraints: BoxConstraints(minHeight: h, maxHeight: h),
    //   builder: (context) {
    //     return AvIntroductionPop(vc: vc);
    //   },
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppImagePath.player_sound_watch_num,
          width: 12.w,
          height: 12.w,
        ),
        SizedBox(width: 5.w),
        Text(Utils.numFmt(vc.currentVideo.fakeWatchNum ?? 0),
            style: kTextStyle(COLOR.hexColor("#9f9f9f"), fontsize: 14.w)),
        SizedBox(width: 25.w),
        hideArrow == true
            ? const SizedBox.shrink()
            : Text('简介',
                style: kTextStyle(COLOR.hexColor("#9f9f9f"), fontsize: 14.w)),
        SizedBox(width: 3.w),
        hideArrow == true
            ? const SizedBox.shrink()
            : Icon(Icons.arrow_forward_ios_outlined,
                color: COLOR.hexColor("#9f9f9f"), size: 12.w)
      ],
    ).marginTop(10.w).onOpaqueTap(_showIntroductionPop);
  }
}
