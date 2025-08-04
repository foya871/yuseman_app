import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/check_in/user_signin_info_model.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/model/check_in/query_mission_taskInfo_model.dart';
import 'package:yuseman_app/routes/routes.dart';

String getIntegralPrizeTypeIcon(int? prizeType) => switch (prizeType) {
      1 => AppImagePath.img_prize_gold_vip,
      2 => AppImagePath.img_prize_face,
      3 => AppImagePath.img_prize_gold,
      4 => AppImagePath.img_prize_juan,
      5 => AppImagePath.img_prize_clothing,
      6 => AppImagePath.img_prize_luoli,
      _ => '',
    };

class CheckInPageController extends GetxController {
  final List titles = ["萌新任务", "每日福利", "福利兑换"];

  var showAll = false.obs;

  final List checkinTitleNo = [
    AppImagePath.img_checkin_title_one_no,
    AppImagePath.img_checkin_title_two_no,
    AppImagePath.img_checkin_title_three_no
  ];
  final List checkinTitleYes = [
    AppImagePath.img_checkin_title_one_yes,
    AppImagePath.img_checkin_title_two_yes,
    AppImagePath.img_checkin_title_three_yes
  ];

  var isSelect = 0.obs;
  final userSignInfo = UserSigninInfoModel().obs;
  final userService = Get.find<UserService>();
  final queryMissionTaskInfo = QueryMissionTaskInfo().obs;
  final RxList<DailyTasks> dailyTasks = <DailyTasks>[].obs;
  final RxList<IntegralPrizes> integralPrizes = <IntegralPrizes>[].obs;
  final RxList<SingleTasks> singleTasks = <SingleTasks>[].obs;
  final RxList<UserSigninInfoModel> userSignInRules =
      <UserSigninInfoModel>[].obs;
  final RxList<DailySignInTasks> userDailySignInfo = <DailySignInTasks>[].obs;

  @override
  void onInit() {
    getUserSignInfo();
    getQueryMissionTaskInfo(hide: false);
  }

  onClick(String title) {
    switch (title) {
      case "兑换记录":
        Get.toNamed(Routes.mine_exchange_records);
        break;
      case "签到规则":
        Get.toNamed(Routes.mine_check_in_rule);
        break;
      case "立即签到":
        if (userSignInfo.value.todaySignIn == true) return;
        postCheckIn();
        break;
    }
  }

  ///领取兑换
  onclickReceiveExchange(int index) {
    if (isSelect.value == 0 || isSelect.value == 1) {
      if (isSelect.value == 0) {
        if (singleTasks[index].status == 3) return;
        postReceiveIntegral(
            singleTasks[index].missionId!, singleTasks[index].missionType!);
      } else {
        if (dailyTasks[index].status == 3) return;
        postReceiveIntegral(
            dailyTasks[index].missionId!, dailyTasks[index].missionType!);
      }
    } else {
      postExchange(integralPrizes[index].prizeId!);
    }
  }

  ///领取积分
  Future<bool> postReceiveIntegral(int missiondId, int missionType) async {
    bool resp;
    SmartDialog.showLoading();
    try {
      resp = await Api.postReceiveIntegral(missionId: missiondId);
      if (resp == false) {
        switch (missionType) {
          //1-注册账号; 2-保存账号凭证; 3-阅读漫画; 4-观看动漫/视频; 5-签到; 6-发表评论; 7-金币充值; 8-发帖且审核通过; 9-邀请注册成功; 10-完成所有萌新任务; 100-兑换
          case 1:
            Get.toNamed(Routes.mine_register_login);
            break;
          case 2:
            Get.toNamed(Routes.mine_account_voucher);
            break;
          case 3:
            Get.offAllNamed('/home/${MainTabNameEnum.home}');
            break;
          case 4:
          case 6:
            Get.offAllNamed('/home/${MainTabNameEnum.anime}');
            break;
          case 8:
            Get.offAllNamed('/home/${MainTabNameEnum.activity}');
            break;
          case 7:
            Get.toWallet();
            break;
          case 9:
            Get.toNamed(Routes.mine_earn_by_sharing);
            break;
        }
      } else {
        getUserSignInfo();
        getQueryMissionTaskInfo(hide: true);
        EasyToast.show("领取成功");
      }
    } catch (e) {
      resp = false;
    }
    SmartDialog.dismiss();
    return resp;
  }

  ///兑换
  Future postExchange(int prizeId) async {
    SmartDialog.showLoading();
    try {
      bool resp = await Api.postExchange(prizeId: prizeId);
      getUserSignInfo();
      getQueryMissionTaskInfo(hide: true);
      if (resp) EasyToast.show("兑换成功");
    } catch (e) {
      return null;
    }
    SmartDialog.dismiss();
  }

  Future getUserSignInfo() async {
    try {
      final result = await Api.getUserSigninInfo();
      if (result is UserSigninInfoModel) {
        userSignInfo.value = result;
        userDailySignInfo.value = result.dailySignInTasks ?? [];
      }
    } catch (e) {
      return null;
    }
  }

  Future getUserSignInRules() async {
    SmartDialog.showLoading();
    try {
      final result = await Api.getUserSigninRules();
      if (result.isNotEmpty) {
        userSignInRules.value = result;
      }
    } catch (e) {
      return null;
    }
    SmartDialog.dismiss();
  }

