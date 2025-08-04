/*
 * @Author: wangdazhuang
 * @Date: 2024-08-20 20:40:14
 * @LastEditTime: 2024-12-04 11:45:07
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/common/components/common_permission_alert.dart
 */
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/utils/extension.dart';

import '../../routes/routes.dart';

/// context 上下文
/// title 标题
/// desc 描述
/// okAction 点击确定按钮的事件回掉
///
// ignore: non_constant_identifier_names
void permissionToast(
  BuildContext context, {
  String? title,
  String? desc,
  String? oktitle,
  String? info,
  VoidCallback? okAction,
  String? tag,
}) {
  if (Get.isDialogOpen == true) return;
  Get.generalDialog(
    pageBuilder: (context, animation, secondaryAnimation) {
      final hideDesc = desc == null || desc.isEmpty;
      return Dialog(
        child: Container(
          width: 300.w,
          height: 212.w,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 55.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: COLOR.hexColor('#F0F0F0')))),
                child: Text(
                  title ?? "温馨提示",
                  style: TextStyle(
                      color: COLOR.hexColor("#333"),
                      fontWeight: FontWeight.bold,
                      fontSize: 16.w),
                ),
              ),
              SizedBox(height: hideDesc ? 0 : 20.w),
              hideDesc
                  ? const SizedBox.shrink()
                  : Text(
                      desc,
                      style: TextStyle(
                          color: COLOR.hexColor("#333"),
                          fontWeight: FontWeight.bold,
                          fontSize: 16.w),
                    ),
              SizedBox(height: 10.w),
              Text(info ?? "请前往开通VIP",
                  style:
                      TextStyle(color: COLOR.hexColor("#333"), fontSize: 16.w)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  EasyButton(
                    '取消',
                    width: 112.w,
                    height: 36.w,
                    borderRadius: BorderRadius.circular(18.w),
                    backgroundColor: COLOR.hexColor("#eee"),
                    textStyle: TextStyle(
                        color: COLOR.hexColor("#666"),
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500),
                    onTap: () => Navigator.pop(context),
                  ),
                  EasyButton(
                    oktitle ?? "确定",
                    width: 112.w,
                    height: 36.w,
                    borderRadius: BorderRadius.circular(18.w),
                    backgroundColor: COLOR.themeBtnBgColor,
                    textStyle: TextStyle(
                        color: COLOR.white,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500),
                    onTap: () {
                      Navigator.pop(context);
                      //自定义事件
                      if (okAction != null) {
                        okAction();
                      } else {
                        Get.toVip();
                      }
                    },
                  ),
                ],
              ).marginSymmetric(horizontal: 28.w).marginTop(30.w),
            ],
          ),
        ),
      );
    },
  );
}
