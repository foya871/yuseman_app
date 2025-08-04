import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/components/popup/dialog/abstract_dialog.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/theme/color.dart';

class SigninRuleDialog extends AbstractDialog {
  SigninRuleDialog()
      : super(
            backgroundColor: COLOR.white,
            borderRadius: Styles.borderRadius.all(10.w));

  Widget _buildTitle() => Text(
        '签到规则',
        style: TextStyle(
            color: COLOR.black, fontSize: 18.w, fontWeight: FontWeight.w600),
      );

  Widget _buildRules() {
    final rules = [
      '1. 签到积分在 福利 兑换领取',
      '2. 签到AI去衣、换脸 自动领取，在AI制作页面查看',
      '3. 签到获得的会员自动到账',
      '4. 签到领取的金币 自动到账',
      '5. 签到领取金币观影券 自动到账',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: rules
          .map(
            (e) => Text(
              e,
              style: TextStyle(color: COLOR.color_666666, fontSize: 15.w),
            ).paddingBottom(4.w),
          )
          .toList(),
    );
  }

  Widget _buildBtn() => EasyButton(
        '知道了',
        width: 117.w,
        height: 37.w,
        borderRadius: Styles.borderRadius.all(20.w),
        borderColor: COLOR.black,
        textStyle: TextStyle(color: COLOR.black, fontSize: 18.w),
        onTap: Get.back,
      );

  @override
  Widget build() => Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(),
            _buildRules(),
            10.verticalSpaceFromWidth,
            _buildBtn(),
          ],
        ),
      ).baseMarginHorizontal;
}
