import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../theme/color.dart';
import '../utils/utils.dart';
import 'image_view.dart';

///动漫通用组件
class AspectVideoView extends StatelessWidget {
  final VideoBaseModel item;
  final double aspectRatio;
  const AspectVideoView({
    super.key,
    required this.item,
    required this.aspectRatio,
  });

  @override
  Widget build(BuildContext context) {
    Widget image = Stack(
      clipBehavior: Clip.hardEdge,
      children: <Widget>[
        ImageView(
          item.hCover,
          fit: BoxFit.fill,
          borderRadius: BorderRadius.circular(5.w),
        ),
        Positioned(
          bottom: 6.0,
          width: 168.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  ImageView(
                    AppImagePath.mine_bofang,
                    width: 13.w,
                    height: 13.w,
                  ).marginOnly(right: 4),
                  Text(
                    Utils.numFmtCh(item.fakeWatchNum ?? 0),
                    style: kTextStyle(Colors.white, fontsize: 12.w),
                  ).marginLeft(5.w),
                ],
              ),
              Text(
                Utils.secondsToTime(item.playTime ?? 0),
                style: kTextStyle(Colors.white, fontsize: 12.w),
              ).marginRight(5.w),
            ],
          ).paddingOnly(left: 5.w, right: 5.w),
        )
      ],
    );
    image = AspectRatio(
      aspectRatio: aspectRatio == 0 ? 168 / 95 : aspectRatio,
      child: image,
    );
    return Column(
      children: [
        image,
        SizedBox(height: 5.w),
        SizedBox(
          width: 168.w,
          child: Text(
            item.title ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: kTextStyle(COLOR.black, fontsize: 13.w),
          ),
        )
      ],
    );
  }
}
