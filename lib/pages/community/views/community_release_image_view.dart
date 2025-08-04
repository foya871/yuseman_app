import 'package:yuseman_app/pages/community/controllers/community_release_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_upload/image_upload.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class CommunityReleaseImageView extends StatelessWidget {
  const CommunityReleaseImageView({
    super.key,
    required this.controller,
  });

  final CommunityReleasePageController controller;

  void success(List<String> images) {
    controller.addImages(images);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '上传图片',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '最多上传9张，最大每张1M以内',
              style: TextStyle(
                color: COLOR.color_7b808e,
                fontSize: 11.w,
              ),
            ).marginOnly(left: 5.w),
          ],
        ).marginOnly(top: 20.w),
        ImageUpload(
          success: (v) {
            success(v);
          },
        ).marginOnly(top: 5.w),
      ],
    );
  }
}
