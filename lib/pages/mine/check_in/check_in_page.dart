import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/assets/assets.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'check_in_page_controller.dart';

class CheckInPage extends GetView<CheckInPageController> {
  const CheckInPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getUserSignInfo();
    controller.getQueryMissionTaskInfo(hide: false);
    return Scaffold(
      backgroundColor: COLOR.hexColor('#1a1d29'),
      appBar: AppBarView(
        backgroundColor: COLOR.hexColor('#1a1d29'),
        shadowColor: COLOR.hexColor('#1a1d29'),
        titleWidget: const TextView('签到', textColor: Colors.white),
        iconTheme: const IconThemeData(color: COLOR.white),
        actions: [
          InkWell(
            onTap: () => controller.onClick("签到规则"),
            child: TextView(
              '签到规则',
              textColor: Colors.white,
              textSize: 15.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 15.w),
        ],
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return Container(
      margin: EdgeInsets.only(top: 20.w),
      width: double.infinity,
      color: COLOR.hexColor('#1a1d29'),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 55.w,
            child: Flex(
              direction: Axis.horizontal,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 15.w),
                Container(
                  padding: EdgeInsets.all(1.w),
                  width: 55.w,
                  height: 55.w,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: ImageView(
                    controller.userService.user.logo ?? "",
                    width: 55.w,
                    height: 55.w,
                    fit: BoxFit.cover,
                    defaultPlace: Assets.avatarplaceholer,
                    borderRadius: BorderRadius.circular(55.w),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    children: [
                      Flex(
                        direction: Axis.horizontal,
                        children: [
                          TextView(
                            "已连续签到",
                            textColor: Colors.white,
                            textSize: 15.w,
                            fontWeight: FontWeight.w600,
                          ),
                          Obx(
                            () => TextView(
                              "${controller.userSignInfo.value.signCount}",
                              textColor: COLOR.color_ff813e,
                              textSize: 15.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextView(
                            "天",
                            textColor: Colors.white,
                            textSize: 15.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      Flex(
                        direction: Axis.horizontal,
                        children: [
                          Obx(
                            () => TextView(
                              "明日签到可获得${controller.userSignInfo.value}积分",
                              textColor: COLOR.color_8e8e93,
                              textSize: 14.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 92.w,
                  height: 40.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: Styles.borderRadius.l,
                    color: COLOR.transparent,
                    border: Border.all(width: 1.w, color: COLOR.color_ff813e),
                  ),
                  child: Obx(
                    () => TextView(
                      "积分：${controller.userSignInfo.value.integral}",
                      textColor: COLOR.color_ff813e,
                      textSize: 15.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 15.w),
              ],
            ),
          ),
          SizedBox(height: 25.w),
          Expanded(
              child: Stack(
            children: [
              Container(
                  margin: EdgeInsets.only(top: 20.w),
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.5.w),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        AppImagePath.img_check_center,
                        width: double.infinity,
                      ),
                      Expanded(
                          child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        color: Colors.white,
                      )),
                    ],
                  )),
              Column(
                children: [
                  Obx(
                    () => Container(
                      width: double.infinity,
                      height: 44.w,
                      margin: EdgeInsets.symmetric(horizontal: 37.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22.w),
                        color: controller.userSignInfo.value.todaySignIn == true
                            ? COLOR.color_e6e6e6
                            : COLOR.color_ff813e,
                      ),
                      child: InkWell(
                        onTap: () => controller.onClick("立即签到"),
                        child: TextView(
                          controller.userSignInfo.value.todaySignIn == true
                              ? "今日已签到"
                              : "立即签到",
                          textColor:
                              controller.userSignInfo.value.todaySignIn == true
                                  ? COLOR.color_9f9f9f
                                  : Colors.white,
                          textSize: 15.w,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 37.w),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15.w),
                    width: double.infinity,
                    height: 30.w,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(15.w),
                      border: Border.all(width: 1.w, color: COLOR.color_1a1d29),
                    ),
                    child: Flex(
                      direction: Axis.horizontal,
                      children: [
                        _titleItemView(controller.titles[0], 0),
                        _titleItemView(controller.titles[1], 1),
                        _titleItemView(controller.titles[2], 2),
                      ],
                    ),
                  ),
                  Obx(() => SizedBox(
                      height: controller.isSelect.value == 2 ? 10.w : 5.w)),
                  Obx(
                    () => Visibility(
                      visible: controller.isSelect.value == 2,
                      child: Container(
                          margin: EdgeInsets.only(right: 15.w),
                          width: double.infinity,
                          child: InkWell(
                            onTap: () => controller.onClick("兑换记录"),
                            child: TextView(
                              "兑换记录 >",
                              textColor: COLOR.color_36a5e9,
                              textSize: 11.w,
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.right,
                            ),
                          )),
                    ),
                  ),
                  SizedBox(height: 10.w),
                  Expanded(
                    flex: 1,
                    child: Obx(() => ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemBuilder: (_, index) {
                          if ((controller.isSelect.value == 0 &&
                                  controller.singleTasks.value.isNotEmpty) ||
                              (controller.isSelect.value == 1 &&
                                  controller.dailyTasks.value.isNotEmpty) ||
                              (controller.isSelect.value == 2 &&
                                  controller.integralPrizes.value.isNotEmpty)) {
                            return _checkInItem(index);
                          }
                          return const NoData().marginOnly(top: 100.w);
                        },
                        separatorBuilder: (_, __) => SizedBox(height: 10.w),
                        itemCount: controller.isSelect.value == 0
                            ? controller.singleTasks.value.length
                            : controller.isSelect.value == 1
                                ? controller.dailyTasks.value.length
                                : controller.integralPrizes.value.length)),
                  ),
                  SizedBox(height: 10.w),
                ],
              )
            ],
          )),
        ],
      ),
    );
  }

  _titleItemView(String title, int index) {
    return Obx(
      () => Expanded(
        flex: 1,
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 30.w,
          decoration: BoxDecoration(
            color: controller.isSelect.value == index
                ? COLOR.color_1a1d29
                : Colors.transparent,
            borderRadius: BorderRadius.circular(15.w),
          ),
          child: TextView(
            title,
            textSize: 15.w,
            textColor: controller.isSelect.value == index
                ? Colors.white
                : COLOR.color_9f9f9f,
          ),
        ).onTap(() {
          controller.isSelect.value = index;
        }),
      ),
    );
  }

  _checkInItem(int index) {
    return Obx(
      () => InkWell(
        onTap: () => controller.onclickReceiveExchange(index),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          width: double.infinity,
          height: 50.w,
          decoration: BoxDecoration(
            color: COLOR.color_f5f5f5,
            borderRadius: BorderRadius.circular(10.w),
          ),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                flex: 1,
                child: Flex(
                  direction: Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextView(
                      controller.getTitle(index) ?? "",
                      textColor: Colors.black,
                      textSize: 14.w,
                    ),
                    SizedBox(width: 10.w),
                    TextView(
                      controller.getContent(index),
                      textSize: 13.w,
                      textColor: COLOR.color_8e8e93,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.center,
                width: 75.w,
                height: 30.w,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(15.w),
                  border: Border.all(
                      width: 1.w,
                      color: controller.getImageBgStatu(index) == true
                          ? COLOR.color_ff813e
                          : COLOR.color_36a5e9),
                ),
                child: Flex(
                  direction: Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Visibility(
                      visible: controller.getImageBgStatu(index) == true,
                      child: Flex(
                        direction: Axis.horizontal,
                        children: [
                          Visibility(
                              visible: controller.isSelect.value < 2,
                              child: Image.asset(
                                AppImagePath.img_check_item_bg,
                                width: 12.w,
                                height: 12.w,
                              )),
                          SizedBox(width: 5.w),
                          TextView(
                            controller.getCore(index),
                            textSize: 14.w,
                            textColor: COLOR.color_ff813e,
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: controller.getImageBgStatu(index) == false,
                      child: TextView("已完成",
                          textSize: 14.w, textColor: COLOR.color_36a5e9),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
