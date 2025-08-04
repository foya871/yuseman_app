import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';

import '../image_view.dart';

class YuePaoView extends StatelessWidget {
  const YuePaoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ImageView(
          "",
          width: 124.w,
          height: 173.w,
          borderRadius: BorderRadius.circular(5.w),
        ),
        Container(
          width: 221.w,
          height: 163.w,
          padding: EdgeInsets.only(left: 10.w, top: 5.w, bottom: 5.w),
          decoration: BoxDecoration(
              color: COLOR.color_F5F5F5,
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10.w),
                  bottomRight: Radius.circular(10.w))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                "齐侯与蔡姬乘舟于囿",
                style: TextStyle(fontSize: 15.w, color: COLOR.color_1b1b1b),
              ),
              Row(
                children: [
                  Text(
                    "服务地区：",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_a0a0a0),
                  ),
                  Text(
                    "广东省-XX市",
                    style: TextStyle(fontSize: 13.w, color: COLOR.black),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "服务地区：",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_a0a0a0),
                  ),
                  Text(
                    "广东省-XX市",
                    style: TextStyle(fontSize: 13.w, color: COLOR.black),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "小姐年龄：",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_a0a0a0),
                  ),
                  Text(
                    "28",
                    style: TextStyle(fontSize: 13.w, color: COLOR.black),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "消费形式：",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_a0a0a0),
                  ),
                  Text(
                    "上门",
                    style: TextStyle(fontSize: 13.w, color: COLOR.black),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "服务价格：",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_a0a0a0),
                  ),
                  Text(
                    "600-1000",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_5c1bc2),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "环境设备：",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_a0a0a0),
                  ),
                  Text(
                    "公寓环境",
                    style: TextStyle(fontSize: 13.w, color: COLOR.black),
                  ),
                ],
              )
            ],
          ),
        )
      ],
    ).marginOnly(bottom: 12.w);
  }
}
