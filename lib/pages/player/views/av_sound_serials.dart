/*
 * @Author: wangdazhuang
 * @Date: 2024-11-16 15:36:31
 * @LastEditTime: 2024-11-26 10:51:58
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_sound_serials.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../theme/color.dart';
import 'av_choose_serial_pop.dart';

class AvSoundSerials extends StatelessWidget {
  final VideoPlayController vc;

  const AvSoundSerials({super.key, required this.vc});
  //选集
  chooseSerialAction() {
    Get.bottomSheet(AvChooseSerialPop(vc: vc));
  }

  _buildHeader() {
    final titleStyle =
        kTextStyle(COLOR.white, fontsize: 15.w, weight: FontWeight.w600);
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("选集", style: titleStyle),
        const Spacer(),
        Text("全部",
            style: kTextStyle(COLOR.hexColor("#9f9f9f"), fontsize: 11.w)),
        SizedBox(width: 3.w),
        Icon(
          Icons.arrow_forward_ios,
          size: 12.w,
          color: COLOR.hexColor("#9f9f9f"),
        ),
      ],
    ).onOpaqueTap(chooseSerialAction);
  }

  _buildNumAndName(
      {required int index, required VideoBaseModel model, required bool isme}) {
    final num = '第${index + 1}集';
    final name = model.title ?? '';
    final color = isme ? COLOR.hexColor("#ffe585") : COLOR.hexColor("#7b808e");
    final style = kTextStyle(color, fontsize: 12.w);
    return Positioned(
      top: 10.w,
      left: 10.w,
      right: 26.w,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(num, style: style),
          SizedBox(height: 3.w),
          Text(
            name,
            style: style,
            maxLines: 1,
            textAlign: TextAlign.left,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  _buildRightTopIcon() {
    return Positioned(
      right: 0,
      top: 0,
      child: Image.asset(
        AppImagePath.player_xuji,
        width: 18,
        height: 19,
        fit: BoxFit.fill,
      ),
    );
  }

  _buildBox() {
    List<VideoBaseModel> videos = vc.currentVideo.serialVideos ?? [];
    if (videos.length > 3) videos = videos.sublist(0, 3);
    final gap = 8.w;
    final itemW = (Get.width - 30.w - 20.w) / 3.0;
    return Wrap(
      spacing: gap,
      children: videos.map((e) {
        final index = videos.indexOf(e);
        final isme = e.videoId == vc.currentVideo.videoId;
        final dec = BoxDecoration(
          color: isme ? COLOR.hexColor("#48453b") : COLOR.transparent,
          borderRadius: BorderRadius.circular(5.w),
          border: Border.all(
            color: isme ? COLOR.hexColor("#ffe585") : COLOR.hexColor("#48453b"),
            width: 1.w,
          ),
        );
        return Container(
          decoration: dec,
          width: itemW,
          height: 60.w,
          child: Stack(
            children: [
              _buildRightTopIcon(),
              _buildingIcon(isme: isme),
              _buildNumAndName(index: index, model: e, isme: isme),
            ],
          ),
        ).onOpaqueTap(() => vc.fetchVideoDetailById(e.videoId ?? 0));
      }).toList(),
    );
  }

  _buildingIcon({required bool isme}) {
    if (!isme) return const SizedBox.shrink();
    return Positioned(
      right: 10.w,
      bottom: 12.w,
      child: Image.asset(
        AppImagePath.player_serials_ing,
        width: 12.w,
        height: 12.w,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = vc.currentVideo.serialVideos;
    if (items == null || items.isEmpty) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildHeader(),
        SizedBox(height: 8.w),
        _buildBox(),
      ],
    ).marginTop(15.w);
  }
}
