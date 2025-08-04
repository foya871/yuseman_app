import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../model/actress/actress_models.dart';
import '../../../../routes/routes.dart';
import '../../../../theme/color.dart';
import '../../../../generate/app_image_path.dart';
import '../../../utils/extension.dart';
import '../../circle_image.dart';

class ActressPortraitCell extends StatelessWidget {
  final ActressModel model;

  const ActressPortraitCell(this.model, {super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleImage.network(
              model.headImg,
              size: 80.w,
            ),
            if (model.showV)
              Positioned.fill(
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Image.asset(
                    AppImagePath.shi_pin_actress_v,
                    width: 20.w,
                    height: 20.w,
                  ),
                ),
              )
          ],
        ),
        SizedBox(height: 5.w),
        Text(
          model.actressName,
          maxLines: 1,
          style: TextStyle(
            fontSize: 13.w,
            color: COLOR.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '${model.videoNum}部作品',
          maxLines: 1,
          style: TextStyle(
            fontSize: 13.w,
            color: COLOR.color_5c1bc2,
            fontWeight: FontWeight.bold,
          ),
        )
      ],
    ).onTap(() => Get.toActressDetail(model.actressId, showV: model.showV));
  }
}
