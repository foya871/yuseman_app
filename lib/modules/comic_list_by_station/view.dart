import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

class ComicListByStationView extends StatefulWidget {
  const ComicListByStationView(
      {super.key, required this.stationId, required this.orderType});

  final int stationId;

  final int orderType;

  @override
  State<ComicListByStationView> createState() => _ComicListByStationViewState();
}

class _ComicListByStationViewState extends State<ComicListByStationView> {
  final int pageSize = 30;

  final PagingController<int, ComicCellModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    pagingController.addPageRequestListener((pageKey) {
      _getComicList(pageKey);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _getComicList(int pageKey) async {
    final resp = await Api.getComicListByStation(
        widget.stationId, widget.orderType, pageKey, pageSize);

    final isLastPage = resp.length < pageSize;

    if (isLastPage) {
      pagingController.appendLastPage(resp);
    } else {
      pagingController.appendPage(resp, pageKey + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        pagingController.refresh();
      },
      child: PagedMasonryGridView<int, ComicCellModel>(
        padding: EdgeInsets.only(top: 15.w),
        gridDelegateBuilder: ((childCount) =>
            const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            )),
        pagingController: pagingController,
        crossAxisSpacing: 9.w,
        mainAxisSpacing: 15.w,
        builderDelegate: PagedChildBuilderDelegate<ComicCellModel>(
          noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          },
          noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          },
          itemBuilder: (context, item, index) {
            return ComicCell(model: item);
          },
        ),
      ),
    );
  }
}
