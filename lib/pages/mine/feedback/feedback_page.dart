import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/image_upload/image_upload.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../../../theme/color.dart';
import 'feedback_page_controller.dart';

class FeedbackPage extends GetView<FeedbackController> {
  const FeedbackPage({super.key});
  AppBar _buildAppBar() => AppBar(
        title: Text(
          "反馈意见",
          style: TextStyle(fontSize: 18.w, color: COLOR.white),
        ),
        elevation: 0,
        backgroundColor: COLOR.black,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: COLOR.white),
        centerTitle: true,
      );
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: COLOR.black,
          appBar: _buildAppBar(),
          body: GetBuilder<FeedbackController>(builder: (_) {
            return _buildBodyView();
          }).onOpaqueTap(() {
            FocusManager.instance.primaryFocus?.unfocus();
          }),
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
                  color: COLOR.color_ffe585,
                  borderRadius: BorderRadius.circular(20.w)),
              child: Text(
                "提交",
                style: TextStyle(
                    fontSize: 15.w,
                    color: COLOR.hexColor("#111316"),
                    fontWeight: FontWeight.w500),
              ),
            ).onOpaqueTap(() {
              String desc = controller.textEditingController.text;
              if (desc.isEmpty) {
                SmartDialog.showToast("描述不能为空");
              }
              if (controller.imgItems.isEmpty) {
                SmartDialog.showToast("图片不能为空");
              }
              controller.submit();
            }))
      ],
    );
  }

  _buildBodyView() {
    return ListView(
      padding: EdgeInsets.only(left: 15.w, right: 15.w),
      children: [
        ImageView(
          AppImagePath.mine_feedback_title,
          width: 345.w,
          height: 54.w,
        ).onTap(() {
          if (controller.us.isVIP) {
            kOnLineService();
          } else {
            EasyToast.show("你还未开通会员~");
          }
        }),
        Text(
          "意见反馈",
          style: TextStyle(fontSize: 15.w, color: COLOR.white),
        ).marginOnly(top: 15.w),
        Container(
          width: 345.w,
          height: 270.w,
          decoration: BoxDecoration(
            color: COLOR.color_1a1d29,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: TextField(
            minLines: 1,
            maxLines: null,
            focusNode: controller.focusNode,
            controller: controller.textEditingController,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.color_9f9f9f,
              fontSize: 15.w,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
              hintText: '请描述您在使用中遇到的问题',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_9f9f9f,
                fontSize: 13.w,
              ),
              border: InputBorder.none,
            ),
            onChanged: (text) {},
          ),
        ).marginOnly(top: 10.w),
        Row(
          children: [
            Text(
              "意见反馈",
              style: TextStyle(fontSize: 15.w, color: COLOR.white),
            ),
            Text(
              "（最多上传6张，最大每张5M以内）",
              style: TextStyle(fontSize: 11.w, color: COLOR.color_7b808e),
            ),
          ],
        ).marginOnly(top: 15.w),
        ImageUpload(
          limit: 6,
          width: 110,
          height: 110,
          appImagePath: AppImagePath.mine_feedback_add,
          success: (v) {
            controller.addImages(v);
          },
        ).marginOnly(top: 5.w)
      ],
    );
  }
}
