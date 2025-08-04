import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/popup/abstract_popup.dart';
import 'package:yuseman_app/components/popup/dialog/base_confirm_dialog.dart';
import 'package:yuseman_app/routes/routes.dart';

class BuyFailDialog extends AbstractPopup {
  @override
  Widget build() => const SizedBox.shrink();

  @override
  Future show() {
    final userService = Get.find<UserService>();
    return BaseConfirmDialog(
      titleText: '金币余额不足',
      descText: '金币余额:${userService.assets.gold?.toStringAsShort()}',
      cancelText: '取消',
      confirmText: '立即充值',
      onConfirm: () => Get.toWallet(),
      autoBackOnCancel: true,
      autoBackOnConfirm: true,
    ).show();
  }
}
