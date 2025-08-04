import 'package:get/get.dart';
import 'package:yuseman_app/model/mine/vip_card_model.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/assets/assets.dart';
import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:yuseman_app/popups/select_pay_type_bottom_sheet.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/utils/timer_utils.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/pay/recharge_request_model.dart';
import 'package:yuseman_app/services/user_service.dart';

class MembershipCenterPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final List<String> vipCrad = [];

  RxList<String> countdowns = <String>[].obs;

  var currentIndex = 0.obs;
  final userService = Get.find<UserService>();

  RxList<VipCardModel> list = <VipCardModel>[].obs;
  Rx<VipCardModel> currentVipCard = VipCardModel().obs;

  @override
  void onInit() {
    super.onInit();
    getVipCards();
  }

  getVipCards() async {
    try {
      final response = await Api.getVipGoldCards();
      if (response != null) {
        list.assignAll(response.vipCardList ?? []);
        countdowns.assignAll(List<String>.filled(list.length, ""));
        for (int i = 0; i < list.length; i++) {
          final item = list[i];
          int cardType = item.cardType ?? 0;
          list[i].assetsCardType =
              getVipCardType(cardType, item.isActivity ?? false); // 根据类型设置图片
          list[i].assetsCardBg =
              getVipCardBg(cardType, item.isActivity ?? false); // 根据类型设置图片
          list[i].assetsCardDesc =
              getVipCardDesc(cardType, item.isActivity ?? false); // 根据类型设置描述
        }
        currentVipCard.value = list.first;
        startTimer();
      }
    } catch (e) {
      logger.e(e);
    }
  }

  getVipCardType(int type, bool isActivity) {
    if (isActivity) {
      return AppImagePath.vip_card_type_activity;
    }
    switch (type) {
      case 2: //5天体验卡
        return AppImagePath.vip_card_type_2;
      case 5: //永久会员卡
        return AppImagePath.vip_card_type_5;
      case 6: //至尊月卡
        return AppImagePath.vip_card_type_6;
      case 7: //金币畅享卡
        return AppImagePath.vip_card_type_7;
      case 9: //禁区年卡
        return AppImagePath.vip_card_type_9;
      case 11: //禁区至尊
        return AppImagePath.vip_card_type_11;
    }
    return Assets.placeholer;
  }

  String getVipCardBg(int type, bool isActivity) {
    if (isActivity) {
      return AppImagePath.vip_card_type_activity_bg;
    }
    switch (type) {
      case 2: //5天体验卡
        return AppImagePath.vip_card_type_2_bg;
      case 5: //永久会员卡
        return AppImagePath.vip_card_type_5_bg;
      case 6: //至尊月卡
        return AppImagePath.vip_card_type_6_bg;
      case 7: //金币畅享卡
        return AppImagePath.vip_card_type_7_bg;
      case 9: //禁区年卡
        return AppImagePath.vip_card_type_9_bg;
      case 11: //禁区至尊
        return AppImagePath.vip_card_type_11_bg;
    }
    return Assets.placeholer;
  }

  String getVipCardDesc(int type, bool isActivity) {
    if (isActivity) {
      return AppImagePath.vip_card_type_activity_desc;
    }
    switch (type) {
      case 2: //5天体验卡
        return AppImagePath.vip_card_type_2_desc;
      case 5: //永久会员卡
        return AppImagePath.vip_card_type_5_desc;
      case 6: //至尊月卡
        return AppImagePath.vip_card_type_6_desc;
      case 7: //金币畅享卡
        return AppImagePath.vip_card_type_7_desc;
      case 9: //禁区年卡
        return AppImagePath.vip_card_type_9_desc;
      case 11: //禁区至尊
        return AppImagePath.vip_card_type_11_desc;
    }
    return Assets.placeholer;
  }

  // getVipCardBg(int type) {
  //   switch (type) {
  //     case 2:
  //       return AppImagePath.mine_vip_card_trial;
  //     case 5:
  //       return AppImagePath.mine_vip_card_permanent;
  //     case 7:
  //       return AppImagePath.mine_vip_card_gold;
  //     case 9:
  //       return AppImagePath.mine_vip_card_annual;
  //     case 11:
  //       return AppImagePath.mine_vip_card_supreme;
  //   }
  // }
  //
  // String getVipCardDesc(int type) {
  //   switch (type) {
  //     case 2:
  //       return AppImagePath.mine_vip_card_trial_desc;
  //     case 5:
  //       return AppImagePath.mine_vip_card_permanent_desc;
  //     case 7:
  //       return AppImagePath.mine_vip_card_gold_desc;
  //     case 9:
  //       return AppImagePath.mine_vip_card_annual_desc;
  //     case 11:
  //       return AppImagePath.mine_vip_card_supreme_desc;
  //   }
  //   return "";
  // }

  startTimer() {
    for (int i = 0; i < list.length; i++) {
      var item = list[i];
      var expiredTimeInSeconds = (item.expiredTime ?? 0) / 1000; // 将毫秒转换为秒

      if (expiredTimeInSeconds <= 0) continue;

      TimerUtils.instance.startTimer(
        taskId: "membership_vip_$i",
        intervalSeconds: 1,
        totalSeconds: expiredTimeInSeconds.toInt(),
        startImmediately: true,
        isCountdown: true,
        resetIfExists: true,
        onTimerTick: (elapsedSeconds) {
          String formattedTime = Utils.formatDuration(elapsedSeconds * 1000);
          countdowns[i] = formattedTime;
        },
        onTimerFinish: () {
          countdowns[i] = "";
          getVipCards();
        },
      );
    }
  }

  startPay() async {
    final card = currentVipCard.value;
    if (card.types == null || card.types!.isEmpty) {
      showToast("暂无可用支付方式");
      return;
    }
    await DefaultSelectPayTypeBottomSheet(
      amount: card.disPrice!,
      payTypes: card.types ?? [],
      autoBackOnPay: true,
      onPay: (selectedPayType) async {
        final req = RechargeRequestModel.vip(
          money: '${card.disPrice}',
          payType: selectedPayType,
          cardId: card.cardId!,
        );
        final future = submitAndJumpPayUrl(req);
        await FutureLoadingDialog(future).show();
      },
    ).show();
    userService.updateAll();
  }
}
