/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 15:53:58
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-06 09:51:07
 * @FilePath: /yuseman_app/lib/app/pages/search/result/search_game_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/model/game/adult_game_model.dart';
import 'package:yuseman_app/components/adult_game_cell/view.dart';

import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';

import 'package:yuseman_app/http/api_service.dart';

import 'package:yuseman_app/model/search/search_res_model.dart';

import 'package:yuseman_app/pages/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/utils/extension.dart';

class SearchGameResult extends StatefulWidget {
  final int searchType;

  const SearchGameResult({super.key, required this.searchType});

  @override
  State<SearchGameResult> createState() => _SearchGameResult();
}

class _SearchGameResult extends State<SearchGameResult> {
  final _pageSize = 50;
  final PagingController<int, AdultGameModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();

  Future _initListData(int pageKey) async {
    final dynamic = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);
    final isLastPage = dynamic.adultGameResList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(dynamic.adultGameResList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(
          dynamic.adultGameResList, nextPageKey as int?);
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
      child: PagedListView<int, AdultGameModel>(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<AdultGameModel>(
          noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          },
          noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          },
          itemBuilder: (context, item, index) => AdultGameCell(
            model: item,
          ).marginBottom(15.w),
        ),
      ),
    );
  }
}
