import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/app_bg_view.dart';
import 'membership_center_page_controller.dart';

class MembershipCenterPage extends GetView<MembershipCenterPageController> {
  final bool hideAppBar;

  const MembershipCenterPage({super.key, this.hideAppBar = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F5F5F5,
      body: Column(
        children: [
          Expanded(child: _buildBodyView()),
          _buildBuyView(),
        ],
      ),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildAppBarView(),
          ImageView(
            AppImagePath.vip_hint_bg,
            width: double.infinity,
            height: 18.w,
            fit: BoxFit.fitHeight,
          ),
          10.verticalSpace,
          Obx(() => ImageView(
                controller.getVipCardDesc(
                    controller.currentVipCard.value.cardType ?? 0,
                    controller.currentVipCard.value.isActivity ?? false),
                width: double.infinity,
                fit: BoxFit.fill,
              ).paddingHorizontal(15.w)),
          15.verticalSpace,
        ],
      ),
    );
  }

  _buildAppBarView() {
    return AppBar(
      backgroundColor: COLOR.transparent,
      foregroundColor: COLOR.transparent,
      shadowColor: COLOR.transparent,
      centerTitle: true,
      automaticallyImplyLeading: hideAppBar,
      iconTheme: const IconThemeData(color: COLOR.white),
      title: TextView(
        hideAppBar ? "会员中心" : "",
        textSize: 18.w,
        textColor: COLOR.white,
      ),
      flexibleSpace: Obx(() => AppBgView(
            height: 340.w,
            imagePath: controller.getVipCardBg(
                controller.currentVipCard.value.cardType ?? 0,
                controller.currentVipCard.value.isActivity ?? false),
            fit: BoxFit.fill,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildVipCardView(),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ImageView(
                      AppImagePath.vip_id_icon,
                      width: 15.w,
                      height: 15.w,
                    ),
                    3.verticalSpace,
                    TextView("您当前的VIP等级是 ",
                        textColor: COLOR.white, textSize: 13.w),
                    TextView("• 游客 •",
                        textColor: COLOR.color_fdba54, textSize: 13.w),
                  ],
                ),
                40.verticalSpace
              ],
            ),
          )),
    );
  }

  _buildVipCardView() {
    return Align(
      alignment: Alignment.center,
      child: CarouselSlider(
        options: CarouselOptions(
            autoPlay: false,
            height: 200.w,
            viewportFraction: 0.75,
            enlargeCenterPage: true,
            enlargeStrategy: CenterPageEnlargeStrategy.scale,
            pageSnapping: true,
            enableInfiniteScroll: true,
            initialPage: 0,
            onPageChanged: (index, reason) {
              controller.currentVipCard.value = controller.list[index];
              controller.currentIndex.value = index;
            }),
        items: controller.list.map((item) {
          return Image.asset(
            controller.getVipCardType(
                item.cardType ?? 0, item.isActivity ?? false),
            height: 200.w,
            fit: BoxFit.contain,
          );
        }).toList(),
      ),
    );
  }

  _buildBuyView() {
    return SizedBox(
      height: 80.w,
      child: Stack(
        children: [
          Column(
            children: [
              AppBgView(
                height: 20.w,
                backgroundColor: COLOR.color_f5f5f5,
              ),
              AppBgView(
                  height: 60.w,
                  backgroundColor: COLOR.white,
                  padding: EdgeInsets.symmetric(horizontal: 60.w),
                  child: Obx(() => AppBgView(
                        height: 37.w,
                        backgroundColor: COLOR.color_ffe585,
                        radius: 19.w,
                        text:
                            "¥${controller.currentVipCard.value.disPrice?.toInt() ?? 0} 立即开通",
                        textColor: COLOR.color_1a1d29,
                        textSize: 15.w,
                        onTap: () {
                          controller.startPay();
                        },
                      ))),
            ],
          ),
          Obx(() => (controller.currentVipCard.value.expiredTime ?? 0) > 1000
              ? AppBgView(
                  height: 31.w,
                  imagePath: AppImagePath.mine_vip_limited_bg,
                  padding:
                      EdgeInsets.only(left: 10.w, right: 10.w, bottom: 5.w),
                  text:
                      "新人限免 ${controller.countdowns[controller.currentIndex.value]}",
                  textColor: COLOR.white,
                  textSize: 12.w,
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }
}
