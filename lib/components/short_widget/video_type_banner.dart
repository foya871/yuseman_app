import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/styles.dart';

import '../../../generate/app_image_path.dart';
import '../../utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';

class VideoTypeBanner extends StatelessWidget {
  final VideoTypeEnum videoType;
  final double? price;
  final bool? showFree;
  const VideoTypeBanner(
      {super.key, required this.videoType, required this.price, this.showFree});
  @override
  Widget build(BuildContext context) {
    if (videoType == VideoTypeValueEnum.Pay) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: Styles.borderRadius.diagonalRight(5.w),
          color: COLOR.color_1a1d29_80,
        ),
        padding: EdgeInsets.symmetric(horizontal: 3.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImagePath.icon_gold,
              width: 12.5.w,
              height: 12.5.w,
            ),
            SizedBox(width: 2.w),
            Text(
              '${price?.toStringAsShort()}',
              style: TextStyle(
                color: const Color(0xfffbe945),
                fontSize: Styles.fontSize.s,
              ),
            ),
            SizedBox(width: 3.w),
          ],
        ),
      );
    } else if (videoType == VideoTypeValueEnum.VIP) {
      return Image.asset(AppImagePath.icon_vip, width: 30.w, height: 20.w);
    } else {
      return const SizedBox.shrink();
    }
  }
}
