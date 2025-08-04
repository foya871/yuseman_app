part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiPurchases on _Api {
  ///获取购买的合集列表
  Future<List<VideoBaseModel>> getUserPurCollectionList({
    int? mark,
    int? videoMark,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<VideoBaseModel> response = await httpInstance.post(
        url: 'bloggerCollection/userPurCollectionList',
        body: {
          'mark': mark,
          'videoMark': videoMark,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///获取购买的漫画记录
  Future<List<ComicCellModel>> getBuyComicsList({
    required int page,
    int pageSize = 20,
  }) async {
    final resp = await httpInstance.get(
      url: 'comics/buy/list',
      queryMap: {
        'page': page,
        'pageSize': pageSize,
      },
      complete: ComicCellModel.fromJson,
    );
    return resp ?? [];
  }

  ///获取购买的小说记录
  Future<List<NovelModel>> getBuyFictionList({
    required int page,
    int pageSize = 20,
  }) async {
    final resp = await httpInstance.get(
      url: 'fiction/buy/list',
      queryMap: {
        'page': page,
        'pageSize': pageSize,
      },
      complete: NovelModel.fromJson,
    );
    return resp ?? [];
  }

  ///用户购买的视频和动漫列表(1-视频 2-动漫)
  Future<List<VideoBaseModel>> getBuyVideoList({
    int? mark,
    required int page,
    int pageSize = 20,
  }) async {
    final resp = await httpInstance.get(
      url: 'video/userPurVideo',
      queryMap: {'page': page, 'pageSize': pageSize, 'mark': mark},
      complete: VideoBaseModel.fromJson,
    );
    return resp ?? [];
  }

  ///用户购买的帖子记录
  Future<List<CommunityModel>> getBuyCommunityList({
    required int page,
    int pageSize = 20,
  }) async {
    final resp = await httpInstance.get(
      url: 'community/dynamic/user/purList',
      queryMap: {'page': page, 'pageSize': pageSize},
      complete: CommunityModel.fromJson,
    );
    return resp ?? [];
  }

  ///用户购买的游戏记录
  Future<List<AdultGameModel>> getBuyGameList({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<AdultGameModel> response = await httpInstance.get(
        url: 'adultgame/getBuyGameRecord',
        queryMap: {
          "page": page,
          "pageSize": pageSize,
        },
        complete: AdultGameModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///用户购买的楼风记录
  Future<List<EngagementModel>> getBuyEngagementList({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<EngagementModel> response = await httpInstance.get(
        url: 'adultgame/getBuyGameRecord',
        queryMap: {
          "page": page,
          "pageSize": pageSize,
        },
        complete: EngagementModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }
}
