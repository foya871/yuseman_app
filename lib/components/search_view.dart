import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';

import '../../routes/routes.dart';

///搜索(不能输入搜索)
class SearchView extends StatelessWidget {
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final GestureTapCallback? onTapSearch;
  final GestureTapCallback? onTapVip;
  final GestureTapCallback? onTapFollowers;
  final Color? fillColor; //填充颜色

  const SearchView({
    super.key,
    this.margin,
    this.padding,
    this.height,
    this.onTapSearch,
    this.onTapVip,
    this.onTapFollowers,
    this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.symmetric(horizontal: 15.w),
      padding: padding,
      height: height ?? 40.w,
      child: Stack(alignment: Alignment.bottomLeft, children: [
        Positioned(
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (onTapSearch != null) {
                      onTapSearch?.call();
                    } else {
                      Get.toNamed(Routes.search);
                    }
                  },
                  child: Container(
                    height: 30.w,
                    decoration: BoxDecoration(
                      color: fillColor ?? COLOR.color_2b2d36,
                      borderRadius: BorderRadius.circular(14.w),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ImageView(
                          AppImagePath.search_search,
                          width: 11.w,
                          height: 11.w,
                        ),
                        SizedBox(width: 5.w),
                        TextView(
                          "请输入关键词",
                          textColor: COLOR.white,
                          textSize: 12.w,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              GestureDetector(
                onTap: () {
                  if (onTapVip != null) {
                    onTapVip?.call();
                  } else {
                    Get.toVip();
                  }
                },
                child: _buildButtonView(AppImagePath.search_vip, "会员"),
              ),
              SizedBox(width: 10.w),
              GestureDetector(
                onTap: () {
                  if (onTapFollowers != null) {
                    onTapFollowers?.call();
                  } else {
                    Get.toNamed(Routes.mine_check_in);
                  }
                },
                child: _buildButtonView(AppImagePath.search_sigin, "签到"),
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          child: Image.asset(
            AppImagePath.home_sign_reward,
            width: 30.w,
            height: 15.w,
          ),
        ),
      ]),
    );
  }

  _buildButtonView(String imagePath, String title) {
    return Container(
      width: 55.w,
      height: 30.w,
      decoration: BoxDecoration(
        color: fillColor ?? COLOR.color_2b2d36,
        borderRadius: BorderRadius.circular(18.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.w),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            imagePath,
            width: 12.w,
            height: 12.w,
          ),
          SizedBox(width: 2.w),
          Text(
            title,
            style: TextStyle(
              fontSize: 12.w,
              color: COLOR.white,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
