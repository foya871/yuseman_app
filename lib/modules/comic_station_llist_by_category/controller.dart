import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_station_cell/model.dart';

class ComicStationListByCategoryController extends GetxController {
  RxList<ComicStationCellModel> stations = <ComicStationCellModel>[].obs;

  // var page = 1.obs;
  final int pageSize = 30;

  final PagingController<int, ComicStationCellModel> pagingController =
      PagingController(firstPageKey: 1);

  final int categoryId;

  ComicStationListByCategoryController({required this.categoryId});

  @override
  void onInit() {
    super.onInit();
    // getComicStations(categoryId);
    pagingController.addPageRequestListener((pageKey) {
      getComicStations(pageKey);
    });
  }

  @override
  void refresh() {
    pagingController.refresh();
  }

  getComicStations(int page) async {
    final resp =
        await Api.getComicStationListByCategory(categoryId, page, pageSize);
    final isLastPage = resp.length < pageSize;

    if (isLastPage) {
      pagingController.appendLastPage(resp);
    } else {
      pagingController.appendPage(resp, page + 1);
    }
  }
}
