import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/utils/logger.dart';

import 'package:yuseman_app/model/novel/novel_chapter.dart';
import 'package:yuseman_app/model/novel/novel_details_model.dart';
import 'package:yuseman_app/services/user_service.dart';

class NovelDetailsPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();
  final getArguments = Get.arguments;

  ///
  ScrollController scrollController = ScrollController();
  late TabController tabController;
  var isTabBarPinned = false.obs;
  List<Tab> tabs = const [
    Tab(text: "推荐"),
    Tab(text: "互动点评"),
  ];
  var tabIndex = 0.obs;

  ///
  Rx<NovelDetailsModel> novelDetails = NovelDetailsModel().obs;
  RxList<NovelChapter> chapters = <NovelChapter>[].obs;
  var fictionId = 0;
  var isFavorited = false.obs;
  var isEnd = false.obs;
  var chapterNewNum = 0.obs;

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
    fictionId = getArguments['fictionId'] ?? 0;
    tabController.addListener(() {
      tabIndex.value = tabController.index;
    });
    getNovelDetails();
  }

  /// 小说详情
  getNovelDetails() async {
    try {
      final response = await Api.getNovelDetails(fictionId: fictionId);
      if (response != null) {
        novelDetails.value = response;
        chapterNewNum.value = novelDetails.value.chapterNewNum ?? 0;
        isFavorited.value = novelDetails.value.isLike ?? false;
        isEnd.value = novelDetails.value.end ?? false;
        chapters.value = novelDetails.value.chapters ?? [];
      }
    } catch (e) {
      logger.e(e);
    }
  }

  /// 收藏/取消收藏 小说
  novelFavoriteOrCancel() async {
    SmartDialog.showLoading(msg: '操作中...');
    bool isFavoritedTemp = !isFavorited.value;
    List<int> fictionIds = [fictionId];
    final response = await Api.novelFavoriteOrCancel(
        fictionId: fictionIds, isLike: isFavoritedTemp);
    if (response) {
      isFavorited.value = isFavoritedTemp;
    }
    SmartDialog.dismiss();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
