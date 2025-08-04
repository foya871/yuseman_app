import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:yuseman_app/components/image_view.dart';

class SoundAnimeSlashCover extends StatelessWidget {
  final String coverImg;
  final bool backSlash;

  const SoundAnimeSlashCover(
    this.coverImg, {
    required this.backSlash,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImageView(
      coverImg,
      width: 195.w,
      height: 262.w,
      vertical: true,
    );
    // double skewAngle = 0.2;
    // double offset = tan(skewAngle) * 262.w / 2; // 计算偏移量
    //
    // return Padding(
    //   padding: EdgeInsets.only(
    //     left: backSlash ? 0 : offset, // 左倾斜的图片右移
    //     right: backSlash ? offset : 0, // 右倾斜的图片左移
    //   ),
    //   child: Transform(
    //     alignment: backSlash ? Alignment.bottomCenter : Alignment.topCenter,
    //     transform: Matrix4.skewX(backSlash ? -skewAngle : skewAngle),
    //     child: ImageView(
    //       coverImg,
    //       //           width: imageWidth,
    //       height: 262.w,
    //       vertical: true,
    //     ),
    //   ),
    // );

    // final height = 262.w;
    // const radians = pi / 36; // 5 degree
    // final imageSlashWidth = 164.w;
    // //  图片的实际高度
    // final imageHeight = height / cos(radians) + imageSlashWidth * sin(radians);
    // final imageWidth = imageSlashWidth * cos(radians);
    // // 需要裁剪的高度(上下)
    // final heightFactor =
    //     (imageHeight - imageWidth * sin(radians) * 2) / imageHeight;
    // return Container(
    //   // color: Colors.red,
    //   width: 186.w,
    //   height: height,
    //   alignment: Alignment.center,
    //   child: ClipRect(
    //     child: Align(
    //       alignment: backSlash ? Alignment.bottomRight : Alignment.bottomLeft,
    //       heightFactor: heightFactor,
    //       child: Transform.rotate(
    //         angle: (backSlash ? -1 : 1) * radians,
    //         alignment: backSlash ? Alignment.bottomRight : Alignment.bottomLeft,
    //         child: ImageView(
    //           coverImg,
    //           width: imageWidth,
    //           height: imageHeight,
    //           vertical: true,
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }
}
