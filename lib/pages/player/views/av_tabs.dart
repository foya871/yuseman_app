/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 09:46:01
 * @LastEditTime: 2024-11-27 09:20:24
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_tabs.dart
 */
import 'package:yuseman_app/pages/player/views/av_comment_list.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'av_change_line_pop.dart';
import 'av_common_info.dart';

class AvTabs extends StatelessWidget {
  final VideoPlayController vc;
  const AvTabs({super.key, required this.vc});

  _buildTabBoxs(List<String> titles) {
    final bgColor = vc.isSoundVideo ? COLOR.hexColor("#1a1d29") : COLOR.white;
    return Expanded(
      child: TabBarView(
        controller: vc.tabController,
        children: titles.map((e) {
          final index = titles.indexOf(e);
          if (index == 0) {
            return Container(color: bgColor, child: AvCommonInfo(vc: vc));
          }
          return AvCommentList(
              type: CommentTypeEnumValue.player,
              videoId: vc.currentVideo.videoId ?? 0);
        }).toList(),
      ),
    );
  }

  _buildChangeLine(VideoPlayController _, {bool isSoundVideo = false}) {
    if (isSoundVideo) return const SizedBox.shrink();
    return EasyButton.child(
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(vc.currentVideo.cdnRes?.line ?? "切换线路",
              style: kTextStyle(COLOR.hexColor("#a0a0a0"), fontsize: 14.w)),
          SizedBox(width: 4.w),
          Image.asset(AppImagePath.player_choose_line, width: 7.w, height: 6.w)
        ],
      ).onOpaqueTap(
        () => Get.bottomSheet(
          AvChangeLinePop(
            items: _.lines,
            current: _.currentVideo.cdnRes,
            tap: (line) {
              _.changeLine(line);
            },
          ),
        ),
      ),
    ).marginRight(12.w);
  }

  _buildTabHeaders(List<String> titles) {
    final tabsss = titles.map((e) => Tab(text: e)).toList();
    final isSoundVideo = vc.isSoundVideo;
    final txtColor = isSoundVideo ? COLOR.white : COLOR.black;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TabBar(
            controller: vc.tabController,
            tabs: tabsss,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorSize: TabBarIndicatorSize.label,
            indicator: EasyFixedIndicator(
                borderRadius: Styles.borderRadius.m,
                color: txtColor,
                width: 10.w,
                height: 3.w),
            labelStyle: TextStyle(
                color: txtColor, fontSize: 14.w, fontWeight: FontWeight.w700),
            unselectedLabelStyle: TextStyle(color: txtColor, fontSize: 14.w),
            indicatorPadding: EdgeInsets.only(bottom: 8.w),
            dividerColor: COLOR.transparent),
        const Expanded(child: SizedBox()),
        _buildChangeLine(vc, isSoundVideo: isSoundVideo),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final commentNum = vc.currentVideo.commentNum ?? 0;
    final numTxt = commentNum == 0 ? '' : ' $commentNum';
    final permissioH =
        vc.currentVideo.canWatch == true ? 0 : VideoPlayController.permissionH;
    final remainH = Get.height - VideoPlayController.videoH - permissioH;
    final titles = ["视频详情", "评论$numTxt"];
    final _ = Get.find<VideoPlayController>();
    final isSoundVideo = _.isSoundVideo;
    final bgColor = !isSoundVideo ? COLOR.white : COLOR.hexColor("#1a1d29");

    return Container(
      color: bgColor,
      width: double.infinity,
      height: remainH,
      child: Column(
        children: [
          _buildTabHeaders(titles),
          _buildTabBoxs(titles),
        ],
      ),
    );
  }
}
