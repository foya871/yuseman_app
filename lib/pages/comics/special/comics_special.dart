/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 20:08:19
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-12-11 09:54:59
 * @FilePath: /yuseman_app/lib/app/pages/comics/special/comics_special.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/comic_station_cell/model.dart';
import 'package:yuseman_app/components/comic_station_cell_body/view.dart';
import 'package:yuseman_app/components/comic_station_cell_header/view.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/extension.dart';

class ComicsSpecial extends StatefulWidget {
  const ComicsSpecial({super.key});

  @override
  State<StatefulWidget> createState() => _ComicsSpecial();
}

class _ComicsSpecial extends State<ComicsSpecial> {
  final _pageSize = 48;
  final PagingController<int, ComicStationCellModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final resp = await httpInstance.get<ComicStationCellModel>(
        url: 'comics/station/getComicsTopicStations',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: ComicStationCellModel.fromJson);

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
          title: const Text('专题'),
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: KeepAliveWrapper(
          child: RefreshIndicator(
            onRefresh: () => Future.sync(
              () => _pagingController.refresh(),
            ),
            child: PagedListView<int, ComicStationCellModel>(
              pagingController: _pagingController,
              builderDelegate: PagedChildBuilderDelegate<ComicStationCellModel>(
                  noMoreItemsIndicatorBuilder: (_) {
                return const NoMore();
              }, noItemsFoundIndicatorBuilder: (_) {
                return const NoData();
              }, itemBuilder: (context, item, index) {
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
                ).paddingBottom(15.w);
              }),
            ),
          ),
        ));
  }
}
