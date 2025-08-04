/*
 * @Author: wangdazhuang
 * @Date: 2024-11-25 11:52:22
 * @LastEditTime: 2024-11-25 16:03:35
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/short/discover/short_discover_list_controller.dart
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';

class RecordsVideoPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final int searchType;
  RecordsVideoPageController({required this.searchType});

  ///数据源
  List<VideoBaseModel> items = List<VideoBaseModel>.of([]);
  final _pageSize = 50;
  @override
  void onInit() {
    onRefresh();
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.getUserWatchRecords<VideoBaseModel>(
        page: page, searchType: searchType, complete: VideoBaseModel.fromJson);

    _setList(resp);
    incPage();
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final resp = await Api.getUserWatchRecords<VideoBaseModel>(
        page: page, searchType: searchType, complete: VideoBaseModel.fromJson);

    _addList(resp);
    if (resp.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  _setList(List<VideoBaseModel> temp) {
    items.clear();
    _addList(temp);
  }

  void _addList(List<VideoBaseModel>? list) {
    if (null != list && list.isNotEmpty) {
      items.addAll(list);
      update();
    }
  }
}
