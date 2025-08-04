part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiActress on _Api {
  // 女优频道列表
  Future<List<ActressVideoModel>?> fetchActressStationList(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
        url: 'actress/stationList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ActressVideoModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 全部女优列表
  Future<List<ActressModel>?> fetchActressList(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
        url: 'actress/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ActressModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 视频列表-女优详情
  Future<List<VideoBaseModel>?> fetchActressDetailVideoList({
    required int actressId,
    required int page,
    required int pageSize,
    required int sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'actress/detailsVideoList',
        queryMap: {
          'actressId': actressId,
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 女优详情
  Future<ActressModel?> fetchActressDetail(int actressId) async {
    try {
      final resp = await httpInstance.get(
        url: 'actress/details',
        queryMap: {'actressId': actressId},
        complete: ActressModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 收藏/取消女优
  Future<bool> toogleFavoriteActress(int actressId,
      {required bool favorite}) async {
    try {
      await httpInstance.post(
        url: 'actress/favoriteActress',
        body: {'actressId': actressId, 'type': favorite ? 0 : 1},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
