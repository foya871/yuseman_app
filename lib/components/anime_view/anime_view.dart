import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../theme/color.dart';
import '../image_view.dart';

///动漫通用组件
class AnimeView extends StatelessWidget {
  final int index;
  final bool? knowSized;
  const AnimeView({
    super.key,
    required this.index,
    this.knowSized = true,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle textStyle = TextStyle(fontSize: 12.w, color: COLOR.white);
    Widget image = Stack(
      children: <Widget>[
        ImageView(
          "",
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
                    '3369',
                    textAlign: TextAlign.center,
                    style: textStyle,
                  ),
                ],
              ),
              Text(
                '1:43:26',
                textAlign: TextAlign.center,
                style: textStyle,
              ),
            ],
          ).paddingOnly(left: 5.w, right: 5.w),
        )
      ],
    );
    if (knowSized == true) {
      image = AspectRatio(
        aspectRatio: 168.w / 95.w,
        child: image,
      );
    } else {
      image = AspectRatio(
        aspectRatio: 168 / 225,
        child: image,
      );
    }

    return Column(
      children: [
        image,
        Text(
          "[稲荷ばん茶] エリート肉便",
          style: TextStyle(fontSize: 13.w, color: COLOR.black),
        ).marginOnly(top: 5.w)
      ],
    );
  }
}
