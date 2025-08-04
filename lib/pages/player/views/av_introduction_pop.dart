/*
 * @Author: wangdazhuang
 * @Date: 2024-11-26 10:04:57
 * @LastEditTime: 2024-11-26 10:52:31
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_introduction_pop.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/pages/player/views/av_ads_box.dart';
import 'package:yuseman_app/pages/player/views/av_common_introduction.dart';
import 'package:yuseman_app/pages/player/views/av_video_title.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/utils/extension.dart';

class AvIntroductionPop extends StatelessWidget {
  final VideoPlayController vc;
  const AvIntroductionPop({super.key, required this.vc});

  _buildClose() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Icon(
          Icons.cancel_outlined,
          color: COLOR.white,
          size: 25.w,
        ).onTap(Get.back)
      ],
    );
  }

  _buildIntroTxt() {
    return Text(
      vc.currentVideo.videoIntroduction ?? '',
      style: kTextStyle(COLOR.white, fontsize: 12.w),
      textAlign: TextAlign.left,
    );
  }

  _buildActress() {
    final items = vc.currentVideo.performers!;
    if (items.isEmpty) return const SizedBox.shrink();
    final gap = 20.w;
    final itemW = (Get.width - 30.w - gap * 4) / 5.0;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('参演CV',
            style: kTextStyle(COLOR.white,
                fontsize: 15.w, weight: FontWeight.bold)),
        SizedBox(height: 6.w),
        Wrap(
          alignment: WrapAlignment.start,
          runSpacing: 12.w,
          spacing: gap,
          runAlignment: WrapAlignment.start,
          children: items.map((e) {
            return SizedBox(
              width: itemW,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleImage(
                    url: e.logo ?? '',
                    size: itemW,
                  ),
                  SizedBox(height: 5.w),
                  SizedBox(
                    width: itemW,
                    child: Text(
                      e.performerName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: kTextStyle(COLOR.white, fontsize: 14.w),
                    ),
                  ),
                  SizedBox(height: 4.w),
                  SizedBox(
                    width: itemW,
                    child: Text(
                      e.briefIntroduction ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          kTextStyle(COLOR.hexColor("#9f9f9f"), fontsize: 12.w),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: Get.height,
      color: COLOR.hexColor("#1a1d29"),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///关闭按钮
          _buildClose(),
          SizedBox(height: 5.w),

          ///标题
          AvVideoTitle(vc: vc),
          SizedBox(height: 10.w),

          ///简介
          AvCommonIntroduction(vc: vc, hideArrow: true),
          SizedBox(height: 12.w),

          /// 简介文字
          _buildIntroTxt(),
          SizedBox(height: 15.w),

          ///演员与参演
          _buildActress(),
          SizedBox(height: 15.w),

          ///广告
          AvAdsBox(vc: vc),
        ],
      ).marginHorizontal(15.w).paddingTop(12.w),
    );
  }
}
