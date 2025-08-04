import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:get/get.dart';

class BuyVipBottomSheet extends AbstractBottomSheet {
  final String? title;
  BuyVipBottomSheet({this.title}) : super(isScrolledControlled: true);

  Widget _buildTitleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox.shrink(),
        Text(
          title ?? '完整版视频需要成为VIP会员才能观看',
          style: TextStyle(
            fontSize: Styles.fontSize.m,
            fontWeight: FontWeight.bold,
          ),
        ),
        Image.asset(AppImagePath.icons_close, width: 16.2.w, height: 16.2.w)
            .onTap(() => Get.back()),
      ],
    );
  }

  @override
  Widget build() {
    return Container(
      height: 0.76.sh,
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.m,
        color: Styles.color.whithBg,
      ),
      child: Column(
        children: [
          SizedBox(height: 30.w),
          _buildTitleRow().baseMarginHorizontal,
          // TabMembershipPage(
          //   bgColor: Styles.color.whithBg,
          //   height: 0.65.sh,
          // ),
        ],
      ),
    );
  }
}
