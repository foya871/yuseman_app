part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiChoice on _Api {
  // 获取视频专题列表
  Future<List<ChoiceBaseModel>?> fetchVideoChoiceList(
          {required int page, required int pageSize}) =>
      _fetchChoiceList(
        mark: ChoiceMarkEnum.video,
        page: page,
        pageSize: pageSize,
      );

  // 获取动漫专题列表
  Future<List<ChoiceBaseModel>?> fetchAnimeChoiceList(
          {required int page, required int pageSize}) =>
      _fetchChoiceList(
        mark: ChoiceMarkEnum.anime,
        page: page,
        pageSize: pageSize,
      );

  // 获取专题列表
  Future<List<ChoiceBaseModel>?> _fetchChoiceList(
      {required int mark, required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/choice/list',
        queryMap: {
          'mark': mark,
          'page': page,
          'pageSize': pageSize,
        },
        complete: ChoiceBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
