import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/text_field_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/theme/color.dart';
import 'register_login_page_controller.dart';

class RegisterLoginPage extends GetView<RegisterLoginPageController> {
  const RegisterLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      appBar: AppBarView(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        titleFontSize: 18.w,
        titleWidget: const TextView('登录/注册', textColor: Colors.white),
        iconTheme: const IconThemeData(color: COLOR.white),
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 130.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.img_register_login_bg),
          fit: BoxFit.fill,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 100.w),
            Align(
              alignment: Alignment.centerLeft,
              child: TextView(
                "用户名",
                textColor: Colors.white,
                textSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5.w),
            Container(
              width: double.infinity,
              height: 45.w,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(5.w),
                border: Border.all(color: Colors.white, width: 1.w),
              ),
              child: TextFieldView(
                controller: controller.accountTextEditingController,
                hintText: "请输入最少6位数账号",
                textColor: COLOR.white,
                fontSize: 13.w,
                isFilled: true,
                inputType: TextInputType.emailAddress,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(controller.accountRegExp),
                ],
                fillColor: COLOR.translucent_50,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.w),
                    borderSide: BorderSide.none),
                contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
            ),
            SizedBox(height: 15.w),
            Align(
              alignment: Alignment.centerLeft,
              child: TextView(
                "密码",
                textColor: Colors.white,
                textSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5.w),
            Container(
              width: double.infinity,
              height: 40.w,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(5.w),
                  border: Border.all(color: Colors.white, width: 1.w)),
              child: TextFieldView(
                controller: controller.passwordTextEditingController,
                obscureText: true,
                hintText: "请输入密码 最少6位字符",
                textColor: COLOR.white,
                fontSize: 13.w,
                inputType: TextInputType.visiblePassword,
                isFilled: true,
                maxLines: 1,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(controller.passwordRegExp),
                ],
                fillColor: COLOR.translucent_46,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.w),
                    borderSide: BorderSide.none),
                contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
            ),
            SizedBox(height: 48.w),
            _buildRegisterLoginView(),
          ],
        ),
      ),
    );
  }

  _buildRegisterLoginView() {
    return Column(
      children: [
        InkWell(
          onTap: () => controller.login(),
          child: Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: 40.w,
            decoration: BoxDecoration(
              color: COLOR.color_ffe585,
              borderRadius: BorderRadius.circular(20.w),
            ),
            child: TextView(
              "登录",
              textSize: 16.w,
              textColor: COLOR.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: 25.w),
        InkWell(
          onTap: () => controller.register(),
          child: Container(
            width: double.infinity,
            height: 40.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.w),
              border: Border.all(
                width: 1.w,
                color: COLOR.color_ffe585,
              ),
            ),
            alignment: Alignment.center,
            child: TextView(
              "注册",
              textSize: 16.w,
              textColor: COLOR.color_ffe585,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
