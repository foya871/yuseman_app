/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 11:32:38
 * @LastEditTime: 2024-10-30 21:30:09
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51yuseman_app/lib/app/common/components/easy_toast.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

abstract class EasyToast {
  EasyToast._();
  static void show(
    String text, {
    Alignment? alignment,
    Duration? duration,
    TextStyle? textStyle,
  }) {
    SmartDialog.showToast(text, alignment: Alignment.center);
    // final defaultStyle = TextStyle(
    //   color: Styles.color.toastText,
    //   fontSize: Styles.fontSize.sm,
    // );
    // toastification.show(
    //   context: Get.context,
    //   type: ToastificationType.info,
    //   style: ToastificationStyle.simple,
    //   title: Text(
    //     text,
    //     textAlign: TextAlign.center,
    //     style: textStyle ?? defaultStyle,
    //   ),
    //   alignment: alignment ?? Alignment.center,
    //   autoCloseDuration: duration ?? const Duration(seconds: 2),
    //   borderRadius: Styles.borderRaidus.toast,
    // );
  }
}
