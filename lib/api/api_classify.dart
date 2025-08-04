/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2024-09-25 09:47:19
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/src/http/api/api_classify.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiClassify on _Api {
  Future<List<ClassifyModel>?> fetchShiPinClasifyList(
          {ClassifyVideoMark? videoMark}) =>
      _fetchVideoClassifyList(
        mark: ClassifyMarkEnum.shiPin,
        videoMark: videoMark,
      );
  Future<List<ClassifyModel>?> fetchAnimeClasifyList() =>
      _fetchVideoClassifyList(mark: ClassifyMarkEnum.anime);

  /// classify的列表
  Future<List<ClassifyModel>?> _fetchVideoClassifyList(
      {required ClassifyMark mark, ClassifyVideoMark? videoMark}) async {
    try {
      final resp = await httpInstance.get<ClassifyModel>(
        url: 'video/classify/list',
        queryMap: {'mark': mark, 'videoMark': videoMark},
        complete: ClassifyModel.fromJson,
      );
      final list = (resp ?? []) as List<ClassifyModel>;
      for (final e in list) {
        e.setMark(mark);
      }
      return list;
    } catch (e) {
      return null;
    }
  }

  /// 获取classify下的频道
  Future<List<StationModel>?> fetchStationsByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<StationModel>(
        url: '/video/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: StationModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
