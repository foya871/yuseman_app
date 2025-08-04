/*
 * @Author: wangdazhuang
 * @Date: 2024-11-12 09:12:16
 * @LastEditTime: 2024-12-06 09:47:13
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_tags_box.dart
 */
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../theme/color.dart';

class AvTagsBox extends StatelessWidget {
  final VideoPlayController vc;
  const AvTagsBox({super.key, required this.vc});

  ///跳转标签详情
  _jump2TagVideos(String tag) {
    Get.toVideoTagDetail(
      tagsTitle: tag,
      videoMark: 1,
      mark: vc.currentVideo.mark ?? 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tags = vc.currentVideo.tagTitles ?? [];
    if (tags.isEmpty) return const SizedBox.shrink();
    final style = kTextStyle(COLOR.black, fontsize: 12.w);
    final dec = BoxDecoration(
        color: COLOR.hexColor("#f5f5f5"),
        borderRadius: BorderRadius.circular(5.w));
    final children = tags
        .map((e) => Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 27.w,
                  child: Container(
                      decoration: dec,
                      alignment: Alignment.center,
                      child: Text("#$e", style: style).marginHorizontal(10.w)),
                )
              ],
            ).onTap(() => _jump2TagVideos(e)))
        .toList();
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 7.w,
      runSpacing: 6.w,
      children: children,
    ).marginTop(8.w);
  }
}
