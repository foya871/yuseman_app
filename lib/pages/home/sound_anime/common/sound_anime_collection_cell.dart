/*
 * @Author: wangdazhuang
 * @Date: 2025-03-13 15:12:21
 * @LastEditTime: 2025-03-14 11:41:03
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/home/sound_anime/common/sound_anime_collection_cell.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/easy_toast.dart';

import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/theme/color.dart';
import 'sound_anime_slash_cover.dart';

class SoundAnimeCollectionCell extends StatelessWidget {
  final BloggerVideoCollectionModel model;
  final bool backSlash;

  const SoundAnimeCollectionCell(this.model,
      {super.key, required this.backSlash});

  Widget _buildRecommend() => model.isRecommend
      ? Image.asset(AppImagePath.home_sound_recommend,
          width: 41.w, height: 18.w)
      : const SizedBox.shrink();

  Widget _buildTitle() => Text(
        model.collectionName,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 20.w,
          fontWeight: FontWeight.w500,
          color: COLOR.white,
        ),
      );

  Widget _buildIntro() => Text(
        model.introduction,
        overflow: TextOverflow.ellipsis,
        maxLines: 8,
        style: TextStyle(
          fontSize: 13.w,
          fontWeight: FontWeight.w500,
          color: COLOR.white,
        ),
      );

  String get infoText =>
      '${model.isEnd ? '已完结' : '连载中'}  ·  ${model.videoNum}话';

  // 连载中 * xx话
  Widget _buildInfo() => Text(
        infoText,
        style: TextStyle(color: COLOR.color_ff813e, fontSize: 13.w),
      );

  Widget _buildCover() => SoundAnimeSlashCover(
        model.coverImg,
        backSlash: backSlash,
      );

  Widget _buildLeft() => SizedBox(
        width: 140.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRecommend(),
            _buildTitle(),
            10.verticalSpaceFromWidth,
            _buildIntro().marginRight(20.w),
            10.verticalSpaceFromWidth,
            _buildInfo(),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLeft(),
          _buildCover(),
        ],
      ).baseMarginHorizontal.onOpaqueTap(() {
        final videoId = model.firstVideoId;
        if (videoId == 0) {
          EasyToast.show('videoId空！');
          return;
        }
        Get.toPlayVideo(videoId: videoId);
      });
}
