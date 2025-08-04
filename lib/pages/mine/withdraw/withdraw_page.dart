import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/utils/extension.dart';

import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/amount_text_input_formatter.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'withdraw_page_controller.dart';

class WithdrawPage extends GetView<WithdrawPageController> {
  const WithdrawPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        backgroundColor: COLOR.white,
        titleText: "提现",
        actions: [
          TextButton(
            onPressed: () {
              Get.toNamed(Routes.mine_withdraw_records);
            },
            child: TextView(
              "提现记录",
              textSize: 15.w,
              textColor: COLOR.black,
            ),
          ),
          SizedBox(width: 7.w),
        ],
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.w),
            TextView(
              "提现金额",
              textColor: COLOR.black,
              textSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 5.w),
            Container(
              height: 40.w,
              decoration: BoxDecoration(
                color: COLOR.color_F5F5F5,
                borderRadius: BorderRadius.circular(5.w),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                children: [
                  TextView(
                    "¥",
                    textColor: COLOR.black,
                    textSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: 5.w),
                  Expanded(
                    child: _textFieldView(
                        controller: controller.amountTextEditingController,
                        hintText: "0",
                        inputType: const TextInputType.numberWithOptions(
                            decimal: true),
                        inputFormatters: [
                          AmountTextInputFormatter(
                            maxIntegerLength: 20,
                            maxDecimalLength: 2,
                          ),
                        ]),
                  ),
                  TextView(
                    "全部提现",
                    textColor: COLOR.color_ff813e,
                    textSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ).onTap(() {
                    if (controller.withdrawType == 1) {
                      controller.amountTextEditingController.text =
                          (controller.userService.assets.bala ?? 0).toString();
                    } else {
                      controller.amountTextEditingController.text =
                          (controller.userService.assets.gold ?? 0).toString();
                    }
                  }),
                ],
              ),
            ),
            SizedBox(height: 5.w),
            //余额
            Row(
              children: [
                SizedBox(width: 10.w),
                TextView(
                  controller.withdrawType == 1 ? "余额：" : "金币余额：",
                  textColor: COLOR.color_b0b0b0,
                  textSize: 15.w,
                  fontWeight: FontWeight.w500,
                ),
                Obx(() => TextView(
                      controller.withdrawType == 1
                          ? "${controller.userService.assets.bala ?? 0}"
                          : "${controller.userService.assets.gold ?? 0}",
                      textColor: COLOR.black,
                      textSize: 15.w,
                      fontWeight: FontWeight.w500,
                    )),
              ],
            ),
            SizedBox(height: 20.w),
            TextView(
              "持卡人姓名",
              textColor: COLOR.black,
              textSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 5.w),
            Container(
              height: 40.w,
              decoration: BoxDecoration(
                color: COLOR.color_F5F5F5,
                borderRadius: BorderRadius.circular(5.w),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              alignment: Alignment.centerLeft,
              child: _textFieldView(
                  controller: controller.nameTextEditingController,
                  hintText: "请输入持卡人姓名"),
            ),
            SizedBox(height: 20.w),
            TextView(
              "银行卡账号",
              textColor: COLOR.black,
              textSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 5.w),
            Container(
              height: 40.w,
              decoration: BoxDecoration(
                color: COLOR.color_F5F5F5,
                borderRadius: BorderRadius.circular(5.w),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              alignment: Alignment.centerLeft,
              child: _textFieldView(
                  controller: controller.accountTextEditingController,
                  hintText: "请输入银行卡账号",
                  inputType: const TextInputType.numberWithOptions(),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                  ]),
            ),
            SizedBox(height: 20.w),
            Obx(() => TextView(
                  "规则说明：\n"
                  "1:每次提现金额最低${controller.withdrawConfig.value.minQuota ?? 300}起，只可提现100的倍数；\n"
                  "2:提现收取"
                  "${100 * (controller.withdrawType == 1 ? controller.withdrawConfig.value.balaRate ?? 0.1 : controller.withdrawConfig.value.goldRate ?? 0.1)}%手续费，"
                  "如提100元则扣除余额${100 + (100 * (controller.withdrawType == 1 ? controller.withdrawConfig.value.balaRate ?? 0.1 : controller.withdrawConfig.value.goldRate ?? 0.1))}元，实际到账100元；\n"
                  "3:仅支持银行卡提现，收款账户卡号和姓名必须一致，到账时间24小时内。",
                  textColor: COLOR.color_a0a0a0,
                  textAlign: TextAlign.start,
                )),
            // const Expanded(child: SizedBox()),
            SizedBox(height: 200.w),
            Container(
              height: 40.w,
              decoration: BoxDecoration(
                color: COLOR.color_ff813e,
                borderRadius: BorderRadius.circular(20.w),
              ),
              alignment: Alignment.center,
              child: TextView(
                "立即提现",
                textColor: COLOR.white,
                textSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ).onTap(() {
              controller.applyWithdrawal();
            }),
            SizedBox(height: 20.w),
          ],
        ),
      ),
    );
  }

  _textFieldView({
    TextEditingController? controller,
    String? hintText,
    TextInputType? inputType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextField(
      controller: controller,
      style: TextStyle(
        color: COLOR.black,
        fontSize: 14.w,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: COLOR.color_a0a0a0,
          fontSize: 14.w,
        ),
        isCollapsed: true,
        border: const OutlineInputBorder(
          borderSide: BorderSide.none,
        ),
      ),
      keyboardType: inputType,
      inputFormatters: inputFormatters,
    );
  }
}
