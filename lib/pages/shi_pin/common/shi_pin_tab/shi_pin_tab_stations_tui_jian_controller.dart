import '../../../../api/api.dart';
import '../../../../model/station_model.dart';
import 'shi_pin_tab_base_controller.dart';

const _pageSize = 50;
const _useObs = true;

class ShiPinTabStationsTuiJianController
    extends ShiPinTabBaseController<StationModel> {
  ShiPinTabStationsTuiJianController(super.classify);

  @override
  bool get useObs => _useObs;

  @override
  Future<List<StationModel>?> dataFetcher(int page, {required bool isRefresh}) {
    return Api.fetchVideoStationList(
      classifyId: classify.classifyId,
      page: page,
      pageSize: _pageSize,
      type: 1,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
