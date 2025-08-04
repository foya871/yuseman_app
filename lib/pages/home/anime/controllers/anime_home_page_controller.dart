import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';

import '../../../../api/api.dart';
import '../../../../model/classify/classify_models.dart';

class AnimeHomePageController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  RxList<ClassifyModel> classifyList = <ClassifyModel>[].obs;
  late final TabController tabController;
  var tabIsInIt = false.obs;

  void fetchClassify() async {
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchAnimeClasifyList();
    if (resp == null) {
      change(null, status: RxStatus.error());
    } else if (resp.isEmpty) {
      change(null, status: RxStatus.empty());
    } else {
      classifyList.assignAll(resp);
      tabController = TabController(length: classifyList.length, vsync: this);
      for (final e in classifyList) {
        ShiPinTabFactory.bind(e);
      }
      change(null, status: RxStatus.success());
      tabIsInIt.value = true;
    }
  }

  @override
  void onInit() {
    fetchClassify();
    super.onInit();
  }
}
