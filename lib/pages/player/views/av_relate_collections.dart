/*
 * @Author: wangdazhuang
 * @Date: 2024-11-16 15:36:31
 * @LastEditTime: 2025-03-12 15:44:57
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_relate_collections.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import '../../../theme/color.dart';

class AvRelateCollections extends StatelessWidget {
  final VideoPlayController vc;

  const AvRelateCollections({super.key, required this.vc});

  _jump2Collection() {
    final video = vc.currentVideo;
    final id = video.collectionId ?? 0;
    Get.toBloggerCollectionDetail(id);
  }

  _buildHeader() {
    final titleStyle = kTextStyle(COLOR.hexColor("#1b1b1b"),
        fontsize: 15.w, weight: FontWeight.w600);
    final video = vc.currentVideo;
    final name = video.collectionName ?? '';
    final count = video.collectionVideos?.length ?? 0;
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(AppImagePath.player_collection_icon,
            width: 14.w, height: 14.w),
        SizedBox(width: 5.w),
        Expanded(child: Text("合集：$name", style: titleStyle)),
        Text(
          "$count个视频",
          style: kTextStyle(COLOR.hexColor("#a0a0a0"), fontsize: 11.w),
        ),
        SizedBox(width: 3.w),
        Icon(Icons.arrow_forward_ios, size: 10.w),
      ],
    ).onOpaqueTap(_jump2Collection);
  }

  _buildBox() {
    List<VideoBaseModel> videos = vc.currentVideo.collectionVideos ?? [];
    if (videos.length > 2) {
      videos = videos.sublist(0, 2);
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: videos
          .map(
            (e) => VideoBaseCell.sSmall(
              e,
              onTap: (id) => vc.fetchVideoDetailById(id),
            ),
          )
          .toList(),
    );
  }

  _buldBtn() {
    final isLike = vc.currentVideo.favoriteCollection;
    return Container(
      width: double.infinity,
      height: 30.w,
      decoration: BoxDecoration(
        color: COLOR.transparent,
        borderRadius: BorderRadius.circular(5.w),
        border: Border.all(color: COLOR.hexColor("#36a5e9"), width: 0.5.w),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
              isLike
                  ? AppImagePath.player_collect_lite_y
                  : AppImagePath.player_collect_lite,
              width: 13.w,
              height: 13.w),
          SizedBox(width: 5.w),
          Text(
            "${isLike ? '已' : ''}收藏合集",
            style: kTextStyle(COLOR.hexColor("#36a5e9"), fontsize: 12.w),
          )
        ],
      ),
    ).onOpaqueTap(() {
      vc.likeCollection();
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = vc.currentVideo.collectionVideos;
    if (items == null || items.isEmpty) {
      return const SizedBox.shrink();
    }

    final dec = BoxDecoration(
        color: COLOR.hexColor("#f5f5f5"),
        borderRadius: BorderRadius.circular(5.w));

    return Container(
      width: double.infinity,
      decoration: dec,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _buildHeader(),
          SizedBox(height: 5.w),
          _buildBox(),
          SizedBox(height: 5.w),
          _buldBtn(),
        ],
      ).paddingSymmetric(horizontal: 10.w, vertical: 15.w),
    ).marginOnly(top: 15.w);
  }
}
