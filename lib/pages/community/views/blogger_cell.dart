import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/blogger/blogger_models.dart';
import 'package:yuseman_app/pages/community/controllers/blogger_list_page_controller.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/utils/extension.dart';

class BloggerCell extends StatelessWidget {
  const BloggerCell({super.key, required this.data, required this.controller});

  final BloggerModel data;
  final BloggerListPageController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Stack(
              alignment: Alignment.bottomRight,
              children: <Widget>[
                CircleImage.network(
                  data.logo ?? '',
                  size: 63.w,
                ),
                Image.asset(
                  AppImagePath.blogger_certification,
                  width: 17.w,
                  height: 17.w,
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  data.nickName ?? '',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '粉丝数：${data.bu ?? 0}',
                  style: TextStyle(
                    color: COLOR.color_9f9f9f,
                    fontSize: 13.w,
                  ),
                ),
              ],
            ).marginOnly(left: 12.w),
          ],
        ),
        Image.asset(
          data.isAttention == true
              ? AppImagePath.blogger_attention_selected
              : AppImagePath.blogger_attention_default,
          width: 50.w,
          height: 23.w,
        ).onOpaqueTap(() {
          controller.attention(data.userId ?? 0, data.isAttention ?? false);
        }),
      ],
    ).onOpaqueTap(() {
      Get.toBloggerDetail(userId: data.userId ?? 0);
    });
  }
}
