/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-04 15:09:27
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-07 19:56:38
 * @FilePath: /51yuseman_app/lib/common/components/customize_alert.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ignore: non_constant_identifier_names
void CustomizeAlert(BuildContext context,
    {String? title, String? submit, Function()? okAction}) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        child: Container(
          width: 260.w,
          height: 125.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20.w),
              Text(
                title ?? '温馨提示',
                style: TextStyle(
                    color: COLOR.hexColor("#333"),
                    fontWeight: FontWeight.w500,
                    fontSize: 15.sp),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(15.w, 22.w, 15.w, 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        width: 106.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.hexColor("#eee"),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '取消',
                          style: TextStyle(
                              color: COLOR.hexColor("#666"),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        width: 106.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          submit ?? '',
                          style: TextStyle(
                              color: COLOR.hexColor("#fff"),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        if (okAction != null) {
                          okAction();
                        }
                      }),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    },
  );
}
