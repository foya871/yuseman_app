import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/mine/gold_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';

import 'my_account_page_controller.dart';

class MyAccountPage extends GetView<MyAccountPageController> {
  const MyAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Column(
            children: [
              ImageView(
                AppImagePath.mine_wallet_bg,
                width: double.infinity,
                height: 300.w,
                fit: BoxFit.cover,
              ),
              Expanded(
                  child: Container(
                color: COLOR.white,
              )),
            ],
          ),
          //AppBar、余额、一半的金币
          _buidlHeadView(),
          Positioned(
            bottom: 20.w,
            left: 0,
            right: 0,
            child: Container(
              height: 40.w,
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                color: COLOR.color_1a1d29,
                borderRadius: BorderRadius.circular(20.w),
              ),
              alignment: Alignment.center,
              child: TextView(
                "立即支付",
                textColor: COLOR.white,
                textSize: 15.w,
              ),
            ).onTap(() {
              controller.startPay();
            }),
          )
        ],
      ),
    );
  }

  Widget _buidlHeadView() {
    return Column(
      children: [
        AppBarView(
          backgroundColor: COLOR.transparent,
          shadowColor: COLOR.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: COLOR.transparent,
            statusBarIconBrightness: Brightness.dark,
          ),
          titleText: "钱包",
          titleFontSize: 18.w,
          titleTextColor: COLOR.black,
          iconTheme: const IconThemeData(color: COLOR.black),
          actions: [
            IconButton(
              onPressed: () {
                Get.toNamed(Routes.mine_income);
              },
              icon: TextView(
                "收益",
                textSize: 15.w,
                textColor: COLOR.black,
              ),
            ),
            SizedBox(width: 7.w),
          ],
        ),
        SizedBox(height: 10.w),
        //余额
        Container(
          width: double.infinity,
          height: 50.w,
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AppImagePath.mine_wallet_balance,
              ),
              fit: BoxFit.fill,
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 10.w),
              Expanded(
                child: TextView(
                  "当前金币余额：${controller.userService.assets.gold ?? 0}",
                  textColor: COLOR.white,
                  textSize: 15.w,
                  textAlign: TextAlign.left,
                ),
              ),
              Container(
                width: 74.w,
                height: 26.w,
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 4.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13.w),
                  border: Border.all(color: COLOR.color_fbcb60),
                ),
                alignment: Alignment.center,
                child: TextView(
                  "充值记录",
                  textSize: 12.w,
                  textColor: COLOR.color_fbcb60,
                ),
              ).onTap(() {
                Get.toNamed(Routes.mine_recharge_record);
              }),
              SizedBox(width: 10.w),
            ],
          ),
        ),
        SizedBox(height: 15.w),
        _buidlGoldView(),
      ],
    );
  }

  Widget _buidlGoldView() {
    return Obx(() => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.list.length,
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          itemBuilder: (context, index) {
            return Obx(() => _buildItemFunctionViewDown(
                  controller.list[index],
                  controller.currentGold.value == controller.list[index],
                ));
          },
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 15.w,
            childAspectRatio: 108.w / 143.w,
          ),
        ));
  }

  _buildItemFunctionViewDown(GoldModel model, bool isSelected) {
    return GestureDetector(
      onTap: () {
        controller.currentGold.value = model;
      },
      child: Container(
        height: 143.w,
        decoration: BoxDecoration(
          color: isSelected ? COLOR.color_3b2810 : COLOR.white,
          border: Border.all(color: COLOR.color_fbcb60, width: 1.w),
          borderRadius: BorderRadius.circular(18.w),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ImageView(
                    AppImagePath.mine_wallet_gold,
                    width: 55.w,
                    height: 45.w,
                  ),
                  SizedBox(height: 5.w),
                  TextView(
                    "${model.name}",
                    textSize: 16.w,
                    textColor: COLOR.color_3b2810,
                  ),
                  SizedBox(height: 5.w),
                  TextView(
                    "¥${model.price?.toInt() ?? 0}",
                    textSize: 14.w,
                    textColor:
                        isSelected ? COLOR.color_fbcb60 : COLOR.color_3b2810,
                  ),
                ],
              ),
            ),
            Container(
              height: 25.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: COLOR.color_fbcb60,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10.w),
                  bottomRight: Radius.circular(10.w),
                ),
              ),
              child: TextView(
                "加赠${model.freeGoldNum ?? 0}",
                textSize: 14.w,
                textColor: COLOR.color_3b2810,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
