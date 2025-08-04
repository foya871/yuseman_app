import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/home/wish/wish_dialog_view_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class WishDialogView extends StatelessWidget {
  WishDialogView({
    super.key,
  });

  final controller = Get.put(WishDialogViewController());

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 45.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 474.w,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  AppImagePath.home_wish_dialog_bg,
                ),
                fit: BoxFit.fill,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: Column(
              children: [
                SizedBox(height: 120.w),
                Container(
                  width: double.infinity,
                  height: 80.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5.w),
                    border: Border.all(
                      color: COLOR.color_5c1d65,
                      width: 1.w,
                    ),
                  ),
                  child: TextField(
                    controller: controller.titleEditingController,
                    keyboardType: TextInputType.multiline,
                    maxLines: 4,
                    style: TextStyle(
                      color: COLOR.color_8b5f91,
                      fontSize: 13.w,
                    ),
                    decoration: InputDecoration(
                      hintText: "标题(必填)"
                          "\n尽可能详细填写影片标题",
                      hintStyle: TextStyle(
                        color: COLOR.color_8b5f91,
                        fontSize: 13.w,
                      ),
                      contentPadding: EdgeInsets.all(10.w),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 15.w),
                Container(
                  width: double.infinity,
                  height: 180.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5.w),
                    border: Border.all(
                      color: COLOR.color_5c1d65,
                      width: 1.w,
                    ),
                  ),
                  child: TextField(
                    controller: controller.descEditingController,
                    keyboardType: TextInputType.multiline,
                    maxLines: 8,
                    style: TextStyle(
                      color: COLOR.color_8b5f91,
                      fontSize: 13.w,
                    ),
                    decoration: InputDecoration(
                      hintText: "推荐理由 作品描述",
                      hintStyle: TextStyle(
                        color: COLOR.color_8b5f91,
                        fontSize: 13.w,
                      ),
                      contentPadding: EdgeInsets.all(10.w),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 10.w),
                ImageView(
                  AppImagePath.home_wish_dialog_button_wish,
                  width: 167.w,
                  height: 35.w,
                ).onTap(() {
                  controller.wishNow();
                }),
              ],
            ),
          ),
          SizedBox(height: 15.w),
          ImageView(
            AppImagePath.home_wish_dialog_close,
            width: 25.w,
            height: 25.w,
          ).onTap(() {
            SmartDialog.dismiss();
          })
        ],
      ),
    );
  }
}
