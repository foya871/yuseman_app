import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'discover/short_discover_page_controller.dart';
import 'short_video_play/short_video_player_controller.dart';

class DouYinMainPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final tabs = ['推荐', '发现'].obs;
  final currentIndex = 0.obs;

  late TabController controller;
  @override
  void onInit() {
    _initSubControllers();
    controller = TabController(length: tabs.length, vsync: this);
    controller.addListener(() {
      currentIndex.value = controller.index;
      if (currentIndex.value == 1) {
        final vc = Get.find<ShortVideoPlayerController>(
            tag: ShortVideoPlayTypeValue.recommend);
        vc.chewieController?.pause();
      }
    });
    super.onInit();
  }

  void _initSubControllers() {
    final mark = int.tryParse(Get.parameters["type"] ?? '') ?? 1;
    Get.find<ShortDiscoverPageController>().setMark(mark);
    Get.find<ShortVideoPlayerController>(tag: ShortVideoPlayTypeValue.recommend)
        .setMark(mark);
  }
}
