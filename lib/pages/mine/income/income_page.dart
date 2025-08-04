import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/mine/income/income_page_controller.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';

class IncomePage extends GetView<IncomePageController> {
  const IncomePage({super.key});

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
          _buidlBodyView(),
        ],
      ),
    );
  }

  Widget _buidlBodyView() {
    return Column(
      children: [
        AppBarView(
          backgroundColor: COLOR.transparent,
          shadowColor: COLOR.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: COLOR.transparent,
            statusBarIconBrightness: Brightness.dark,
          ),
          titleText: "收益",
          titleFontSize: 18.w,
          titleTextColor: COLOR.black,
          iconTheme: const IconThemeData(color: COLOR.black),
        ),
        SizedBox(height: 10.w),
        //余额
        Container(
          width: double.infinity,
          height: 50.w,
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AppImagePath.mine_iccome_bg,
              ),
              fit: BoxFit.fill,
            ),
          ),
          alignment: Alignment.centerLeft,
          child: Obx(() => TextView(
                "我的收益：${controller.userService.assets.dynamicIncome ?? 0}",
                textColor: COLOR.white,
                textSize: 15.w,
                textAlign: TextAlign.left,
              )),
        ),
        SizedBox(height: 15.w),
        //提现
        InkWell(
          onTap: () {
            Get.toWithdrawPage(withdrawType: 2);
          },
          child: ImageView(
            AppImagePath.mine_button_withdraw,
            height: 47.w,
          ),
        )
      ],
    );
  }
}
