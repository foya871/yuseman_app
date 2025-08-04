part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiFavorites on _Api {

  ///动漫有了

  ///我的喜欢--小说
  Future<List<NovelModel>> getNovelLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<NovelModel> response = await httpInstance.get(
          url: 'fiction/like/list',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: NovelModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }


  ///我的喜欢--视频 1-视频 2-动漫
  Future<List<VideoBaseModel>> getVideoLikes({
    required int mark,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<VideoBaseModel> response = await httpInstance.get(
          url: 'video/userFavorites',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
            'mark': mark
          },
          complete: VideoBaseModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  ///我的喜欢--帖子
  Future<List<CommunityModel>> getCommunityLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<CommunityModel> response = await httpInstance.get(
          url: 'community/dynamic/userFavorite',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: CommunityModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }
  ///我的喜欢--女优
  Future<List<ActressModel>> getActressLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<ActressModel> response = await httpInstance.get(
          url: 'actress/myFavoriteList',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: ActressModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }
  ///我的喜欢--约炮
  Future<List<EngagementModel>> getMeetLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<EngagementModel> response = await httpInstance.get(
          url: 'meet/user/like/list',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: EngagementModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  //
}
