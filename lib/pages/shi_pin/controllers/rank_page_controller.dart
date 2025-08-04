import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/rank/rank_classify_model.dart';

class RankPageController extends GetxController
    with GetTickerProviderStateMixin {
  var rankIndex = 0.obs;
  late TabController tabController;

  List<RankClassifyModel> tabs = [];

  Future getTabs() async {
    tabs.add(RankClassifyModel.addTab(3, '漫画榜'));
    tabs.add(RankClassifyModel.addTab(2, '动漫榜'));
    tabs.add(RankClassifyModel.addTab(1, '视频榜'));
    tabs.add(RankClassifyModel.addTab(4, '小说榜'));
    tabController.addListener(() {
      rankIndex.value = tabController.index;
    });
  }

  @override
  void onInit() {
    final tabIndex = Get.arguments?['tabIndex'];
    if (tabIndex is int && tabIndex >= 0 && tabIndex < 4) {
      tabController =
          TabController(length: 4, initialIndex: tabIndex, vsync: this);
      rankIndex.value = tabIndex;
    } else {
      tabController = TabController(length: 4, initialIndex: 0, vsync: this);
    }
    getTabs();
    super.onInit();
  }
}
