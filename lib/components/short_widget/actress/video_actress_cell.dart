import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../model/actress/actress_models.dart';
import '../../../../routes/routes.dart';
import '../../../../theme/color.dart';
import '../../../../generate/app_image_path.dart';
import '../../../assets/styles.dart';
import '../../../utils/extension.dart';
import '../../image_view.dart';
import '../video_duration_cell.dart';
import '../video_type_banner.dart';

class VideoActressCell extends StatelessWidget {
  final VideoActressModel model;
  final double width;
  final double imageHeight;

  VideoActressCell.small(this.model, {super.key})
      : width = 160.w,
        imageHeight = 90.5.w;

  VideoActressCell.big(this.model, {super.key})
      : width = double.infinity,
        imageHeight = 195.w;

  Widget _buildCover() {
    return ImageView(
      model.cover,
      width: width,
      height: imageHeight,
      borderRadius: Styles.borderRadius.all(5.w),
    );
  }

  Widget _buildVideoType() =>
      VideoTypeBanner(videoType: model.videoType, price: model.price);

  Widget _buildDuration() => VideoDurationCell(playTime: model.playTime);

  Widget _buildBottomRow() {
    return Container(
      decoration: BoxDecoration(
        image: Styles.gradient.gradientImage,
        borderRadius: Styles.borderRadius.bottom(5.w),
      ),
      height: 20.w,
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Image.asset(
                AppImagePath.icon_play_count,
                width: 13.w,
                height: 12.5,
              ),
              SizedBox(width: 3.w),
              Text(
                '${model.fakeWatchNum}',
                style: TextStyle(color: COLOR.white, fontSize: 12.w),
              )
            ],
          ),
          _buildDuration(),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return SizedBox(
      width: width,
      child: Text(
        model.title,
        maxLines: 1,
        style: TextStyle(
          fontSize: 13.w,
          overflow: TextOverflow.ellipsis,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    stack.add(Positioned(right: 0, top: 0, child: _buildVideoType()));
    stack.add(Positioned.fill(
        child: Align(
      alignment: Alignment.bottomCenter,
      child: _buildBottomRow(),
    )));

    return Container(
      width: width,
      decoration: BoxDecoration(borderRadius: Styles.borderRadius.all(5.w)),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(children: stack),
          SizedBox(height: 8.w),
          _buildTitle(),
          SizedBox(height: 6.w),
        ],
      ),
    ).onTap(() {
      Get.toPlayVideo(videoId: model.videoId);
    });
  }
}
