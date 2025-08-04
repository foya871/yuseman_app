/*
 * @Author: wangdazhuang
 * @Date: 2024-11-16 14:46:25
 * @LastEditTime: 2024-11-25 21:43:52
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_video_title.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/utils/enum.dart';

class AvVideoTitle extends StatelessWidget {
  final VideoPlayController vc;

  const AvVideoTitle({super.key, required this.vc});

  _buildVideoType() {
    final type = vc.currentVideo.videoType ?? 0;
    if (type == VideoTypeValueEnum.Commmon) {
      return const SizedBox.shrink();
    }
    if (type == VideoTypeValueEnum.VIP) {
      return Image.asset(
        AppImagePath.player_vip_icon,
        width: 30.w,
        height: 20.w,
      ).marginOnly(right: 5.w);
    }
    final icon = Image.asset(
      AppImagePath.player_gold_icon,
      width: 13.w,
      height: 13.w,
    );
    final p = vc.currentVideo.price ?? 0;
    final price = Text('$p',
        style: kTextStyle(COLOR.hexColor("#fbe945"),
            fontsize: 12.w, weight: FontWeight.w600));
    return Container(
      decoration: BoxDecoration(
          color: COLOR.hexColor("#1a1d29").withOpacity(0.8),
          borderRadius: BorderRadius.circular(5.w)),
      height: 20.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          icon,
          SizedBox(width: 5.w),
          price,
        ],
      ).paddingHorizontal(5.w),
    );
  }

  _buildTxt() {
    final t = vc.currentVideo.title ?? '';
    final isSound = vc.isSoundVideo;
    final txtColor = isSound ? COLOR.white : COLOR.black;
    return Expanded(
      child: Text(
        t,
        style: kTextStyle(txtColor, fontsize: 15.w, weight: FontWeight.bold),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildVideoType(),
          SizedBox(width: 5.w),
          _buildTxt(),
        ],
      ),
    );
  }
}
