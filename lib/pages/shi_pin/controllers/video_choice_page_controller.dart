import 'package:yuseman_app/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/choice/choice_models.dart';

const _pageSize = 60;
const _useObs = true;

class VideoChoicePageController
    extends BaseRefreshSimpleController<ChoiceBaseModel> {
  @override
  bool get useObs => _useObs;

  @override
  Future<List<ChoiceBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideoChoiceList(page: page, pageSize: _pageSize);
  }

  @override
  bool noMoreChecker(List<ChoiceBaseModel> resp) => resp.length < _pageSize;
}
