import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ComicListByClassifyController extends GetxController {
  int classId = 0;

  String title = '';

  final orderTypes = [
    {"order": 1, "type": "最新"},
    {"order": 2, "type": "最热"},
    {"order": 3, "type": "喜欢"},
  ];

  String getUrl(int orderType) {
    return orderType == 3 ? "comics/like/list" : "comics/base/findList";
  }

  final PagingController<int, ComicCellModel> _pagingController =
      PagingController(firstPageKey: 1);

  late TabController tabController;

  final gameList = <ComicCellModel>[].obs;

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: orderTypes.length, vsync: vsync);
  }

  @override
  void onInit() {
    super.onInit();

    if (Get.parameters.isNotEmpty) {
      classId = int.parse(Get.parameters['classId'] ?? '0');
      title = Get.parameters['title'] ?? '';
    }

    _pagingController.addPageRequestListener((pageKey) {
      getComicListByCollection(pageKey);
    });
  }

  Future getComicListByCollection(int pageKey) async {
    final result = await httpInstance.get(
      url: "comics/base/findList",
      queryMap: {
        'classId': classId,
        'page': pageKey,
        'pageSize': 10,
        'orderType': orderTypes[0]['order'],
      },
    );

    if (result.length < 10) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }
}
