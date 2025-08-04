import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/common_image_title_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/services/app_service.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/utils/enum.dart';

class MinePageController extends GetxController {
  final userService = Get.find<UserService>();
  List<CommonImageTitleModel> functionUp = [];
  List<CommonImageTitleModel> functionDown = [];

  var appUrl = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  initDatas() {
    initViewDatas();
    getAppUrl();
  }

  void initViewDatas() {
    functionUp.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_sharing, title: "分享赚钱"));
    functionUp.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_purchases, title: "我的购买"));
    functionUp.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_favorites, title: "我的收藏"));
    functionUp.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_records, title: "浏览记录"));

    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_my_posts, title: "我的帖子"));
    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_account_credentials, title: "账号凭证"));
    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_online_service, title: "在线客服"));
    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_redeem_code, title: "兑换码"));
    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_feedback, title: "反馈意见"));
    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_official_body, title: "官方团体"));
    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_app_store, title: "应用商店"));
    functionDown.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_movie_tickets, title: "观影券"));
    if (!kIsWeb) {
      ///下载记录
      functionDown.add(CommonImageTitleModel(
          imagePath: AppImagePath.player_download, title: "我的下载"));
    }
  }

  onClick(String title) {
    switch (title) {
      case '消息中心':
        Get.toNamed(Routes.mine_message_center);
        break;
      case '设置':
        Get.toNamed(Routes.mine_settings, preventDuplicates: false);
        break;
      case '登录':
        Get.toNamed(Routes.mine_register_login);
        break;
      case '关注':
        Get.toFollowersOrFans(title: "我的关注");
        break;
      case '粉丝':
        Get.toFollowersOrFans(title: "我的粉丝");
        break;
      case '签到任务':
        Get.toNamed(Routes.mine_check_in);
        break;
      case '我的账户':
        Get.toWallet();
        break;
      case '会员中心':
        Get.toVip();
        break;
      case '我的帖子':
        Get.toNamed(Routes.mine_my_posts, preventDuplicates: false);
        break;
      case '我的购买':
        Get.toNamed(Routes.mine_my_purchases);
        break;
      case '我的收藏':
        Get.toNamed(Routes.mine_my_favorites, preventDuplicates: false);
        break;
      case '浏览记录':
        Get.toNamed(Routes.mine_records, preventDuplicates: false);
        break;
      case '官方活动':
        Get.toNamed(Routes.mine_official_events);
        break;
      case '禁区':
        Get.offAllNamed('/home/${MainTabNameEnum.res}');
        break;
      case '分享赚钱':
        Get.toShare();
        break;
      case 'Ai':
        jump2Ai();
        break;
      case '找回账号':
        Get.toNamed(Routes.mine_retrieve_account);
        break;
      case '账号凭证':
        Get.toNamed(Routes.mine_account_voucher);
        break;
      case '在线客服':
        kOnLineService();
        break;
      case '兑换码':
        Get.toNamed(Routes.mine_redeem_code, preventDuplicates: false);
        break;
      case '反馈意见':
        Get.toNamed(Routes.mine_feedback, preventDuplicates: false);
        break;
      case '官方团体':
        Get.toNamed(Routes.mine_official_group, preventDuplicates: false);
        break;
      case '应用商店':
        if (appUrl.value.isEmpty) {
          showToast("暂无应用");
        } else {
          jumpExternalAddress(appUrl.value, null);
        }
        break;
      case '观影券':
        Get.toNamed(Routes.mine_movie_tickets, preventDuplicates: false);
        break;
      case '我的下载':
        Get.toNamed(Routes.mine_download_records);
        break;

      default:
        break;
    }
  }

  getAppUrl() async {
    try {
      final response = await Api.getRecommendH5Url();
      if (response.isNotEmpty) {
        appUrl.value = response;
      }
    } catch (e) {
      logger.e(e);
    }
  }
}
