import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class RankNovelView extends StatelessWidget {
  final NovelModel model;
  final Function(int)? onTap;

  const RankNovelView({
    super.key,
    required this.model,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 85.w,
          height: 119.w,
          child: Stack(
            children: [
              ImageView(
                model.coverImg ?? AppImagePath.mine_head_bg,
                width: 85.w,
                height: 119.w,
                fit: BoxFit.fill,
                borderRadius: BorderRadius.circular(5.w),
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
                    : model.feeType == 2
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
        ).onTap(() {
          if (onTap != null) {
            onTap?.call(model.fictionId ?? 0);
          } else {
            Get.toNovelDetails(
              fictionId: (model.fictionId ?? 0),
            );
          }
        }),
        Expanded(child: _buildTitle()),
      ],
    );
  }

  Widget _buildTitle() {
    return Container(
      height: 99.w,
      margin: EdgeInsets.only(left: 10.w, bottom: 10.w, top: 10.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            // width: double.infinity,
            child: Text(
              model.fictionTitle ?? '',
              maxLines: model.fictionTitle?.length ?? 0,
              style: TextStyle(
                fontSize: 15.w,
                color: COLOR.black,
                overflow: TextOverflow.ellipsis,
                fontWeight: FontWeight.w400,
              ).copyWith(fontSize: 15),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "人气 ${Utils.numFmtCh(model.fakeWatchTimes ?? 0)}",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: COLOR.color_9f9f9f,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w400,
                    ),
                  ).marginOnly(right: 15.w),
                  Text(
                    "点赞 ${Utils.numFmtCh(model.fakeLikes ?? 0)}",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: COLOR.color_9f9f9f,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: 5.w),
                  TextView(
                    model.end == true
                        ? "已完结·共${model.chapterNewNum ?? 0}话"
                        : "连载中·更新${model.chapterNewNum ?? 0}话",
                    textSize: 12.w,
                    textColor: model.end == true
                        ? COLOR.color_36a5e9
                        : COLOR.color_ff813e,
                  ),
                  SizedBox(width: 5.w),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
