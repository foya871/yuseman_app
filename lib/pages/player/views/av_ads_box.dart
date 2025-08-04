/*
 * @Author: wangdazhuang
 * @Date: 2024-11-12 09:12:16
 * @LastEditTime: 2025-01-03 17:31:36
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_ads_box.dart
 */
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/components/ad_banner/insert_ad.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AvAdsBox extends StatelessWidget {
  final VideoPlayController vc;

  const AvAdsBox({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    if (vc.ads.isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      height: 90.w,
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
      child: InsertAd(adress: AdPlaceNameEnum.DETAILS_PAGE, height: 90.w),
    ).marginTop(15.w);
  }
}
