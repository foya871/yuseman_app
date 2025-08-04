/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 15:17:57
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-27 11:44:00
 * @FilePath: /yuseman_app/lib/common/components/short_widget/cartoon_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/short_widget/video_duration_cell.dart';
import 'package:yuseman_app/components/short_widget/video_type_banner.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class CartoonCell extends StatelessWidget {
  final VideoBaseModel video;
  final double width;
  final double height;
  final VoidCallback? tap;
  const CartoonCell(
      {super.key,
      required this.video,
      this.width = 108,
      this.height = 151,
      this.tap});
  Widget _buildVideoType() => VideoTypeBanner(
        videoType: video.videoType!,
        price: video.price,
      );
  Widget _buildDuration() => VideoDurationCell(playTime: video.playTime);
  Widget _buildBottomRow() {
    return Container(
      width: width.w,
      decoration: BoxDecoration(
        image: Styles.gradient.gradientImage,
      ),
      height: 20.w,
      padding: EdgeInsets.symmetric(horizontal: 3.w),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Image.asset(
                AppImagePath.icon_audio,
                width: 13.w,
                height: 12.5,
              ),
              SizedBox(width: 3.w),
              Text(
                Utils.numFmt(video.fakeWatchNum ?? 0),
                style: TextStyle(color: COLOR.white, fontSize: 12.w),
              )
            ],
          ),
          _buildDuration(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final v = video.vCover;
    final cover = v.isEmpty ? video.hCover : v;
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: width.w,
              height: height.w,
              clipBehavior: Clip.hardEdge,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
              child: ImageView(cover),
            ),
            Positioned(right: 0, top: 0, child: _buildVideoType()),
            Positioned(bottom: 0, left: 0, child: _buildBottomRow())
          ],
        ),
        SizedBox(
          width: width.w,
          child: Text(
            '${video.title}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.white, fontSize: 13.w),
          ).paddingTop(5.w),
        )
      ],
    ).onOpaqueTap(() {
      if (tap != null) {
        tap!();
        return;
      }
      Get.toPlayVideo(videoId: video.videoId!);
    });
  }
}
