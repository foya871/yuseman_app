import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/app_utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/text_view.dart';
import 'earn_by_sharing_page_controller.dart';

class EarnBySharingPage extends GetView<EarnBySharingPageController> {
  const EarnBySharingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Image.asset(
              AppImagePath.img_mine_share_back,
              width: 29.w,
              height: 29.w,
            )),
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _shareQRView(),
          _shareBottomView(),
        ],
      ),
    );
  }

  _shareQRView() {
    return Screenshot(
      controller: controller.screenshotController,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 378.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.img_mine_share_bg),
                fit: BoxFit.fill,
              ),
            ),
            child: Container(),
          ),
          Positioned(
            bottom: 26.w,
            right: 21.w,
            child: Obx(() => Transform.rotate(
                  angle: -0.02,
                  child: QrImageView(
                    padding: EdgeInsets.all(1.w),
                    data: controller.shareUrl.value,
                    size: 115.w,
                    backgroundColor: Colors.white,
                  ),
                )),
          ),
        ],
      ),
    );
  }

  _shareBottomView() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(left: 16.w),
            child: InkWell(
              onTap: () => controller.onClickWith(),
              child: TextView(
                '提现 >',
                textColor: COLOR.color_f1ebd5,
                textSize: 15.w,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.start,
              ),
            ),
          ),
          SizedBox(height: 10.w),
          Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: () {
                      controller.onCaptureClick(
                          Get.context!, controller.screenshotController);
                    },
                    child: Container(
                      margin: EdgeInsets.only(left: 16.w),
                      alignment: Alignment.center,
                      height: 44.w,
                      decoration: const BoxDecoration(
                        color: COLOR.color_f1ebd5,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(5),
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(5)),
                      ),
                      child: TextView(
                        '保存二维码',
                        textColor: COLOR.color_111316,
                        textSize: 15.w,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  )),
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () {
                    AppUtils.copyToClipboard(controller.shareUrl.value);
                  },
                  child: Container(
                    margin: EdgeInsets.only(left: 20.w, right: 16.w),
                    alignment: Alignment.center,
                    height: 44.w,
                    decoration: const BoxDecoration(
                      color: COLOR.color_f1ebd5,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(5),
                          bottomLeft: Radius.circular(5),
                          bottomRight: Radius.circular(5)),
                    ),
                    child: TextView(
                      '复制分享链接',
                      textColor: COLOR.color_111316,
                      textSize: 15.w,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15.w),
          Container(
            width: double.infinity,
            height: 140.w,
            decoration: BoxDecoration(
              color: COLOR.color_1a1d29,
              borderRadius: BorderRadius.circular(15.w),
            ),
            child: Obx(
              () => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flex(
                    direction: Axis.horizontal,
                    children: [
                      Expanded(
                          child: _incomeItemView('当月收益',
                              '${controller.userProxyData.value.brokerageMonth}')),
                      Expanded(
                          child: _incomeItemView('累积收益',
                              '${controller.userProxyData.value.promoteBalanceTotal}')),
                    ],
                  ),
                  SizedBox(height: 15.w),
                  Flex(
                    direction: Axis.horizontal,
                    children: [
                      Expanded(
                          child: _incomeItemView('当月推广人数',
                              '${controller.userProxyData.value.inviteUserMonthNum}')),
                      Expanded(
                          child: _incomeItemView('累积推广人数',
                              '${controller.userProxyData.value.inviteUserNum}')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 15.w),
          TextView(
            '活动规则',
            textSize: 15.w,
            textColor: Colors.white,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 3.w),
          TextView('1.在APP中，我的-分享推广中，分享推广码或推广链接给好友',
              textSize: 14.w,
              textColor: Colors.white,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start),
          SizedBox(height: 3.w),
          TextView('2.用户下载安装APP后，自动绑定推荐关系，用户开通会员，最高可返55%',
              textSize: 14.w,
              textColor: Colors.white,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start),
        ],
      ),
    );
  }

  _incomeItemView(String title, String content) {
    return Column(
      children: [
        TextView(
          title,
          textColor: Colors.white,
          textSize: 14.w,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: 5.w),
        TextView(
          content,
          textColor: Colors.white,
          textSize: 14.w,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}
