part of 'api.dart';

extension ApiComics on _Api {
  Future<List<ComicCategoryCellModel>?> fetchHomeComicCategory() async {
    final resp = await httpInstance.get<ComicCategoryCellModel>(
      url: 'comics/other/categoryList',
      complete: ComicCategoryCellModel.fromJson,
    );
    return resp ?? [];
  }

  ///>>>>>>>>>>>>>>>>>许愿>>>>>>>>>>>>>>>>>>>

  ///获取许愿历史榜单
  Future<List<WishComicsModel>> getWishHistory({required int page}) async {
    try {
      final response = await httpInstance.get(
        url: "comics/wishFountainHistory",
        queryMap: {
      "page":page,
      "pageSize": 20,
      },
        complete: WishComicsModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取许愿当期榜单
  Future<List<WishRankingModel>> getWishFountain({required int page}) async {
    try {
      final response = await httpInstance.get(
        url: "comics/wishFountain",
        queryMap: {
          "page": page,
          "pageSize": 20,
        },
        complete: WishRankingModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///许愿池助力
  Future<bool> wishHelp({
    required int wishId,
  }) async {
    try {
      final response = await httpInstance.post(
        url: "comics/supportPool",
        body: {
          "wishId": wishId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///许愿
  Future<bool> submitWishPool({
    required String comicsTitle,
    required String recommendationReason,
  }) async {
    try {
      final response = await httpInstance.post(
        url: "comics/submitWishPool",
        body: {
          "comicsTitle": comicsTitle,
          "recommendationReason": recommendationReason,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///<<<<<<<<<<<<<<<<<许愿<<<<<<<<<<<<<<<<<<<<
  Future<List<ComicStationCellModel>?> fetchHomeComicStationList(int categoryId,
      int page,) async {
    final resp = await httpInstance.get(
      url: 'comics/other/stationList',
      queryMap: {
        'categoryId': categoryId,
        'page': page,
        'pageSize': 30,
      },
      complete: ComicStationCellModel.fromJson,
    );
    return resp ?? [];
  }

  ///获取漫画详情
  Future<ComicDetailModel?> getComicDetail(int comicId) async {
    final resp = await httpInstance.get(
      url: 'comics/base/info',
      queryMap: {'comicsId': comicId},
      complete: ComicDetailModel.fromJson,
    );
    return resp;
  }

  ///获取漫画推荐
  Future<List<ComicCellModel>> getComicRecommend(int comicId) async {
    final resp = await httpInstance.get(
      url: 'comics/base/getRec',
      queryMap: {'comicsId': comicId},
      complete: ComicCellModel.fromJson,
    );
    return resp ?? [];
  }

  ///提交评论
  Future<bool> submitComment(int comicsId, int starRating,
      String suggestion) async {
    final response = await httpInstance.post(url: 'comics/rate', body: {
      'comicsId': comicsId,
      'starRating': starRating,
      'suggestion': suggestion
    });
    return response ?? false;
  }

  Future<List<ComicCellModel>> getComicListByTag(int tagId, int orderType,
      int page, int pageSize) async {
    final resp = await httpInstance.get(
      url: 'comics/base/findListByTag',
      queryMap: {
        'tagId': tagId,
        'orderType': orderType,
        'page': page,
        'pageSize': pageSize
      },
      complete: ComicCellModel.fromJson,
    );
    return resp ?? [];
  }

  ///获取漫画滚动公告
  Future<List<ComicMarqueeAnnCellModel>> getComicMarqueeAnn() async {
    final resp = await httpInstance.get(
      url: 'comics/marqueeAnnList',
      complete: ComicMarqueeAnnCellModel.fromJson,
    );
    return resp ?? [];
  }

  ///漫画购买
  Future<bool> comicPurchase(int comicsId) async {
    final response = await httpInstance
        .post(url: 'comics/tran/pur', body: {'comicsId': comicsId});
    return response ?? false;
  }

  ///获取漫画评论
  Future<List<ComicCommendCellModel>> getComicCommentList(int comicsId,
      int page, int pageSize, int? parentId) async {
    Map<String, dynamic> queryMap = {
      'comicsId': comicsId,
      'page': page,
      'pageSize': pageSize,
    };
    if (parentId != null) {
      queryMap['parentId'] = parentId;
    }

    final resp = await httpInstance.get(
      url: 'comics/comment/commentList',
      queryMap: queryMap,
      complete: ComicCommendCellModel.fromJson,
    );
    return resp ?? [];
  }

  ///发送漫画评论
  Future<void> sendComicComment(Map<String, dynamic> body) async {
    await httpInstance.post(
      url: 'comics/comment/saveComment',
      body: body,
    );
  }
}
