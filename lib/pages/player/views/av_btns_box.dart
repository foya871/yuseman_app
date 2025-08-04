/*
 * @Author: wangdazhuang
 * @Date: 2024-11-15 09:24:12
 * @LastEditTime: 2024-11-26 09:36:54
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_btns_box.dart
 */
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/theme/color.dart';
import 'video_progress_download_button.dart';

class AvBtnsBox extends StatelessWidget {
  final VideoPlayController vc;
  const AvBtnsBox({super.key, required this.vc});

  _buildOneBtn({
    required String title,
    required String assname,
    VoidCallback? tap,
  }) {
    final style = kTextStyle(
        vc.isSoundVideo ? COLOR.hexColor("#9f9f9f") : COLOR.color_333333,
        fontsize: 13.w);
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(assname, width: 18.w, height: 18.w),
        SizedBox(width: 5.w),
        Text(title, style: style)
      ],
    ).onTap(tap);
  }

  @override
  Widget build(BuildContext context) {
    final watchN = Utils.numFmt(vc.currentVideo.fakeWatchNum ?? 0);
    final collectN = Utils.numFmt(vc.currentVideo.fakeFavorites ?? 0);
    final commentN = Utils.numFmt(vc.currentVideo.commentNum ?? 0);
    final isCollect = vc.currentVideo.favorite ?? false;
    final isSound = vc.isSoundVideo;

    List<Widget> arr = List<Widget>.of([]);
    if (!isSound) {
      ///观看量
      arr.add(_buildOneBtn(
          title: watchN, assname: AppImagePath.player_watch_num, tap: null));
    }
    // 收藏
    arr.add(_buildOneBtn(
        title: collectN,
        assname: isCollect
            ? isSound
                ? AppImagePath.player_sound_collect_y
                : AppImagePath.player_collect_y
            : isSound
                ? AppImagePath.player_sound_collect
                : AppImagePath.player_collect,
        tap: vc.collectAction));
    //评论
    arr.add(_buildOneBtn(
        title: commentN,
        assname: isSound
            ? AppImagePath.player_comment_sound
            : AppImagePath.player_comment,
        tap: null));

// 下载
    arr.add(VideoProgressDownloadButton(detail: vc.currentVideo, vc: vc));
// 追漫
    if (isSound) {
      arr.add(
          Image.asset(AppImagePath.player_zhuiman, width: 83.w, height: 28.w)
              .onOpaqueTap(() {}));
    }
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: arr,
    ).marginOnly(top: 10.w);
  }
}
