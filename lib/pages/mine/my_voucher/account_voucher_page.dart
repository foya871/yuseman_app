import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/save_screen/save_screen.dart';
import 'account_voucher_page_controller.dart';

class AccountVoucherPage extends GetView<AccountVoucherPageController> {
  const AccountVoucherPage({super.key});

  // final GlobalKey _globalKey = GlobalKey();
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: COLOR.color_1a1d29,
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      title: Text(
        "账号凭证",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 18.w,
          fontWeight: FontWeight.w400,
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_1a1d29,
      appBar: _buildAppBar(),
      body: Container(
        padding: EdgeInsets.only(left: 15.w, right: 15.w),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 78.6.h),
              alignment: Alignment.center,
              child: Column(
                children: [
                  Screenshot(
                    //生成二维码图片
                    controller: controller.screenshotController,
                    child: Container(
                      alignment: Alignment.center,
                      child: Stack(
                        children: [
                          Container(
                            alignment: Alignment.center,
                            child: Image.asset(
                              AppImagePath.mine_voucher_bg,
                              width: 270.w,
                              height: 281.8.w,
                            ),
                          ),
                          Positioned(
                            top: 26.9.w,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: 171.w,
                              height: 171.5.w,
                              alignment: Alignment.center,
                              child: QrImageView(
                                data:
                                    '${controller.storageService.deviceId}*${controller.userInfo.user.userId}',
                                version: QrVersions.auto,
                                size: 171.w,
                                backgroundColor: COLOR.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // controller.imageSaver(_globalKey);
                      Api.userAccountVoucher();
                      SaveScreen.onCaptureClick(
                          context, controller.screenshotController);
                    },
                    child: IntrinsicWidth(
                      child: Container(
                        margin: EdgeInsets.only(top: 15.1.h),
                        padding: EdgeInsets.symmetric(horizontal: 9.5.w),
                        alignment: Alignment.center,
                        height: 30.w,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.w),
                            border: Border.all(
                              color: COLOR.white,
                            )),
                        child: Text(
                          '保存二维码',
                          style: TextStyle(color: COLOR.white, fontSize: 14.w),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 19.5.h),
                  child: Text(
                    '友情提示\n1.请您保存二维码优惠，方便找回您的账号\n2.通道请保管此账号，不要轻易透漏给任何人\n3.若账号不慎丢失，可通过APP账号安全扫描取该二维码凭条登录账号',
                    style: TextStyle(color: COLOR.white, fontSize: 14.w),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 25.5.h),
                  child: Text(
                    '若保存失败，请截屏保存',
                    style: TextStyle(color: COLOR.color_36a5e9, fontSize: 14.w),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
