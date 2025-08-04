import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComicListByTagController extends GetxController
    with GetSingleTickerProviderStateMixin {
  int tagId = 0;
  String tagName = '';

  List<int> sortTypes = [0, 1, 2];
  List<String> sortTypeNames = ['最新', '推荐', '人气'];
  final int pageSize = 30;

  late TabController tabController;

  @override
  void onInit() {
    super.onInit();
    if (Get.parameters.isNotEmpty && Get.parameters['tagId'] != null) {
      tagId = int.parse(Get.parameters['tagId'] ?? '0');
      tagName = Get.parameters['tagName'] ?? '';
    }
    tabController = TabController(length: sortTypes.length, vsync: this);
  }
}
