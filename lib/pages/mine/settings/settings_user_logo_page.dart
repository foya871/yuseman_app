import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/mine/user_system_head_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'settings_page_controller.dart';

class SettingUserLogoPage extends GetView<SettingsPageController> {
  const SettingUserLogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(initState: (state) {
      controller.getUserSystemHead();
    }, builder: (_) {
      return Stack(
        children: [
          Scaffold(
            backgroundColor: COLOR.white,
            appBar: AppBarView(
              backgroundColor: COLOR.white,
              shadowColor: COLOR.white,
              titleFontSize: 18.w,
              titleWidget: const TextView('修改头像', textColor: Colors.black),
              iconTheme: const IconThemeData(color: COLOR.black),
            ),
            body: _buildBodyView(),
          ),
          Positioned(
              bottom: 20.w,
              left: 15.w,
              right: 15.w,
              child: Container(
                width: 345.w,
                height: 40.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: COLOR.color_ff813e,
                    borderRadius: BorderRadius.circular(20.w)),
                child: Text(
                  "确认",
                  style: TextStyle(
                      fontSize: 15.w,
                      color: COLOR.white,
                      fontWeight: FontWeight.w600),
                ),
              ).onTap(() async {
                bool res = await controller.modifyLogo();
                if (res) {
                  Get.back();
                }
              }))
        ],
      );
    });
  }

  _buildBodyView() {
    if (controller.modelResp.items == null) return Container();
    return Column(
      children: [
        GridView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 15.w),
            itemCount: controller.modelResp.items?.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 75 / 75,
                mainAxisSpacing: 15.w,
                crossAxisSpacing: 20.w),
            itemBuilder: (context, index) {
              UserSystemHeadModel item = controller.modelResp.items![index];
              return Obx(() => GestureDetector(
                    onTap: () {
                      controller.selectedIndex.value = index;
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 75.w,
                          height: 75.w,
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(5.w),
                          decoration: BoxDecoration(
                              border: index == controller.selectedIndex.value
                                  ? Border.all(color: COLOR.color_ff813e)
                                  : null,
                              borderRadius: BorderRadius.circular(75.w)),
                          child: Center(
                            child: ImageView(
                              item.img ?? "",
                              width: 65.w,
                              height: 65.w,
                              borderRadius: BorderRadius.circular(65.w),
                            ),
                          ),
                        ),
                        if (index == controller.selectedIndex.value)
                          Positioned(
                              bottom: 0,
                              right: 0,
                              child: ImageView(
                                AppImagePath.mine_settings_logo_selected,
                                width: 22.w,
                                height: 22.w,
                              ))
                      ],
                    ),
                  ));
            })
      ],
    );
  }
}