  Future postCheckIn() async {
    SmartDialog.showLoading();
    try {
      await Api.postCheckIn();
      getUserSignInfo();
      getQueryMissionTaskInfo(hide: true);
    } catch (e) {
      return null;
    }
    SmartDialog.dismiss();
  }

  Future getQueryMissionTaskInfo({required bool hide}) async {
    if (hide == false) SmartDialog.showLoading();
    try {
      final result = await Api.getQueryTaskInfo();
      if (result is QueryMissionTaskInfo) {
        queryMissionTaskInfo.value = result;
        dailyTasks.value = result.dailyTasks ?? [];
        integralPrizes.value = result.integralPrizes ?? [];
        singleTasks.value = result.singleTasks ?? [];
      }
    } catch (e) {
      return null;
    }
    if (hide == false) SmartDialog.dismiss();
  }

  String? getTitle(int index) {
    if (isSelect.value == 0) {
      return singleTasks[index].missionName;
    }
    if (isSelect.value == 1) {
      return dailyTasks[index].missionName;
    }
    if (isSelect.value == 2) {
      return integralPrizes[index].prizeName;
    }
    return "";
  }

  String getContent(int index) {
    if (isSelect.value == 0 && singleTasks[index].numOfEveryDay! > 1) {
      return "${singleTasks[index].finishedNum}/${singleTasks[index].numOfEveryDay}";
    }
    if (isSelect.value == 1 && dailyTasks[index].numOfEveryDay! > 1) {
      return "${dailyTasks[index].finishedNum}/${dailyTasks[index].numOfEveryDay}";
    }
    if (isSelect.value == 2) {
      return "${integralPrizes[index].needIntegral}积分";
    }
    return "";
  }

  String getCore(int index) {
    if (isSelect.value == 0) {
      return singleTasks[index].status == 3
          ? "已领取"
          : "+${singleTasks[index].integral}积分";
    }
    if (isSelect.value == 1) {
      return dailyTasks[index].status == 3
          ? "已领取"
          : "+${dailyTasks[index].integral}积分";
    }
    if (isSelect.value == 2) {
      return "${integralPrizes[index].needIntegral}积分";
    }
    return "";
  }

  bool getImageBgStatu(int index) {
    if (isSelect.value == 0) {
      return singleTasks[index].status == 3 ? false : true;
    }
    if (isSelect.value == 1) {
      return dailyTasks[index].status == 3 ? false : true;
    }
    if (isSelect.value == 2) {
      return true;
    }
    return false;
  }

  String getImage(int index) {
    if (isSelect.value == 2) {
      return getIntegralPrizeTypeIcon(integralPrizes[index].prizeType);
    }
    return "";
  }

  String getPrizeImage(int index) {
    if (userDailySignInfo.isNotEmpty) {
      if (userDailySignInfo[index].prizeType == 0) {
        return userDailySignInfo[index].status == 1
            ? AppImagePath.img_signin_complete
            : AppImagePath.img_prize_core;
      }
      if (userDailySignInfo[index].prizeType == 1) {
        return userDailySignInfo[index].status == 1
            ? AppImagePath.img_signin_complete
            : AppImagePath.img_prize_face;
      }
      if (userDailySignInfo[index].prizeType == 2) {
        return userDailySignInfo[index].status == 1
            ? AppImagePath.img_signin_complete
            : AppImagePath.img_prize_clothing;
      }
      if (userDailySignInfo[index].prizeType == 3) {
        return userDailySignInfo[index].status == 1
            ? AppImagePath.img_signin_complete
            : AppImagePath.img_prize_juan;
      }
      if (userDailySignInfo[index].prizeType == 4) {
        return userDailySignInfo[index].status == 1
            ? AppImagePath.img_signin_complete
            : AppImagePath.img_prize_gold_vip;
      }
      if (userDailySignInfo[index].prizeType == 5) {
        return userDailySignInfo[index].status == 1
            ? AppImagePath.img_signin_complete
            : AppImagePath.img_prize_gold;
      }
      return userDailySignInfo[index].status == 1
          ? AppImagePath.img_signin_complete
          : AppImagePath.img_prize_core;
    }
    return "";
  }

  String getPrizeName(int index) {
    if (userDailySignInfo.isNotEmpty) {
      if (userDailySignInfo[index].prizeType == 0) {
        return "${userDailySignInfo[index].prizeNum}积分";
      }
      if (userDailySignInfo[index].prizeType == 1) {
        return "AI换脸*${userDailySignInfo[index].prizeNum}";
      }
      if (userDailySignInfo[index].prizeType == 2) {
        return "AI去衣*${userDailySignInfo[index].prizeNum}";
      }
      if (userDailySignInfo[index].prizeType == 3) {
        return "金币观影*${userDailySignInfo[index].prizeNum}";
      }
      if (userDailySignInfo[index].prizeType == 4) {
        return "${userDailySignInfo[index].prizeNum}天VIP";
      }
      if (userDailySignInfo[index].prizeType == 5) {
        return "${userDailySignInfo[index].prizeNum}金币";
      }
      return "${userDailySignInfo[index].prizeNum}积分";
    }
    return "";
  }

  String getPrizeBg(int index) {
    if (userDailySignInfo.isNotEmpty &&
        userDailySignInfo[index].today == true &&
        userDailySignInfo[index].status == 0) {
      return AppImagePath.img_prize_bg_two;
    }
    return AppImagePath.img_prize_bg;
  }
}
