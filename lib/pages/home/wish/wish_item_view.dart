import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../model/wish/wish_comics_model.dart';

class WishItemView extends StatelessWidget {
  final ComicsInfos? model;

  const WishItemView({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 174.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 109.w,
            height: 151.w,
            child: Stack(
              children: [
                ImageView(
                  model?.coverImg ?? "",
                  width: 109.w,
                  height: 151.w,
                  fit: BoxFit.fill,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: model?.watchCondition == 1
                      ? ImageView(
                          AppImagePath.icon_vip,
                          width: 36.w,
                          height: 20.w,
                          fit: BoxFit.fill,
                          borderRadius: BorderRadius.circular(5.w),
                        )
                      : model?.watchCondition == 2
                          ? Container(
                              width: 36.w,
                              height: 20.w,
                              decoration: BoxDecoration(
                                color: COLOR.color_1a1d29_80,
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(5.w),
                                  bottomLeft: Radius.circular(5.w),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ImageView(
                                    AppImagePath.icon_gold,
                                    width: 12.w,
                                    height: 12.w,
                                  ),
                                  SizedBox(width: 2.w),
                                  TextView(
                                    "${model?.price ?? 0}",
                                    textSize: 12.w,
                                    textColor: COLOR.color_fbe945,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
          SizedBox(height: 5.w),
          TextView(
            model?.comicsTitle ?? "",
            textSize: 10.w,
            textColor: COLOR.white,
            textAlign: TextAlign.left,
            maxLines: 1,
          ),
        ],
      ),
    ).onTap(() {
      Get.toComicDetail(comicId: model?.comicsId ?? 0);
    });
  }
}
