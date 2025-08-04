/*
 * @Author: wangdazhuang
 * @Date: 2024-12-09 14:57:23
 * @LastEditTime: 2025-03-12 20:16:57
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/community/controllers/community_main_page_controller.dart
 */
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/services/storage_service.dart';

class CommunityMainPageController extends GetxController {
  var tabs = <CommunityClassifyModel>[].obs;
  final storageService = Get.find<StorageService>();

  @override
  void onInit() {
    getCommunityClassify();
    getCity();
    super.onInit();
  }

  Future getCommunityClassify() async {
    final result = await Api.getCommunityClassify();

    if (result != null) {
      tabs.addAll(result.where((e) => e.type != 3).toList());
    }
  }

  Future getCity() async {
    final result = await Api.getCity();

    if (result != null) {
      storageService.setCity(result);
    }
  }
}
