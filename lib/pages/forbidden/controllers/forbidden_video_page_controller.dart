import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/station_model.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';

const _pageSize = 20;

class ForbiddenVideoPageController extends GetxController
    with BaseRefreshPageCounter {
  var videos = <StationModel>[].obs;
  var shouldShowDialog = false.obs;

  @override
  void onInit() {
    onRefresh();
    super.onInit();
  }

  Future<IndicatorResult> onRefresh() async {
    shouldShowDialog.value = true;
    resetPage();
    final result = await Api.getStationList(
      page: page,
      pageSize: _pageSize,
    );
    if (result == null) {
      shouldShowDialog.value = false;
      return IndicatorResult.fail;
    }
    incPage();
    _setList(result);
    shouldShowDialog.value = false;
    return IndicatorResult.success;
  }

  Future<IndicatorResult> onLoad() async {
    final result = await Api.getStationList(
      page: page,
      pageSize: _pageSize,
    );
    if (result == null) {
      return IndicatorResult.fail;
    }

    _addList(result);
    if (result.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<StationModel>? list) {
    videos.clear();
    _addList(list);
  }

  void _addList(List<StationModel>? list) {
    if (null != list && list.isNotEmpty) {
      videos.addAll(list);
    }
  }
}
