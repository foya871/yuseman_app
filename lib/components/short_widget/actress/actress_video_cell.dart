import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../model/actress/actress_models.dart';
import '../../../../routes/routes.dart';
import '../../../../theme/color.dart';
import '../../../../generate/app_image_path.dart';
import '../../../utils/extension.dart';
import '../../../utils/utils.dart';
import '../../circle_image.dart';
import 'video_actress_cell.dart';

class ActressVideoCell extends StatelessWidget {
  final ActressVideoModel model;
  final EdgeInsets? profileAndHeadPadding;

  const ActressVideoCell(this.model, {super.key, this.profileAndHeadPadding});

  Widget _buildProfileRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleImage.network(model.headImg, size: 40.w),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.actressName,
                  style: TextStyle(
                    color: COLOR.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15.w,
                  ),
                ),
                Text(
                  '片数 ${model.videoNum}    观看 ${Utils.numFmt(model.fakePlayNum)}',
                  style: TextStyle(fontSize: 12.w, color: COLOR.color_8e8e93),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Text(
              '更多',
              style: TextStyle(fontSize: 11.w, color: COLOR.color_9f9f9f),
            ),
            Image.asset(
              AppImagePath.icons_right_arrow,
              width: 10.w,
              height: 10.w,
            )
          ],
        )
      ],
    ).onTap(() => Get.toActressDetail(model.actressId, showV: model.showV));
  }

  Widget _buildVideos() {
    if (model.videos.isEmpty) return const SizedBox.shrink();
    final videos = [...model.videos];
    final first = videos.removeAt(0);
    return Column(
      children: [
        VideoActressCell.big(first).padding(profileAndHeadPadding),
        if (videos.isNotEmpty)
          SizedBox(
            height: 126.w,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: videos.length,
              itemBuilder: (ctx, i) => VideoActressCell.small(videos[i]),
              separatorBuilder: (ctx, i) => SizedBox(width: 10.w),
            ),
          )
      ].joinHeight(10.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildProfileRow().padding(profileAndHeadPadding),
        SizedBox(height: 5.5.w),
        _buildVideos(),
      ],
    );
  }
}
