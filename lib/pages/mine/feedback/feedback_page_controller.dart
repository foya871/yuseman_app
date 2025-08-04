import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/http/api_code.dart';

class FeedbackController extends GetxController {
  TextEditingController textEditingController = TextEditingController();

  FocusNode focusNode = FocusNode();

  final us = Get.find<UserService>();

  List<String> imgItems = [];
  Future addImages(List<String> images) async {
    imgItems.addAll(images);
  }

  ///提交意见反馈
  Future<void> submit() async {
    try {
      SmartDialog.showLoading(msg: "提交中...");
      final resp = await Api.feedback(imgItems, textEditingController.text);
      ApiCode.handle(resp, successToast: '提交成功');
      textEditingController.clear();
      imgItems.clear();
    } catch (e) {
      SmartDialog.dismiss();
    } finally {
      SmartDialog.dismiss();
    }
  }
}
