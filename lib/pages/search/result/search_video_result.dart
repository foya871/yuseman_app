/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 14:50:12
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-06 09:52:42
 * @FilePath: /yuseman_app/lib/app/pages/search/result/search_video_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';

import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/model/search/search_res_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/pages/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchVideoResult extends StatefulWidget {
  final int searchType;
  const SearchVideoResult({super.key, required this.searchType});

  @override
  State<SearchVideoResult> createState() => _SearchVideoResult();
}

class _SearchVideoResult extends State<SearchVideoResult> {
  final _pageSize = 50;
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();
  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);
    final isLastPage = videos.videoList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos.videoList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos.videoList, nextPageKey as int?);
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
      child: PagedMasonryGridView.count(
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          mainAxisSpacing: 9.w,
          crossAxisSpacing: 15.w,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {
            if (value.videoMark == 2) {
              return VideoBaseCell.smallVertical(
                value,
                videoListGetter: () => _pagingController.itemList ?? [],
              );
            }
            return VideoBaseCell.small(
              value,
              videoListGetter: () => _pagingController.itemList ?? [],
            );
          }),
          crossAxisCount: 2),
    );
  }
}
