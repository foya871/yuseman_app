import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/assets/styles.dart';

class NovelItemView extends StatelessWidget {
  final NovelModel model;
  final int chapterNumber;
  final Function(int)? onTap;

  const NovelItemView({
    super.key,
    required this.model,
    required this.chapterNumber,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 172.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 109.w,
            height: 151.w,
            child: Stack(
              children: [
                ImageView(
                  model.coverImg ?? AppImagePath.mine_head_bg,
                  width: 109.w,
                  height: 151.w,
                  fit: BoxFit.fill,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      image: Styles.gradient.gradientImage,
                    ),
                    padding: EdgeInsets.all(5.w),
                    child: TextView(
                      model.fictionTitle ?? "",
                      textSize: 12.w,
                      textColor: COLOR.white,
                      textAlign: TextAlign.left,
                      maxLines: 2,
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: model.feeType == 1
                      ? ImageView(
                          AppImagePath.icon_vip,
                          width: 36.w,
                          height: 20.w,
                          fit: BoxFit.fill,
                          borderRadius: BorderRadius.circular(5.w),
                        )
                      : model.reasonType == 2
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
                                    "${model.price ?? 0}",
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
          Container(
            height: 17.w,
            decoration: BoxDecoration(
              color:
                  model.end == true ? COLOR.color_D6EDFB : COLOR.color_FFE6D8,
              borderRadius: BorderRadius.circular(2.w),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: 5.w),
                TextView(
                  model.end == true
                      ? "已完结·共$chapterNumber话"
                      : "连载中·更新${model.chapterNewNum ?? 0}话",
                  textSize: 10.w,
                  textColor: model.end == true
                      ? COLOR.color_36a5e9
                      : COLOR.color_ff813e,
                ),
                SizedBox(width: 5.w),
              ],
            ),
          ),
        ],
      ),
    ).onTap(() {
      if (onTap != null) {
        onTap?.call(model.fictionId ?? 0);
      } else {
        Get.toNovelDetails(
          fictionId: (model.fictionId ?? 0),
        );
      }
    });
  }
}
