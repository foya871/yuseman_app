import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/novel/novel_classify_model.dart';
import 'package:yuseman_app/utils/logger.dart';

class NovelPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  RxList<NovelClassifyModel> classifys = <NovelClassifyModel>[].obs;
  RxList<Tab> tabs = <Tab>[].obs;

  var tabIsInIt = false.obs;

  @override
  void onInit() {
    super.onInit();
    getNovelCategories();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  getNovelCategories() async {
    try {
      final response = await Api.getNovelCategories();
      if (response.isNotEmpty) {
        classifys.assignAll(response);
        tabs.assignAll(
          response.map((item) => Tab(text: item.title)).toList(),
        );
        tabController = TabController(length: tabs.length, vsync: this);
        tabIsInIt.value = true;
      }
    } catch (e) {
      logger.e("小说分类接口: $e");
    }
  }
}
