import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComicListByStationController extends GetxController
    with GetSingleTickerProviderStateMixin {
  int stationId = 0;
  String stationName = '';
  List<int> sortTypes = [1, 2, 3];
  List<String> sortTypeNames = ['最新', '推荐', '人气'];

  final int pageSize = 30;

  late TabController tabController;

  @override
  void onInit() {
    super.onInit();

    if (Get.parameters.isNotEmpty) {
      stationId = int.parse(Get.parameters['stationId']!);
      stationName = Get.parameters['stationName'] ?? '';
    }
    tabController = TabController(length: sortTypes.length, vsync: this);
  }
}
