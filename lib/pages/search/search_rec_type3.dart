/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 09:25:42
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-22 16:41:57
 * @FilePath: /yuseman_app/lib/app/pages/search/search_rec_type1.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/model/search/search_rec_model.dart';
import 'package:yuseman_app/components/comic_cell/comic_cell.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';

class SearchRecType3 extends StatefulWidget {
  final int searchType;
  const SearchRecType3({super.key, required this.searchType});

  @override
  State<StatefulWidget> createState() => _SearchRecType3();
}

class _SearchRecType3 extends State<SearchRecType3> {
  final PagingController<int, ComicCellModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData() async {
    final comics = await httpInstance.get<SearchRecModel>(
        url: '/search/recommend',
        queryMap: {
          'searchType': widget.searchType,
        },
        complete: SearchRecModel.fromJson);

    _pagingController.appendLastPage(comics.comicsList ?? []);
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData();
    });

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: PagedGridView(
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: _pagingController,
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
