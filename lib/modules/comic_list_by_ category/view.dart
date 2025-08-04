/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-02 15:46:32
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-02 15:50:03
 * @FilePath: /yuseman_app/lib/app/modules/comic_list_by_ category/view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';

class ComicListByCategoryView extends StatefulWidget {
  const ComicListByCategoryView(
      {super.key, required this.categoryId, required this.orderType});

  final int categoryId;

  final int orderType;

  @override
  State<ComicListByCategoryView> createState() =>
      _ComicListByCategoryViewState();
}

class _ComicListByCategoryViewState extends State<ComicListByCategoryView> {
  final int pageSize = 48;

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
    final resp = await httpInstance.get(
      url: 'comics/base/findList',
      queryMap: {
        'page': pageKey,
        'pageSize': pageSize,
        'categoryId': widget.categoryId,
        'orderType': widget.orderType,
      },
      complete: ComicCellModel.fromJson,
    );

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
      child: PagedGridView(
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<ComicCellModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, value, index) {
          return ComicCell(
            model: value,
          );
        }),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 15.w,
            crossAxisCount: 3,
            childAspectRatio: 108 / 185),
      ),
    );
  }
}
