part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiStation on _Api {
  /// 获取视频频道
  Future<List<StationModel>?> fetchVideoStationList({
    required int classifyId,
    required int page,
    required int pageSize,
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/station/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: StationModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 频道-换一换
  Future<List<VideoBaseModel>?> fetchVideosChangeByStationId({
    required int stationId,
    required int page,
    required int pageSize,
  }) =>
      _fetchVideosByStationId(
        stationId: stationId,
        page: page,
        pageSize: pageSize,
      );

  /// 频道-更多
  Future<List<VideoBaseModel>?> fetchVideosMoreByStationId({
    required int stationId,
    required int sortType,
    required int page,
    required int pageSize,
  }) =>
      _fetchVideosByStationId(
        stationId: stationId,
        sortType: sortType,
        page: page,
        pageSize: pageSize,
      );

  /// 频道-获取视频
  Future<List<VideoBaseModel>?> _fetchVideosByStationId({
    required int stationId,
    VideoSortType? sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/station/queryVideoMore',
        queryMap: {
          'stationId': stationId,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
