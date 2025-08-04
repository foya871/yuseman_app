import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../theme/color.dart';
import 'settings_page_controller.dart';

class SettingsPage extends GetView<SettingsPageController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        backgroundColor: COLOR.white,
        shadowColor: COLOR.white,
        titleFontSize: 18.w,
        titleWidget: const TextView('设置', textColor: Colors.black),
        iconTheme: const IconThemeData(color: COLOR.black),
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(
                        Routes.mine_settings_logo,
                      );
                    },
                    behavior: HitTestBehavior.opaque,
                    child: CircleImage.network(
                      controller.userService.user.logo ?? "",
                      size: 75.w,
                    ),
                  ),
                  Positioned(
                      bottom: 0,
                      right: 0,
                      child: ImageView(
                        AppImagePath.mine_settings_photo,
                        width: 20.w,
                        height: 20.w,
                      ))
                ],
              ),
            ),
            Container(
              width: 345.w,
              height: 50.w,
              margin: EdgeInsets.only(top: 30.w),
              decoration: BoxDecoration(
                  color: COLOR.color_f5f5f5,
                  borderRadius: BorderRadius.circular(
                    10.w,
                  )),
              child: Row(
                children: [
                  Container(
                    width: 68.w,
                    padding: EdgeInsets.only(left: 15.w),
                    child: Text(
                      "昵称",
                      style:
                          TextStyle(fontSize: 14.w, color: COLOR.color_8e8e93),
                    ),
                  ),
                  Expanded(
                      child: TextField(
                    focusNode: controller.focusNode,
                    controller: controller.textEditingController,
                    keyboardType: TextInputType.text,
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 10.w, horizontal: 10.w),
                      hintText: '${controller.userService.user.nickName}',
                      hintStyle: TextStyle(
                        color: COLOR.black,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                      border: InputBorder.none,
                    ),
                  )),
                  ImageView(
                    AppImagePath.mine_settings_edit,
                    width: 14.w,
                    height: 14.w,
                  ).marginOnly(right: 15.w).onTap(() {
                    String text = controller.textEditingController.text;

                    if (text.isNotEmpty) {
                      controller.modifyNickName(text);
                    } else {
                      EasyToast.show("用户昵称不能为空");
                    }
                  })
                ],
              ),
            ),
            Text(
              "每个自然月仅能修改1次\n请勿带入任何违规信息，可能被永久封禁",
              style: TextStyle(
                  fontSize: 12.w, color: COLOR.color_ff813e, height: 1.5),
            ).marginOnly(top: 5.w, right: 15.w, left: 15.w),
            Container(
              width: 345.w,
              height: 50.w,
              decoration: BoxDecoration(
                  color: COLOR.color_f5f5f5,
                  borderRadius: BorderRadius.circular(
                    10.w,
                  )),
              child: Row(
                children: [
                  Container(
                    width: 68.w,
                    padding: EdgeInsets.only(left: 15.w),
                    child: Text(
                      "ID",
                      style:
                          TextStyle(fontSize: 14.w, color: COLOR.color_8e8e93),
                    ),
                  ),
                  Expanded(
                      child: Text("${controller.userService.user.userId}")),
                  ImageView(
                    AppImagePath.mine_settings_copy,
                    width: 14.w,
                    height: 14.w,
                  ).marginOnly(right: 15.w).onTap(() async {
                    await Clipboard.setData(ClipboardData(
                        text: "${controller.userService.user.userId}"));
                    EasyToast.show('复制成功');
                  })
                ],
              ),
            ).marginOnly(top: 15.w),
            Container(
              width: 345.w,
              height: 50.w,
              decoration: BoxDecoration(
                  color: COLOR.color_f5f5f5,
                  borderRadius: BorderRadius.circular(
                    10.w,
                  )),
              child: Obx(() => Row(
                    children: [
                      Container(
                        width: 68.w,
                        padding: EdgeInsets.only(left: 15.w),
                        child: Text(
                          "性别",
                          style: TextStyle(
                              fontSize: 14.w, color: COLOR.color_8e8e93),
                        ),
                      ),
                      Expanded(
                          child: Row(
                        children: [
                          Row(
                            children: [
                              ImageView(
                                controller.gender?.value == 2
                                    ? AppImagePath.mine_settings_on
                                    : AppImagePath.mine_settings_off,
                                width: 15.w,
                                height: 15.w,
                              ),
                              Text(
                                "男",
                                style: TextStyle(
                                    fontSize: 13.w, color: COLOR.black),
                              ).marginOnly(left: 10.w)
                            ],
                          ).onOpaqueTap(() {
                            controller.modifyGender(2);
                          }),
                          SizedBox(
                            width: 40.w,
                          ),
                          Row(
                            children: [
                              ImageView(
                                controller.gender?.value == 1
                                    ? AppImagePath.mine_settings_on
                                    : AppImagePath.mine_settings_off,
                                width: 15.w,
                                height: 15.w,
                              ),
                              Text(
                                "女",
                                style: TextStyle(
                                    fontSize: 13.w, color: COLOR.black),
                              ).marginOnly(left: 10.w)
                            ],
                          ).onOpaqueTap(() {
                            controller.modifyGender(1);
                          })
                        ],
                      )),
                    ],
                  )),
            ).marginOnly(top: 10.w),
            Container(
              width: 345.w,
              height: 50.w,
              decoration: BoxDecoration(
                  color: COLOR.color_f5f5f5,
                  borderRadius: BorderRadius.circular(
                    10.w,
                  )),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 68.w,
                    padding: EdgeInsets.only(left: 15.w),
                    child: Text(
                      "账号",
                      style:
                          TextStyle(fontSize: 14.w, color: COLOR.color_8e8e93),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        controller.userService.user.account == null ||
                                controller.userService.user.account
                                        .toString()
                                        .trim() ==
                                    "" ||
                                controller.userService.user.account
                                        .toString()
                                        .trim()
                                        .toLowerCase() ==
                                    "null"
                            ? "登录"
                            : "切换",
                        style: TextStyle(
                            fontSize: 13.w, color: COLOR.color_8e8e93),
                      ).marginOnly(right: 5.w),
                      ImageView(
                        AppImagePath.mine_setting_right,
                        width: 14.w,
                        height: 14.w,
                      ),
                      SizedBox(
                        width: 15.w,
                      )
                    ],
                  ).onOpaqueTap(() {
                    Get.toNamed(Routes.mine_register_login);
                  })
                ],
              ),
            ).marginOnly(top: 10.w),
          ],
        ).marginOnly(left: 15.w, right: 15.w));
  }
}
