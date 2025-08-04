/*
 * @Author: wangdazhuang
 * @Date: 2024-11-15 09:24:12
 * @LastEditTime: 2024-11-26 09:10:17
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_common_info.dart
 */
import 'package:yuseman_app/pages/player/views/av_ads_box.dart';
import 'package:yuseman_app/pages/player/views/av_btns_box.dart';
import 'package:yuseman_app/pages/player/views/av_tags_box.dart';
import 'package:yuseman_app/pages/player/views/av_video_title.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'av_common_introduction.dart';
import 'av_guess_like_list.dart';
import 'av_relate_collections.dart';
import 'av_sound_serials.dart';

class AvCommonInfo extends StatelessWidget {
  final VideoPlayController vc;
  const AvCommonInfo({super.key, required this.vc});

  ///猜你喜欢

  _buildGuessLikeTitle() {
    final isSound = vc.isSoundVideo;
    final txt = isSound ? '推荐' : '看了又看';
    final color = isSound ? COLOR.white : COLOR.color_333333;
    return SliverToBoxAdapter(
      child: Text(
        txt,
        style: kTextStyle(color, fontsize: 15.w, weight: FontWeight.w600),
      ).marginHorizontal(16.w).marginVertical(10.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSound = vc.isSoundVideo;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.w),
              AvVideoTitle(vc: vc),
              isSound ? AvCommonIntroduction(vc: vc) : const SizedBox.shrink(),
              AvBtnsBox(vc: vc),
              isSound ? const SizedBox.shrink() : AvTagsBox(vc: vc),
              isSound ? AvSoundSerials(vc: vc) : const SizedBox.shrink(),
              AvAdsBox(vc: vc),
              isSound ? const SizedBox.shrink() : AvRelateCollections(vc: vc),
            ],
          ).paddingSymmetric(horizontal: 15.w),
        ),
        _buildGuessLikeTitle(),
        AvGuessLikeList(vc: vc),
      ],
    );
  }
}
