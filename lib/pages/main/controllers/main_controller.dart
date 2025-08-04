/*
 * @Author: wangdazhuang
 * @Date: 2024-09-12 10:13:12
 * @LastEditTime: 2025-06-19 14:53:59
 * @LastEditors: wdz
 * @Description:
 * @FilePath: /yuseman_app/lib/app/pages/main/controllers/main_controller.dart
 */

import 'package:get/get.dart';
import 'package:yuseman_app/utils/enum.dart';

import 'package:yuseman_app/components/announcement/announcement.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/model/mine/service_model.dart';
import 'package:yuseman_app/services/storage_service.dart';
import 'package:yuseman_app/services/user_service.dart';

class MainController extends GetxController {
  final userService = Get.find<UserService>();

  static const homeIndex = 0;
  static const animeIndex = 1;
  static const resIndex = 2;
  static const activityIndex = 3;
  static const mineIndex = 4;
  final currentIndex = 0.obs;

  void changeMainTabIndex(int i) {
    if (i != currentIndex.value) {
      currentIndex.value = i;
      if (i == mineIndex) {
        userService.updateAll();
      }
    }
  }

  ///存储在线客服地址
  void _fetchOnLineApi() async {
    try {
      ServiceModel? resp = await httpInstance.get(
        url: 'news/customer/sign',
        complete: ServiceModel.fromJson,
      );
      if (resp == null) return;
      Get.find<StorageService>().setOneLineApI(resp.signUrl ?? '');
    } catch (_) {}
  }

  void _updateAssets() => Get.find<UserService>().updateAPIAssetsInfo();

  @override
  void onInit() {
    showAllEntranceAds();
    final tab = Get.parameters['tab'] ?? '';
    final index = switch (tab) {
      MainTabNameEnum.home => homeIndex,
      MainTabNameEnum.anime => animeIndex,
      MainTabNameEnum.res => resIndex,
      MainTabNameEnum.activity => activityIndex,
      MainTabNameEnum.mine => mineIndex,
      _ => homeIndex,
    };
    _updateAssets();
    changeMainTabIndex(index);
    _fetchOnLineApi();
    super.onInit();
  }
}
