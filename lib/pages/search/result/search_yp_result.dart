/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 16:24:39
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-06 09:50:32
 * @FilePath: /yuseman_app/lib/app/pages/search/result/search_yp_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/model/engagement/engagement_model.dart';

import 'package:yuseman_app/pages/engagement/views/engagement_cell.dart';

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

class SearchYpResult extends StatefulWidget {
  final int searchType;

  const SearchYpResult({super.key, required this.searchType});

  @override
  State<SearchYpResult> createState() => _SearchYpResult();
}

class _SearchYpResult extends State<SearchYpResult> {
  final _pageSize = 50;
  final PagingController<int, EngagementModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();

  Future _initListData(int pageKey) async {
    final res = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);
    final isLastPage = res.meetUserList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(res.meetUserList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(res.meetUserList, nextPageKey as int?);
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
      child: PagedListView<int, EngagementModel>(
        padding: EdgeInsets.symmetric(vertical: 5.w),
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<EngagementModel>(
          noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          },
          noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          },
          itemBuilder: (context, item, index) => EngagementCell(
            data: item,
          ).marginBottom(10.w),
        ),
      ),
    );
  }
}
