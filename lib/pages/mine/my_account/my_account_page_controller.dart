import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/services/user_service.dart';

import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:yuseman_app/popups/select_pay_type_bottom_sheet.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/model/mine/gold_model.dart';
import 'package:yuseman_app/model/pay/recharge_request_model.dart';

class MyAccountPageController extends GetxController {
  final userService = Get.find<UserService>();

  RxList<GoldModel> list = <GoldModel>[].obs;
  Rx<GoldModel> currentGold = GoldModel().obs;

  @override
  void onInit() {
    super.onInit();
    getVipCards();
  }

  getVipCards() async {
    try {
      final response = await Api.getVipGoldCards();
      if (response != null) {
        list.assignAll(response.goldVipList ?? []);
        currentGold.value = list.first;
      }
    } catch (e) {
      logger.e(e);
    }
  }

  startPay() async {
    final card = currentGold.value;
    if (card.types == null || card.types!.isEmpty) {
      showToast("暂无可用支付方式");
      return;
    }
    await DefaultSelectPayTypeBottomSheet(
      amount: card.price!,
      payTypes: card.types ?? [],
      autoBackOnPay: true,
      onPay: (selectedPayType) async {
        final req = RechargeRequestModel.gold(
          money: '${card.price}',
          payType: selectedPayType,
          goldId: card.goldId!,
        );
        final future = submitAndJumpPayUrl(req);
        await FutureLoadingDialog(future).show();
      },
    ).show();
    userService.updateAll();
  }
}
