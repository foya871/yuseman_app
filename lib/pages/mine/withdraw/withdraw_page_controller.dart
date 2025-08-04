import 'package:flutter/cupertino.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/mine/withdraw_config_model.dart';
import 'package:yuseman_app/services/user_service.dart';

class WithdrawPageController extends GetxController {
  final userService = Get.find<UserService>();
  final getArguments = Get.arguments;
  int withdrawType = 1; //(1-余额; 2-金币)

  TextEditingController amountTextEditingController = TextEditingController();
  TextEditingController nameTextEditingController = TextEditingController();
  TextEditingController accountTextEditingController = TextEditingController();
  Rx<WithdrawConfigModel> withdrawConfig = WithdrawConfigModel().obs;

  @override
  void onInit() {
    withdrawType = getArguments['withdrawType'] ?? 1;
    super.onInit();
    getWithdrawalConfig();
  }

  getWithdrawalConfig() async {
    try {
      final response = await Api.getWithdrawalConfig();
      if (response != null) {
        withdrawConfig.value = response;
      }
    } catch (e) {
      logger.e(e);
    }
  }

  ///申请提现
  applyWithdrawal() async {
    String amount = amountTextEditingController.text;
    if (amount.trim().isEmpty) {
      showToast("金额不能为空");
      return;
    }
    if (double.parse(amount) <= 300) {
      showToast("金额最低提现300");
      return;
    }
    String name = nameTextEditingController.text;
    if (name.trim().isEmpty) {
      showToast("持卡人姓名不能为空");
      return;
    }
    String account = accountTextEditingController.text;
    if (account.trim().isEmpty) {
      showToast("银行卡账号不能为空");
      return;
    }
    SmartDialog.showLoading(msg: "提交中...");
    try {
      final response = await Api.applyWithdrawal(
        money: amount,
        receiptName: name,
        accountNo: account,
        purType: withdrawType,
      );
      if (response) {
        showToast("提交成功");
      }
      Get.back();
    } catch (e) {
      logger.e(e);
    } finally {
      SmartDialog.dismiss();
    }
  }
}
