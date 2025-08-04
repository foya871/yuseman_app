/*
 * @Author: wangdazhuang
 * @Date: 2024-11-02 15:35:57
 * @LastEditTime: 2024-11-04 15:38:27
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51yuseman_app/lib/common/views/dialog.dart
 */
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

///自定义toast
showToast(String message) {
  SmartDialog.showToast(
    message,
    alignment: Alignment.center,
    displayTime: const Duration(seconds: 2),
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: COLOR.transparent.withOpacity(0.8),
          borderRadius: BorderRadius.circular(8.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Text(
          message,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.sp,
          ),
        ),
      );
    },
  );
}

dismiss({String? tag}) {
  SmartDialog.dismiss(tag: tag);
}
