import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:scan/scan.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/image_picker/easy_image_picker.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../theme/color.dart';
import 'retrieve_account_page_controller.dart';

class RetrieveScannerPage extends GetView<RetrieveAccountPageController> {
  RetrieveScannerPage({super.key});

  final _scanController = ScanController();
  AppBar _buildAppBar() => AppBar(
        title: Text(
          "扫描登陆",
          style: TextStyle(
              fontSize: Styles.fontSize.lm,
              color: COLOR.white,
              fontWeight: FontWeight.w400),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: COLOR.white),
        centerTitle: true,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.black,
      appBar: _buildAppBar(),
      body: _buildBodyView(context),
    );
  }

  _buildBodyView(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            SizedBox(
              width: 250.w, // custom wrap size
              height: 250.w,
              child: ScanView(
                controller: _scanController,
                scanAreaScale: 1,
                scanLineColor: Colors.white,
                onCapture: (data) async {
                  bool res = await controller.identifyTheQRCode(data);
                  if (!res) {
                    _scanController.resume();
                  }
                },
              ),
            ),
            Container(
              width: 250.w, // custom wrap size
              height: 250.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppImagePath.mine_retrieve_account_scanner),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ).marginOnly(top: 68.w, bottom: 32.w),
        Text(
          "对准二维码即可自动识别",
          style: kTextStyle(COLOR.white, fontsize: 15.w),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () async {
                final file = await EasyImagePicker.pickSingleImageGrant();
                if (file != null) {
                  String? data = await Scan.parse(file.path);
                  if (data != null) {
                    controller.identifyTheQRCode(data);
                  }
                }
                _scanController.resume();
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 167.5.w,
                height: 44.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    border: Border.all(width: 1.5, color: COLOR.white),
                    borderRadius: BorderRadius.circular(5.w),
                    color: COLOR.black),
                child: Text(
                  "我的相册",
                  style: TextStyle(
                      color: COLOR.white,
                      fontSize: 15.w,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),
            SizedBox(
              width: 10.w,
            ),
            GestureDetector(
              onTap: () async {
                Get.toNamed(Routes.mine_account_voucher);
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 167.5.w,
                height: 44.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    border: Border.all(width: 1.5, color: COLOR.white),
                    borderRadius: BorderRadius.circular(5.w),
                    color: COLOR.black),
                child: Text(
                  "我的凭证",
                  style: TextStyle(
                      color: COLOR.white,
                      fontSize: 15.w,
                      fontWeight: FontWeight.w500),
                ),
              ),
            )
          ],
        ).marginOnly(top: 24.w),
      ],
    ).marginOnly(left: 15.w, right: 15.w);
  }
}
