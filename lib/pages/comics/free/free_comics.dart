/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 19:55:25
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-28 15:52:05
 * @FilePath: /yuseman_app/lib/app/pages/comics/free/free_comics.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';

class FreeComics extends StatefulWidget {
  final String title;
  const FreeComics({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _FreeComics();
}

class _FreeComics extends State<FreeComics> {
  final _pageSize = 48;
  final PagingController<int, ComicCellModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    var baseurl = widget.title == '完结' ? 'getCompletedComics' : 'getFreeComics';
    final resp = await httpInstance.get<ComicCellModel>(
        url: 'comics/base/$baseurl',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: ComicCellModel.fromJson);

    final isLastPage = resp.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(widget.title),
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: KeepAliveWrapper(
          child: RefreshIndicator(
            onRefresh: () => Future.sync(
              () => _pagingController.refresh(),
            ),
            child: PagedGridView(
              showNewPageProgressIndicatorAsGridChild: false,
              showNewPageErrorIndicatorAsGridChild: false,
              showNoMoreItemsIndicatorAsGridChild: false,
              pagingController: _pagingController,
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.w),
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
          ),
        ));
  }
}
