import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:yuseman_app/model/mine/user_proxy_data_model.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/services/user_service.dart';

import 'package:yuseman_app/components/save_screen/save_screen.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/mine/share_link_model.dart';

class EarnBySharingPageController extends GetxController {
  final userService = Get.find<UserService>();

  ScreenshotController screenshotController = ScreenshotController();
  var shareUrl = ''.obs;
  final userProxyData = UserProxyDataModel().obs;

  @override
  void onInit() {
    super.onInit();
    _getSharedLink();
    _getUserProxyData();
  }

  onClickWith() {
    Get.toWithdrawPage(withdrawType: 1);
  }

  onCaptureClick(
      BuildContext context, ScreenshotController screenshotController) async {
    SaveScreen.onCaptureClick(context, screenshotController, isBack: false);
  }

  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result is ShareRespModel) {
        shareUrl.value = result.url ?? '';
      }
    } catch (e) {
      return null;
    }
  }

  Future _getUserProxyData() async {
    try {
      final result = await Api.getUserProxyData();
      if (result is UserProxyDataModel) {
        userProxyData.value = result;
      }
    } catch (e) {
      return null;
    }
  }
}
