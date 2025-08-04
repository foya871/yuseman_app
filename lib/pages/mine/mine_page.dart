import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/common_image_title_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/assets/assets.dart';
import 'package:yuseman_app/components/ad_banner/insert_ad.dart';
import 'package:yuseman_app/components/app_bg_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/enum.dart';

import 'package:yuseman_app/utils/utils.dart';
import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F5F5F5,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 顶部 个人信息 会员状态
            _buildAppBarView(), 10.verticalSpace,

            _buildBodyView().marginHorizontal(15.w),
          ],
        ),
      ),
    );
  }

  Widget _buildBodyView() {
    return Column(
      children: [
        ///会员中心、金币余额
        _buildVipAndWallet(), 10.verticalSpace,

        ///AI
        _buildAiView(), 10.verticalSpace,

        ///分享、我的购买、我的收藏、浏览记录
        _buidlFunctionViewUp(), 10.verticalSpace,

        ///广告位
        Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
          child: InsertAd(
            adress: AdPlaceNameEnum.DETAILS_PAGE,
            width: 345.w,
            height: 90.w,
          ),
        ),
        10.verticalSpace,

        ///我的帖子、账号凭证、等等
        _buidlFunctionViewDown(), 80.verticalSpace,
      ],
    );
  }

  _buildAppBarView() {
    return AppBar(
      backgroundColor: COLOR.transparent,
      shadowColor: COLOR.transparent,
      automaticallyImplyLeading: false,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: COLOR.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      actions: [
        IconButton(
          onPressed: () => controller.onClick("消息中心"),
          icon: ImageView(
            AppImagePath.mine_message,
            width: 22.w,
            height: 22.w,
          ),
        ),
        IconButton(
          onPressed: () => controller.onClick("设置"),
          icon: ImageView(
            AppImagePath.mine_settings,
            width: 22.w,
            height: 22.w,
          ),
        ),
        SizedBox(width: 7.w),
      ],
      flexibleSpace: Container(
        height: 217.w,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.mine_head_bg),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            _buildUserProfile(),
            Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.bottomRight,
                      padding: EdgeInsets.only(right: 40.w),
                      child: ImageView(
                        AppImagePath.mine_start,
                        width: 48.w,
                        height: 33.w,
                      ),
                    ),
                    _buildVipView(),
                  ],
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfile() {
    return Container(
      width: double.infinity,
      height: 90.w,
      padding: EdgeInsets.only(left: 15.w),
      margin: EdgeInsets.only(top: 30.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //头像
          Container(
            width: 90.w,
            height: 90.w,
            decoration: const BoxDecoration(
              color: COLOR.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Obx(() => ImageView(
                  controller.userService.user.logo ?? "",
                  width: 89.w,
                  height: 89.w,
                  defaultPlace: Assets.avatarplaceholer,
                  borderRadius: BorderRadius.circular(45.w),
                )),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Obx(() => TextView(
                        '${controller.userService.user.nickName}',
                        textColor: COLOR.color_333333,
                        textSize: 18.w,
                        fontWeight: FontWeight.w600,
                      )),
                ],
              ),
              Obx(() => TextView(
                    'ID：${controller.userService.user.userId}',
                    textColor: COLOR.color_8e8e93,
                    textSize: 12.w,
                  )),
              Row(
                children: [
                  Row(
                    children: [
                      Obx(() => TextView(
                            Utils.numFmt(controller.userService.user.ua ?? 0),
                            textColor: COLOR.black,
                            textSize: 14.w,
                          )),
                      2.horizontalSpace,
                      TextView(
                        "关注",
                        textColor: COLOR.color_8e8e93,
                        textSize: 12.w,
                      ),
                    ],
                  ).onOpaqueTap(() => controller.onClick('关注')),
                  15.horizontalSpace,
                  Row(
                    children: [
                      Obx(() => TextView(
                            Utils.numFmt(controller.userService.user.bu ?? 0),
                            textColor: COLOR.black,
                            textSize: 14.w,
                          )),
                      2.horizontalSpace,
                      TextView(
                        "粉丝",
                        textColor: COLOR.color_8e8e93,
                        textSize: 12.w,
                      ),
                    ],
                  ).onOpaqueTap(() => controller.onClick('粉丝')),
                ],
              ),
            ],
          ).paddingLeft(10.w),
          const Spacer(),
          Obx(() => controller.userService.user.account == null ||
                  controller.userService.user.account.toString().trim() == "" ||
                  controller.userService.user.account
                          .toString()
                          .trim()
                          .toLowerCase() ==
                      "null"
              ? GestureDetector(
                  onTap: () => controller.onClick("登录"),
                  child: ImageView(
                    AppImagePath.mine_login,
                    width: 60.w,
                    height: 30.w,
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }

  Widget _buildVipView() {
    return Obx(() => AppBgView(
          height: 37.w,
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          imagePath: controller.userService.isVIP
              ? AppImagePath.mine_vip_opened
              : AppImagePath.mine_vip_open_not,
          child: Row(
            children: [
              15.horizontalSpace,
              Expanded(
                child: controller.userService.isVIP
                    ? TextView(
                        "${controller.userService.user.expiredVip.toString().substring(0, 10)}到期",
                        textColor: COLOR.color_c5a01a,
                        textSize: 13.w,
                      )
                    : TextView(
                        "开通VIP畅游二次元性世界",
                        textColor: COLOR.color_311f00,
                        textSize: 13.w,
                      ),
              ),
              AppBgView(
                width: 74.w,
                height: 26.w,
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 4.w),
                radius: 13.w,
                imagePath: controller.userService.isVIP
                    ? AppImagePath.mine_go_up
                    : AppImagePath.mine_go_opened,
              ),
              10.horizontalSpace,
            ],
          ),
          onTap: () {
            controller.onClick("会员中心");
          },
        ));
  }

  _buildVipAndWallet() {
    return Row(
      children: [
        Expanded(
            child: ImageView(
          AppImagePath.mine_vip_center_btn,
          height: 55.w,
          fit: BoxFit.fill,
        ).onOpaqueTap(() {
          controller.onClick("会员中心");
        })),
        10.horizontalSpace,
        Expanded(
            child: ImageView(
          AppImagePath.mine_wallet_btn,
          height: 55.w,
          fit: BoxFit.fill,
        ).onOpaqueTap(() {
          controller.onClick("我的账户");
        })),
      ],
    );
  }

  _buildAiView() {
    return Obx(() => AppBgView(
          height: 50.w,
          imagePath: AppImagePath.mine_ai_bg,
          alignment: Alignment.centerRight,
          padding: EdgeInsets.only(right: 15.w),
          text: "剩余AI去衣/换脸次数：${controller.userService.user.aiNum ?? 0}",
          textSize: 12.w,
          textColor: COLOR.color_1a1d29,
          onTap: () {
            controller.onClick("Ai");
          },
        ));
  }

  Widget _buidlFunctionViewUp() {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.functionUp.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return _buildItemFunctionViewUp(controller.functionUp[index]);
        },
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
        ),
      ),
    );
  }

  _buildItemFunctionViewUp(CommonImageTitleModel model) {
    return GestureDetector(
      onTap: () => controller.onClick(model.title ?? ""),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            model.imagePath ?? "",
            width: 40.w,
            height: 40.w,
          ),
          SizedBox(height: 5.w),
          TextView(
            model.title ?? "",
            textColor: COLOR.themColor,
            textSize: 12.w,
          ),
        ],
      ),
    );
  }

  Widget _buidlFunctionViewDown() {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.functionDown.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return _buildItemFunctionViewDown(controller.functionDown[index]);
        },
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
        ),
      ),
    );
  }

  _buildItemFunctionViewDown(CommonImageTitleModel model) {
    return GestureDetector(
      onTap: () => controller.onClick(model.title ?? ""),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            model.imagePath ?? "",
            width: 22.w,
            height: 22.w,
          ),
          SizedBox(height: 5.w),
          TextView(
            model.title ?? "",
            textColor: COLOR.themColor,
            textSize: 12.w,
          ),
        ],
      ),
    );
  }
}
