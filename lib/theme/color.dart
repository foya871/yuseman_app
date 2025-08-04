/*
 * @Author: wangdazhuang
 * @Date: 2024-07-16 14:09:53
 * @LastEditTime: 2025-03-12 15:53:41
 * @LastEditors: wangdazhuang
 * @Description:
 * @FilePath: /yuseman_app/lib/app/theme/color.dart
 */
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

class COLOR {
  COLOR._();

  /// 4位 COLOR.Color(0xFF999")
  /// 7位 COLOR.hexCOlor('#2e233e')
  static Color hexColor(String hexString) {
    final buffer = StringBuffer();
    //#fff
    bool isFour = hexString.length == 4;
    if (hexString.length == 6 || hexString.length == 7 || isFour) {
      buffer.write('ff');
    }
    buffer.write(hexString.replaceFirst('#', ''));
    if (isFour) {
      buffer.write(hexString.substring(1));
    }
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  ///随机颜色
  static Color randomColor() {
    return Color.fromRGBO(Random().nextInt(256), Random().nextInt(256),
        Random().nextInt(256), 1.0);
  }

  static final Color themeBtnBgColor = hexColor("#5c1bc2");
  static final Color playerThemColor = hexColor('#ff813e');
  static const Color themColor = Color(0xFF1a1d29);
  static const Color divider = Color(0xfff1f1f1);
  static const Color white = Color(0xFFffffff);
  static const Color black = Color(0xFF000000);
  static const Color color_D8201D = Color(0xFFD8201D);
  static const Color color_333333 = Color(0xFF333333);
  static const Color color_666666 = Color(0xFF666666);
  static const Color color_999999 = Color(0xFF999999);
  static const Color color_F5F5F5 = Color(0xFFF5F5F5);
  static const Color color_DD001B = Color(0xFFDD001B);
  static const Color color_F0F0F0 = Color(0xFFF0F0F0);
  static const Color color_48382C = Color(0xFF48382C);
  static const Color color_FAF5DF = Color(0xFFFAF5DF);
  static const Color color_F52443 = Color(0xFFF52443);
  static const Color color_D7D8D9 = Color(0xFFD7D8D9);
  static const Color color_FFE5E5 = Color(0xFFFFE5E5);
  static const Color color_FF4340 = Color(0xFFFF4340);
  static const Color color_A4A4B2 = Color(0xFFA4A4B2);
  static const Color color_EFEFEF = Color(0xFFEFEFEF);
  static const Color color_FFDAD9 = Color(0xFFFFDAD9);
  static const Color color_FF0000 = Color(0xFFFF0000);
  static const Color color_FFB5B5 = Color(0xFFFFB5B5);
  static const Color color_D5D5D5 = Color(0xFFD5D5D5);
  static const Color color_DC143C = Color(0xFFDC143C);
  static const Color color_F40302 = Color(0xFFF40302);
  static const Color color_4490F8 = Color(0xFF4490F8);
  static const Color color_959595 = Color(0xFF959595);
  static const Color color_fe0036 = Color(0xFFfe0036);
  static const Color transparent = Color(0xFF00000000);
  static const Color color_ff0331 = Color(0xFFff0331);
  static const Color color_fdeeef = Color(0xFFfdeeef);
  static const Color color_acacb8 = Color(0xFFacacb8);
  static const Color color_acacb9 = Color(0xFFacacb9);
  static const Color color_e7e7e7 = Color(0xFFe7e7e7);
  static const Color color_f78203 = Color(0xFFf78203);
  static const Color color_ffebd6 = Color(0xFFffebd6);
  static const Color color_8c8c8c = Color(0xFF8c8c8c);
  static const Color color_6a6a6a = Color(0xFF6a6a6a);
  static const Color color_ececec = Color(0xFFececec);
  static const Color color_f1f5fd = Color(0xFFf1f5fd);
  static const Color color_f0f0f0 = Color(0xFFf0f0f0);
  static const Color color_343636 = Color(0xFF343636);
  static const Color color_ededed = Color(0xFFededed);
  static const Color color_908c9b = Color(0xFF908c9b);
  static const Color color_7c7c7c = Color(0xFF7c7c7c);
  static const Color color_b0b0b0 = Color(0xFFb0b0b0);
  static const Color color_e1e1e1 = Color(0xFFe1e1e1);
  static const Color color_ebebeb = Color(0xFFebebeb);
  static Color color_40b0b0b0 = const Color(0xFFb0b0b0).withOpacity(0.4);

  static const Color color_F2F5FC = Color(0xFFF2F5FC);
  static const Color color_444444 = Color(0xFF444444);
  static const Color color_ACACB8 = Color(0xFFACACB8);
  static const Color color_E7E7E7 = Color(0xFFE7E7E7);
  static const Color color_FF0331 = Color(0xFFFF0331);
  static const Color color_F8F8F8 = Color(0xFFF8F8F8);
  static const Color color_FF7037 = Color(0xFFFF7037);
  static const Color color_FF032B = Color(0xFFFF032B);
  static const Color color_F50070 = Color(0xFFF50070);
  static const Color color_FF9F00 = Color(0xFFFF9F00);
  static const Color color_FF0201 = Color(0xFFFF0201);
  static const Color color_F75159 = Color(0xFFF75159);
  static const Color color_E1E1E1 = Color(0xFFE1E1E1);
  static const Color color_3797E3 = Color(0xFF3797E3);
  static const Color color_FFF1DE = Color(0xFFFFF1DE);
  static const Color color_C06901 = Color(0xFFC06901);
  static const Color color_58250C = Color(0xFF58250C);
  static const Color color_59210C = Color(0xFF59210C);
  static const Color color_F5CFAB = Color(0xFFF5CFAB);
  static const Color color_F4F4F4 = Color(0xFFF4F4F4);
  static const Color color_8F7676 = Color(0xFF8F7676);
  static const Color color_FFE6C9 = Color(0xFFFFE6C9);
  static const Color color_FFE6D8 = Color(0xFFFFE6D8);
  static const Color color_E89311 = Color(0xFFE89311);
  static const Color color_FEF2E0 = Color(0xFFFEF2E0);
  static const Color color_974F02 = Color(0xFF974F02);
  static const Color color_D65F60 = Color(0xFFD65F60);
  static const Color color_D6EDFB = Color(0xFFD6EDFB);
  static const Color color_B0B0B0 = Color(0xFFB0B0B0);
  static const Color color_F8435E = Color(0xFFF8435E);
  static const Color color_fac916 = Color(0xFFfac916);
  static const Color color_c5a01a = Color(0xFFc5a01a);
  static const Color color_7b808e = Color(0xFF7b808e);
  static const Color color_fbcb60 = Color(0xFFfbcb60);
  static const Color color_fbe945 = Color(0xFFfbe945);
  static const Color color_3b2810 = Color(0xFF3b2810);
  static const Color color_9f9f9f = Color(0xFF9f9f9f);
  static const Color color_ffe585 = Color(0xFFffe585);
  static const Color color_d3d3d3 = Color(0xFFd3d3d3);
  static const Color color_5c1bc2 = Color(0xFF5c1bc2);
  static const Color color_1a1d29 = Color(0xFF1a1d29);
  static const Color color_1a1d29_80 = Color(0xcc1a1d29);
  static const Color color_8e8e93 = Color(0xFF8e8e93);
  static const Color color_aeafb5 = Color(0xFFaeafb5);
  static const Color color_ff813e = Color(0xFFff813e);
  static const Color color_cecece = Color(0xFFcecece);
  static const Color color_36a5e9 = Color(0xFF36a5e9);
  static const Color color_1b1b1b = Color(0xFF1b1b1b);
  static const Color color_f5f5f5 = Color(0xFFf5f5f5);
  static const Color color_a0a0a0 = Color(0xFFa0a0a0);
  static const Color color_2b2d36 = Color(0xFF2b2d36);
  static const Color color_36274e = Color(0xFF36274e);
  static const Color color_f57266 = Color(0xFFf57266);
  static const Color color_FF776A = Color(0xFFFF776A);
  static const Color color_ec613c_52 = Color(0x85ec613c);
  static const Color color_9b9b9b = Color(0xFF9b9b9b);
  static const Color color_56575f = Color(0xFF56575f);
  static const Color color_ABABAB = Color(0xFFABABAB);
  static const Color color_d7c88f = Color(0xFFd7c88f);
  static const Color color_998950 = Color(0xFF998950);
  static const Color color_F2F2F2 = Color(0xFFF2F2F2);
  static const Color color_5c1d65 = Color(0xFF5c1d65);
  static const Color color_8b5f91 = Color(0xFF8b5f91);
  static const Color color_B7B7B7 = Color(0xFFB7B7B7);
  static const Color color_f1ebd5 = Color(0xFFf1ebd5);
  static const Color color_111316 = Color(0xFF111316);
  static const Color color_FCC99A = Color(0xFFFCC99A);
  static const Color color_a57345 = Color(0xFFa57345);
  static const Color color_e6e6e6 = Color(0xFFe6e6e6);
  static const Color color_f3f5f8 = Color(0xFFf3f5f8);
  static const Color color_8d2a10 = Color(0xFF8d2a10);
  static const Color color_78797f = Color(0xFF78797f);
  static const Color color_f2f2f2 = Color(0xFFf2f2f2);
  static const Color color_332e2b = Color(0xFF332e2b);
  static const Color color_271648 = Color(0xff271648);
  static const Color color_a2fd77 = Color(0xffa2fd77);
  static const Color color_fdba54 = Color(0xfffdba54);
  static const Color color_311f00 = Color(0xff311f00);

  // 不透明度50%
  static const Color translucent_46 = Color(0x75000000);
  static const Color translucent_50 = Color(0x80000000);
  static const Color color_1355F7_50 = Color(0x801355F7);
  static const Color color_450000_50 = Color(0xED450000);
  //
}
