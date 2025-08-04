import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_controller.dart';

const _useObs = true;
const _pageSize = 60;

class SoundAnimePageController
    extends BaseRefreshSimpleController<BloggerVideoCollectionModel> {
  @override
  bool get useObs => _useObs;

  @override
  Future<List<BloggerVideoCollectionModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.fetchSoundAnimeBloggerCollectionList(page: page, pageSize: _pageSize);

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
