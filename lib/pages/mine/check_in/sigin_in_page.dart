import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/mine/check_in/check_in_page_controller.dart';
import 'package:yuseman_app/pages/mine/check_in/common/signin_rule_dialog.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/theme/color.dart';

class SignInPage extends GetView<CheckInPageController> {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBarView(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidget: IconButton(
            onPressed: () => Get.back(),
            icon: Image.asset(
              AppImagePath.img_signin_back,
              width: 27.w,
              height: 27.w,
            )),
        actions: [
          Flex(
            direction: Axis.horizontal,
            children: [
              Image.asset(
                AppImagePath.img_signin_exchange_core,
                width: 72.w,
                height: 27.w,
              ).onTap(() => Get.toNamed(Routes.mine_exchange_records)),
              SizedBox(width: 5.w),
              Image.asset(
                AppImagePath.img_signin_rule,
                width: 72.w,
                height: 27.w,
              ).onTap(() => SigninRuleDialog().show()),
            ],
          ),
        ],
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 15.w),
      child: Column(
        children: [
          Stack(
            children: [
              Image.asset(
                AppImagePath.img_signin_bg,
                width: double.infinity,
                height: 559.w,
              ),
              Positioned(
                bottom: 0.w,
                left: 0.w,
                right: 0.w,
                child: Obx(
                  () => Align(
                    alignment: Alignment.center,
                    child: Image.asset(
                        controller.userSignInfo.value.todaySignIn == true
                            ? AppImagePath.img_signin_yes
                            : AppImagePath.img_signin_no,
                        width: 300.w,
                        height: 40.w),
                  ).onTap(() => controller.onClick("立即签到")),
                ),
              ),
            ],
          ),
          Obx(
            () => GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisSpacing: 5.w,
                crossAxisSpacing: 5.w,
                childAspectRatio: 65 / 65,
              ),
              itemBuilder: (_, index) {
                return _prizeItemView(index);
              },
              itemCount: controller.showAll.value == true
                  ? controller.userDailySignInfo.isNotEmpty
                      ? controller.userDailySignInfo.length
                      : 0
                  : 10,
            ),
          ),
          Obx(
            () => Center(
              child: Image.asset(
                  controller.showAll.value == true
                      ? AppImagePath.img_prize_showall_yes
                      : AppImagePath.img_prize_showall_no,
                  width: 39.w,
                  height: 16.w),
            ).onTap(() => controller.showAll.value = !controller.showAll.value),
          ),
          SizedBox(height: 13.w),
          Obx(
            () => Flex(
              direction: Axis.horizontal,
              children: [
                SizedBox(width: 15.w),
                Image.asset(AppImagePath.img_check_core_bg,
                    width: 14.w, height: 14.w),
                SizedBox(width: 5.w),
                TextView("我的积分：${controller.userSignInfo.value.integral}",
                    textColor: Colors.black, textSize: 15.w),
                const Expanded(
                  child: SizedBox(),
                ),
                Image.asset(AppImagePath.img_sign_today_bg,
                    width: 14.w, height: 14.w),
                SizedBox(width: 5.w),
                TextView("已签到：${controller.userSignInfo.value.totalSignCount}天",
                    textColor: Colors.black, textSize: 15.w),
                SizedBox(width: 15.w),
              ],
            ),
          ),
          SizedBox(height: 5.w),
          Container(
            width: double.infinity,
            height: 38.w,
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.img_checkin_title_bg),
                fit: BoxFit.cover,
              ),
            ),
            child: Flex(
              direction: Axis.horizontal,
              children: [
                _titleItemView(0),
                _titleItemView(1),
                _titleItemView(2),
              ],
            ),
          ),
          Obx(
            () => Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              padding: EdgeInsets.symmetric(vertical: 20.w),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(5),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(5),
                ),
                border: Border.all(width: 1.w, color: Colors.black),
              ),
              child: ListView.separated(
                  padding: EdgeInsets.only(top: 0.w, right: 12.w),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    if ((controller.isSelect.value == 0 &&
                            controller.singleTasks.isNotEmpty) ||
                        (controller.isSelect.value == 1 &&
                            controller.dailyTasks.isNotEmpty) ||
                        (controller.isSelect.value == 2 &&
                            controller.integralPrizes.isNotEmpty)) {
                      return _taskItemView(index);
                    }
                    return const NoData().marginOnly(top: 20.w);
                  },
                  separatorBuilder: (_, __) => SizedBox(height: 15.w),
                  itemCount: controller.isSelect.value == 0
                      ? controller.singleTasks.length
                      : controller.isSelect.value == 1
                          ? controller.dailyTasks.length
                          : controller.integralPrizes.length),
            ),
          ),
        ],
      ),
    );
  }

  _prizeItemView(int index) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(controller.getPrizeBg(index)),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (controller.getPrizeImage(index).isNotEmpty)
              Image.asset(
                controller.getPrizeImage(index),
                fit: BoxFit.fitWidth,
                height: 30.w,
              ),
            SizedBox(height: 10.w),
            Align(
              alignment: Alignment.bottomCenter,
              child: TextView(
                controller.getPrizeName(index),
                textColor: Colors.black,
                textSize: 12.w,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _titleItemView(int index) {
    return Obx(
      () => Expanded(
        child: Center(
          child: Image.asset(
              controller.isSelect.value == index
                  ? controller.checkinTitleYes[index]
                  : controller.checkinTitleNo[index],
              width: 67.w,
              height: 22.w),
        ).onTap(() => controller.isSelect.value = index),
      ),
    );
  }

  _taskItemView(int index) {
    return Obx(
      () => Flex(
        direction: Axis.horizontal,
        children: [
          Image.asset(AppImagePath.img_task_tip, width: 9.w, height: 12.w),
          SizedBox(width: 10.w),
          if (controller.getImage(index).isNotEmpty)
            Image.asset(controller.getImage(index), width: 21.w, height: 21.w)
                .marginRight(5.w),
          TextView(controller.getTitle(index) ?? "",
              textSize: 15.w, textColor: Colors.black),
          const Expanded(child: SizedBox()),
          Container(
            width: 65.w,
            height: 23.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: controller.getImageBgStatu(index) == true
                  ? COLOR.color_a2fd77
                  : Colors.white,
              borderRadius: BorderRadius.circular(11.w),
              border: Border.all(width: 1.w, color: Colors.black),
            ),
            child: TextView(controller.getCore(index),
                textSize: 12.w, textColor: Colors.black),
          ),
        ],
      ).onTap(() => controller.onclickReceiveExchange(index)),
    );
  }
}
