import 'package:flutter/material.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:yuseman_app/model/community/community_topic_model.dart';

class TopicDetailPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var communityTopic = CommunityTopicModel.fromJson({}).obs;
  var tabs = <CommunityClassifyModel>[].obs;
  var topic = ''.obs;
  var selectedIndex = 0.obs;
  late TabController tabController;

  @override
  void onInit() {
    super.onInit();
    getTabs();
    if (Get.parameters.isNotEmpty) {
      topic.value = Get.parameters['name'] ?? '';
      getTopicInfo(topic.value);
    }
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

  Future getTopicInfo(String topic) async {
    final result = await Api.getTopicInfo(
      topic: topic,
    );

    if (result != null) {
      communityTopic.value = result;
    }
  }

  Future setSelectedIndex(int index) async {
    selectedIndex.value = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    tabController.animateTo(index);
  }
}
