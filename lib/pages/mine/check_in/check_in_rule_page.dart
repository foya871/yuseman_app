import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/check_in/user_signin_info_model.dart';
import 'package:yuseman_app/pages/mine/check_in/check_in_page_controller.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/theme/color.dart';

class CheckInRulePage extends GetView<CheckInPageController> {
  const CheckInRulePage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getUserSignInRules();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AppBarView(
        backgroundColor: Colors.white,
        titleWidget: TextView('签到规则', textColor: Colors.black),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.w),
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Obx(
              () => ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (_, index) {
                    return _checkInRuleItem(
                        controller.userSignInRules.value[index]);
                  },
                  // separatorBuilder: (_, __) => SizedBox(height: 10.w),
                  itemCount: controller.userSignInRules.value.length),
            ),
            Container(
              margin: EdgeInsets.only(top: 20.w),
              alignment: Alignment.topLeft,
              width: double.infinity,
              height: 200.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    '温馨提示',
                    textSize: 14.w,
                    textColor: COLOR.color_1a1d29,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 3.w),
                  TextView('1.需要每天连续签到，若未连续签到则重新从第一天开始',
                      textSize: 14.w,
                      textColor: COLOR.color_1a1d29,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.start),
                  SizedBox(height: 3.w),
                  TextView('2.连续签到可获得，额外积分奖励',
                      textSize: 14.w,
                      textColor: COLOR.color_1a1d29,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.start),
                  SizedBox(height: 3.w),
                  TextView('3.积分可兑换各类产品（VIP体验卡、AI去衣换脸、观影卷、金币）',
                      textSize: 14.w,
                      textColor: COLOR.color_1a1d29,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.start),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _checkInRuleItem(UserSigninInfoModel model) {
    return Container(
      margin: EdgeInsets.only(top: 10.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      width: double.infinity,
      height: 50.w,
      decoration: BoxDecoration(
        color: COLOR.color_f5f5f5,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: Flex(
        direction: Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: Container(
              alignment: Alignment.centerLeft,
              child: TextView(
                '签到}天',
                textColor: Colors.black,
                textSize: 14.w,
              ),
            ),
          ),
          TextView('+${model.integral}积分',
              textSize: 14.w, textColor: COLOR.color_ff813e),
        ],
      ),
    );
  }
}
