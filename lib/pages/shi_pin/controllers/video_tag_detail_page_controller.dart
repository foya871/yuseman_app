import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';

const _pageSize = 60;
const _useObs = true;

class VideoTagDetailPageController
    extends BaseRefreshSimpleController<VideoBaseModel> {
  late final int? classifyId; // 传入将调用不同的接口
  late final String tagsTitle;
  late final ClassifyMark mark;
  late final VideoMarkType? videoMark;

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    if (tagsTitle.isEmpty || mark == 0) {
      return Future.value();
    }
    if (classifyId != null) {
      return Api.fetchVideosByClassifyId(
        classifyId: classifyId!,
        page: page,
        pageSize: _pageSize,
        mark: mark,
        tagsTitle: tagsTitle,
      );
    }
    return Api.fetchVideosByTagsTitle(
      mark: mark,
      videoMark: videoMark,
      tagsTitle: tagsTitle,
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;

  @override
  void onInit() {
    super.onInit();
    tagsTitle = Utils.asType<String>(Get.arguments['tagsTitle'])!;
    mark = Utils.asType<ClassifyMark>(Get.arguments['mark'])!;
    videoMark = Utils.asType<VideoMarkType>(Get.arguments['videoMark']);
    classifyId = Utils.asType<int>(Get.arguments['classifyId']);
  }
}
