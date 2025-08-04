import 'package:yuseman_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final BaseRefreshTabIndexKey tabKey;
  final int sortType;
  final int? mark;

  _DataKeeper({
    required this.tabKey,
    required this.mark,
    required this.sortType,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchShortVideoListByClassifyId(
      pageSize: _pageSize,
      page: page,
      sortType: sortType,
      mark: mark ?? 1,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;
}

class ShortDiscoverPageController extends BaseRefreshDefaultTabController {
  static final tabs = ["推荐", "最新", "周热", "热销", "最多收藏", "随机排序"];
  static int getSortType(int index) => index + 1;

  ///标识：1-视频 2-动漫
  int? _mark;

  @override
  bool get useObs => _useObs;

  void setMark(int mark) => _mark = mark;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tabKey: tabKey,
      mark: _mark,
      sortType: getSortType(key.index),
    );
  }
}
