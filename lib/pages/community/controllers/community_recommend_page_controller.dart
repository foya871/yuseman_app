import 'package:flutter/material.dart';
import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:get/get.dart';

class CommunityRecommendPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var tabs = <CommunityClassifyModel>[].obs;
  var selectedIndex = 0.obs;
  late TabController tabController;

  @override
  void onInit() {
    getTabs();
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() {
      selectedIndex.value = tabController.index;
    });
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }

  Future getTabs() async {
    tabs.add(CommunityClassifyModel.addTab('最新', 1, false));
    tabs.add(CommunityClassifyModel.addTab('推荐', 2, true));
    tabs.add(CommunityClassifyModel.addTab('图文', 3, false));
    tabs.add(CommunityClassifyModel.addTab('视频', 4, false));
  }

  Future setSelectedIndex(int index) async {
    selectedIndex.value = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    tabController.animateTo(index);
  }
}
