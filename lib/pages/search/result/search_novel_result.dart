/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 16:58:01
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-06 09:50:49
 * @FilePath: /yuseman_app/lib/app/pages/search/result/search_novel_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_item_view.dart';

import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'package:yuseman_app/http/api_service.dart';

import 'package:yuseman_app/model/search/search_res_model.dart';

import 'package:yuseman_app/pages/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchNovelResult extends StatefulWidget {
  final int searchType;

  const SearchNovelResult({super.key, required this.searchType});

  @override
  State<SearchNovelResult> createState() => _SearchNovelResult();
}

class _SearchNovelResult extends State<SearchNovelResult> {
  final _pageSize = 48;
  final PagingController<int, NovelModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();

  Future _initListData(int pageKey) async {
    final resp = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);

    final isLastPage = resp.fictionList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp.fictionList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp.fictionList, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    ever(searchvc.keyWord, (v) {
      _pagingController.refresh();
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => Future.sync(
        () => _pagingController.refresh(),
      ),
      child: PagedGridView(
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<NovelModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, value, index) {
          return NovelItemView(
            model: value,
            chapterNumber: _pagingController.itemList?.length ?? 0,
          );
        }),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 15.w,
            crossAxisCount: 3,
            childAspectRatio: 108 / 182),
      ),
    );
  }
}
