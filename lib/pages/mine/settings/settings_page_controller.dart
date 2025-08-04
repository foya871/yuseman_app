import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/mine/user_system_head_model.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/easy_toast.dart';

import 'package:yuseman_app/api/api.dart';

class SettingsPageController extends GetxController {
  final UserService userService = Get.find<UserService>();

  TextEditingController textEditingController = TextEditingController();

  FocusNode focusNode = FocusNode();

  RxInt selectedIndex = 0.obs;

  RxInt? gender = Get.find<UserService>().user.gender?.obs;

  UserSystemModelResp modelResp = UserSystemModelResp();

  @override
  onInit() {
    textEditingController.text = userService.user.nickName!;
    super.onInit();
  }

  Future<void> modifyGender(int param) async {
    SmartDialog.showLoading(msg: "修改中...");
    try {
      final result = await Api.modifyUserInformation(gender: param);
      if (result != null) {
        EasyToast.show('设置成功');
        gender?.value = param;
        userService.user.gender = gender?.value;
        userService.storageService.saveUserInfo(userService.user);
        userService.updateAll();
      } else {}
    } catch (e) {
      return;
    }
    SmartDialog.dismiss();
  }

  Future<void> modifyNickName(String param) async {
    SmartDialog.showLoading(msg: "修改中...");
    try {
      final result = await Api.modifyUserInformation(nickName: param);
      if (result != null) {
        EasyToast.show('设置成功');
        userService.user.nickName = param;
        userService.storageService.saveUserInfo(userService.user);
        userService.updateAll();
      }
    } catch (e) {
      return;
    }
    SmartDialog.dismiss();
  }

  Future<bool> modifyLogo() async {
    SmartDialog.showLoading(msg: "修改中...");
    try {
      String param = modelResp.items?[selectedIndex.value].img ?? "";
      final result = await Api.modifyUserInformation(logo: param);
      if (result != null) {
        EasyToast.show('设置成功');
        userService.user.logo = param;
        userService.storageService.saveUserInfo(userService.user);
        userService.updateAll();
      }
    } catch (e) {
      return false;
    }

    SmartDialog.dismiss();
    return true;
  }

  Future<void> getUserSystemHead() async {
    final response = await Api.getUserSystemResp();
    if (response != null) {
      modelResp = response;
    }
    update();
  }

  @override
  void onClose() {
    textEditingController.dispose();
    focusNode.dispose();
    super.onClose();
  }
}
