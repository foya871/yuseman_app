import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_category_cell_model/comic_category_cell_model.dart';
import 'package:yuseman_app/model/comic_marquee_ann_cell/model.dart';
import 'package:yuseman_app/utils/logger.dart';

class ComicsHomeController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  RxList<ComicCategoryCellModel> classifys = <ComicCategoryCellModel>[].obs;

  RxList<Tab> tabs = <Tab>[].obs;

  RxList<ComicMarqueeAnnCellModel> comicMarqueeAnn =
      <ComicMarqueeAnnCellModel>[].obs;

  List<int> orderTypes = [1, 2, 3];

  var tabIsInIt = false.obs;

  @override
  void onInit() {
    super.onInit();
    getComicCategories();
    getComicMarqueeAnn();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  getComicCategories() async {
    try {
      final response = await Api.fetchHomeComicCategory();
      if (response != null && response.isNotEmpty) {
        classifys.assignAll(response);
        tabs.assignAll(
          classifys.map((item) => Tab(text: item.categoryName)).toList(),
        );
        tabController = TabController(length: tabs.length, vsync: this);

        tabIsInIt.value = true;
      }
    } catch (e) {
      logger.e("漫画分类接口: $e");
    }
  }

  getComicMarqueeAnn() async {
    final response = await Api.getComicMarqueeAnn();
    if (response.isNotEmpty) {
      comicMarqueeAnn.assignAll(response.where((e) => e.annType == 3).toList());
    }
  }
}
