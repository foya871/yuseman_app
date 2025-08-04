/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-18 11:27:33
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-11 11:11:42
 * @FilePath: /yuseman_app/lib/app/modules/comic_category_mark_0_1/view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_station_cell/model.dart';

import 'package:yuseman_app/components/comic_station_cell_body/view.dart';
import 'package:yuseman_app/components/comic_station_cell_header/view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

class ComicCategoryMark01View extends StatefulWidget {
  const ComicCategoryMark01View({
    super.key,
    required this.categoryId,
    required this.classMark,
  });

  final int categoryId;
  final int classMark;
  @override
  State<ComicCategoryMark01View> createState() =>
      _ComicCategoryMark01ViewState();
}

class _ComicCategoryMark01ViewState extends State<ComicCategoryMark01View> {
  final PagingController<int, ComicStationCellModel> pagingController =
      PagingController(firstPageKey: 1);

  final int pageSize = 30;

  @override
  void initState() {
    super.initState();
    pagingController.addPageRequestListener((pageKey) {
      _getComicStations(pageKey);
    });
  }

  _getComicStations(int page) async {
    final resp = await Api.getComicStationListByCategory(
        widget.categoryId, page, pageSize);
    final isLastPage = resp.length < pageSize;

    if (isLastPage) {
      pagingController.appendLastPage(resp);
    } else {
      pagingController.appendPage(resp, page + 1);
    }
  }

// Image.asset(
//             AppImagePath.ann_close,
//             width: 25.w,
//           )
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => pagingController.refresh(),
        ),
        child: PagedListView<int, ComicStationCellModel>.separated(
          pagingController: pagingController,
          separatorBuilder: (context, index) {
            return SizedBox(height: 23.w);
          },
          // primary: true,
          builderDelegate: PagedChildBuilderDelegate<ComicStationCellModel>(
            noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            },
            noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            },
            itemBuilder: (context, item, index) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: ComicStationCellHeader(
                      stationId: item.stationId ?? 0,
                      stationName: item.stationName ?? '',
                      stationSubTile: item.stationSubTile ?? '',
                    ),
                  ),
                  SizedBox(height: 6.w),
                  ComicStationCellBody(station: item),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
