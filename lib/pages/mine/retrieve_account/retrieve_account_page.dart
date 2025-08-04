import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../routes/routes.dart';
import '../../../theme/color.dart';
import 'retrieve_account_page_controller.dart';

class RetrieveAccountPage extends GetView<RetrieveAccountPageController> {
  const RetrieveAccountPage({super.key});

  AppBar _buildAppBar() => AppBar(
        title: const Text("找回账号"),
        backgroundColor: COLOR.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: COLOR.black),
        centerTitle: true,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: _buildBodyView(context),
    );
  }

  _buildBodyView(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 345.w,
          height: 50.w,
          margin:
              EdgeInsets.only(top: 18.w, left: 15.w, right: 15.w, bottom: 10.w),
          padding: EdgeInsets.all(15.w),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.w),
              color: COLOR.color_f5f5f5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "扫描账号凭证找回",
                style: kTextStyle(COLOR.black, fontsize: 14.w),
              ),
              Row(
                children: [
                  SizedBox(width: 2.w),
                  Image.asset(
                    AppImagePath.icons_right_arrow,
                    width: 13.w,
                    height: 13.w,
                  )
                ],
              )
            ],
          ),
        ).onOpaqueTap(() {
          Get.toNamed(Routes.mine_retrieve_scanner);
        }),
        Container(
          width: 345.w,
          height: 50.w,
          margin: EdgeInsets.only(
            left: 15.w,
            right: 15.w,
          ),
          padding: EdgeInsets.all(15.w),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.w),
              color: COLOR.color_f5f5f5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "联系客服找回",
                style: kTextStyle(COLOR.black, fontsize: 14.w),
              ),
              Row(
                children: [
                  SizedBox(width: 2.w),
                  Image.asset(
                    AppImagePath.icons_right_arrow,
                    width: 13.w,
                    height: 13.w,
                  )
                ],
              )
            ],
          ),
        ).onOpaqueTap(() {
          kOnLineService();
        })
      ],
    );
  }
}
