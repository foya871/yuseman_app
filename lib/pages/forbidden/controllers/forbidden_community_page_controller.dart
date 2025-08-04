import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_topic_model.dart';

class ForbiddenCommunityPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var tabs = <CommunityTopicModel>[].obs;
  var selectedIndex = 0.obs;
  late TabController tabController;

  @override
  void onInit() {
    getTabs();
    super.onInit();
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }

  Future getTabs() async {
    final result = await Api.getClassify(
      restricted: 1,
      pageSize: 100,
    );

    if (result != null) {
      tabs.value = result;
    }
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() {
      selectedIndex.value = tabController.index;
    });
  }

  Future setSelectedIndex(int index) async {
    selectedIndex.value = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    tabController.animateTo(index);
  }
}
