/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 14:23:37
 * @LastEditTime: 2024-10-28 20:34:56
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /yuseman_app/lib/src/assets/styles.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../generate/app_image_path.dart';

const _am = 0xff000000; // alpha max

class _Color {
  final transparent = Colors.transparent;
  final bgColor = const Color(_am | 0x1a1d29);
  final lightBgColor = const Color(_am | 0xebebeb);
  final primary = const Color(_am | 0xf75159);
  final primaryLight = const Color(_am | 0xf72443);
  final primaryPinkOpacityBg = const Color(_am | 0xeb29c6).withOpacity(0.153);
  final blackBg = Colors.black;
  final whithBg = Colors.white;
  final bottomNavUnselected = const Color(_am | 0x999999);
  final dustGrayBg = const Color(_am | 0x999999);
  final purple = const Color(_am | 0x9500f5);
  final orange = const Color(_am | 0xf78622);
  final episodeTagBg = const Color(_am | 0xffdad9);
  final tagText = const Color(_am | 0xff0331);
  final galleryBg = const Color(_am | 0xeeeeee);
  final dividerColor = const Color(_am | 0xf0f0f0);
  final hotspotBg = const Color(_am | 0xffe6c9);

  final primaryText = const Color(_am | 0x000000);
  final greyBlackText = const Color(_am | 0x666666);
  final primaryLightText = const Color(_am | 0x343636);
  final dustGrayText = const Color(_am | 0x999999);
  final whiteText = Colors.white;
  final blackText = Colors.black;
  final greyWhiteText = const Color(_am | 0x9b9b9b);
  final darkYellowText = const Color(_am | 0xffbe00);
  final toastText = Colors.black;
  final goldText = const Color(_am | 0xc06901);
  final hotspotText = const Color(_am | 0xe89311);
  final inputBg = const Color(_am | 0xededed);
  final inputHintText = const Color(_am | 0x908c9b);

  final appBarIconColor = Colors.black; // appbaricon颜色
  final whiteTextOpacityBg = Colors.black.withOpacity(0.51); // 白色字体的半透明背景(图片上)
  final whiteTextBg = const Color(_am | 0x494657); // 白色字体的一般背景
}

class _Gradient {
  Gradient get pinkToBule => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(_am | 0xff01ed), Color(_am | 0x3137ff)],
      );

  Gradient get aiPrimary => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color(_am | 0xff7037),
          Color(_am | 0xff032b),
          Color(_am | 0xf50070)
        ],
      );

  // Gradient get videoCellShadow => const LinearGradient(colors: [
  //       Color.fromRGBO(0, 0, 0, 0.6),
  //       Color.fromRGBO(0, 0, 0, 0),
  //     ], begin: Alignment.bottomCenter, end: Alignment.topCenter);

  ////渐变色 用图片代替，上面那种方式有些耗费性能
  DecorationImage get gradientImage => const DecorationImage(
        image: AssetImage(AppImagePath.icons_ic_gradient),
        fit: BoxFit.fill,
        repeat: ImageRepeat.noRepeat,
      );
}

class _FontSize {
  final l36 = 36.w;
  final l30 = 30.w;
  final xxxl = 26.w;
  final xxl = 24.w;
  final xl = 22.w;
  final l = 20.w;
  final lm = 18.w;
  final m = 16.w;
  final sm = 14.w;
  final s = 12.w;
  final xs = 10.w;
  final xxs = 8.w;
  //
  final pageTitle = 18.w;
  final appBarTitle = 18.w;
}

class _BorderRaidus {
  BorderRadius get l30 => all(30.w);
  BorderRadius get xxl => all(20.w);
  BorderRadius get xl => all(16.w);
  BorderRadius get l => all(12.w);
  BorderRadius get m => all(8.w);
  BorderRadius get s => all(5.w);
  BorderRadius get xs => all(4.w);

  BorderRadius all(double radius) => BorderRadius.circular(radius);

  BorderRadius left(double radius) =>
      BorderRadius.horizontal(left: Radius.circular(radius));

  BorderRadius right(double radius) =>
      BorderRadius.horizontal(right: Radius.circular(radius));

  BorderRadius topRight(double radius) =>
      BorderRadius.only(topRight: Radius.circular(radius));

  BorderRadius top(double radius) =>
      BorderRadius.vertical(top: Radius.circular(radius));

  BorderRadius bottom(double radius) =>
      BorderRadius.vertical(bottom: Radius.circular(radius));

  // 左下-右上
  BorderRadius diagonalRight(double radius) => BorderRadius.only(
      topRight: Radius.circular(radius), bottomLeft: Radius.circular(radius));

  BorderRadius get mTop => BorderRadius.vertical(top: Radius.circular(8.w));
  BorderRadius get mBottom =>
      BorderRadius.vertical(bottom: Radius.circular(8.w));
  BorderRadius get xsLeft =>
      BorderRadius.horizontal(left: Radius.circular(4.w));
  BorderRadius get xsRight =>
      BorderRadius.horizontal(right: Radius.circular(4.w));
  // 对角 左下-右上
  BorderRadius get mDiagonalRight => diagonalRight(8.w);
  // 右下
  BorderRadius get mRightBottom =>
      BorderRadius.only(bottomRight: Radius.circular(8.w));
  // 左下
  BorderRadius get mLeftBottom =>
      BorderRadius.only(bottomLeft: Radius.circular(8.w));
  // 左上
  BorderRadius get mLeftTop => BorderRadius.only(topLeft: Radius.circular(8.w));
}

class _Radius {
  Radius get zero => const Radius.circular(0);
  Radius get l => Radius.circular(12.r);
  Radius get m => Radius.circular(8.r);
  Radius get s => Radius.circular(6.r);
  Radius get xs => Radius.circular(4.r);
}

class _Shadow {
  BoxShadow whiteShadow = BoxShadow(
    color: Colors.white,
    offset: Offset(0, 0.02.w),
    blurRadius: 16.0.r,
    spreadRadius: 0.02.r,
  );
}

abstract class Styles {
  Styles._();

  static final color = _Color();
  static final fontSize = _FontSize();
  static final gradient = _Gradient();
  static final borderRaidus = _BorderRaidus();
  static final borderRadius = _BorderRaidus();
  static final radius = _Radius();
  static final shadow = _Shadow();
}

TextStyle kTextStyle(
  Color color, {
  double? fontsize,
  FontWeight? weight,
}) {
  return TextStyle(color: color, fontSize: fontsize, fontWeight: weight);
}
