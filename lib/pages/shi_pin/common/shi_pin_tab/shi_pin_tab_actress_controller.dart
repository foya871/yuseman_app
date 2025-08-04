import 'package:easy_refresh/easy_refresh.dart';
import 'package:yuseman_app/utils/consts.dart';

import 'package:yuseman_app/components/base_refresh/simple_data_keeper.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/actress/actress_models.dart';
import 'shi_pin_tab_base_controller.dart';

const _pageSize = 60;
const _useObs = true;

class ShiPinActressListTitlePlaceHolder {}

class ShiPinTabActressController extends ShiPinTabCustomController {
  ShiPinTabActressController(super.classify);
  final actressVideos = SimpleDataKeeper<ActressVideoModel>(_useObs);
  final actressList = SimpleDataKeeper<ActressModel>(_useObs);

  void _initShowV() {
    for (var i = 0; i < 4 && i < actressVideos.data.length; i++) {
      actressVideos.data[i].showV = true;
    }
    for (var i = 0; i < 4 && i < actressList.data.length; i++) {
      actressList.data[i].showV = true;
    }
  }

  Future<IndicatorResult> onRefresh() async {
    if (actressVideos.hasMore) {
      final resp = await Api.fetchActressStationList(
        page: Consts.pageFirst,
        pageSize: _pageSize,
      );
      if (resp == null) return IndicatorResult.fail;
      actressVideos.onRefreshSuccess(resp, noMore: resp.length < _pageSize);
    }
    if (actressVideos.noMore) {
      final resp = await Api.fetchActressList(
        page: Consts.pageFirst,
        pageSize: _pageSize,
      );
      if (resp == null) return IndicatorResult.fail;
      actressList.onRefreshSuccess(resp, noMore: resp.length < _pageSize);
    }
    _initShowV();
    return IndicatorResult.success;
  }

  Future<IndicatorResult> onLoad() async {
    if (actressVideos.hasMore) {
      final resp = await Api.fetchActressStationList(
        page: actressVideos.page,
        pageSize: _pageSize,
      );
      if (resp == null) return IndicatorResult.fail;
      actressVideos.onLoadSuccess(resp, noMore: resp.length < _pageSize);
    }
    if (actressVideos.noMore) {
      final resp = await Api.fetchActressList(
        page: actressList.page,
        pageSize: _pageSize,
      );
      if (resp == null) return IndicatorResult.fail;
      actressList.onLoadSuccess(resp, noMore: resp.length < _pageSize);
    }
    if (actressList.noMore) {
      return IndicatorResult.noMore;
    }
    return IndicatorResult.success;
  }
}
