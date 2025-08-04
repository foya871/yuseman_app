import 'package:flutter/cupertino.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/dialog.dart';

import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/api/api.dart';

class WishDialogViewController extends GetxController {
  TextEditingController titleEditingController = TextEditingController();
  TextEditingController descEditingController = TextEditingController();

  wishNow() async {
    String title = titleEditingController.text;
    if (title.trim().isEmpty) {
      showToast("标题不能为空");
      return;
    }
    String desc = descEditingController.text;
    SmartDialog.showLoading(msg: "提交中...");
    try {
      final response = await Api.submitWishPool(
          comicsTitle: title, recommendationReason: desc);
      if (response) {
        showToast("提交成功");
      }
      titleEditingController.text = "";
      descEditingController.text = "";
      SmartDialog.dismiss();
    } catch (e) {
      logger.e(e);
    } finally {
      SmartDialog.dismiss();
    }
  }
}
