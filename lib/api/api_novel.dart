part of 'api.dart';

extension ApiNovel on _Api {
  ///获取小说分类
  Future<List<NovelClassifyModel>> getNovelCategories() async {
    try {
      List<NovelClassifyModel> response = await httpInstance.get(
          url: 'fiction/other/tagList',
          complete: NovelClassifyModel.fromJson,
          queryMap: {'classifyFlag': true});
      return response;
    } catch (e) {
      return [];
    }
  }

  /// 获取小说列表
  /// [classId] 分类ID
  /// [sortType] 排序ID 排序方式： 1-最新 2-推荐 3-排行榜，默认1
  /// [tagId] 标签ID
  Future<List<NovelModel>> getNovelList({
    int? classId,
    int? sortType,
    int? tagId,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<NovelModel> response = await httpInstance.post(
        url: 'fiction/base/findList',
        body: {
          'classId': classId,
          'sortType': sortType,
          'tagId': tagId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  /// 获取小说Tag获取列表
  /// [tagId] 标签ID
  Future<List<NovelModel>> getNovelListByTag({
    int? tagId,
    required int page,
    int pageSize = 21,
  }) async {
    try {
      List<NovelModel> response = await httpInstance.get(
        url: 'fiction/base/findListByTag',
        queryMap: {
          'tagId': tagId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  /// 小说详情
  Future<NovelDetailsModel?> getNovelDetails({
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/info',
        queryMap: {
          'fictionId': fictionId,
        },
        complete: NovelDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// 小说章节详情(小说内容)
  Future<NovelChaptersDetailsModel?> getNovelChapterDetails({
    required int fictionId,
    int? chapterId,
    int? chapterNum,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/chapterInfo',
        queryMap: {
          'fictionId': fictionId,
          'chapterId': chapterId,
          'chapterNum': chapterNum,
        },
        complete: NovelChaptersDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// 根据小说获取推荐小说列表
  Future<List<NovelModel>> getNovelRecommendations({
    required int fictionId,
    required int page,
    int pageSize = 21,
  }) async {
    try {
      List<NovelModel> response = await httpInstance.get(
        url: 'fiction/base/getRec',
        queryMap: {
          'fictionId': fictionId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  /// 根据小说获取评论列表
  Future<List<CommentModel>> getNovelCommentList({
    required int fictionId,
    required int page,
    int pageSize = 20,
    int? parentId,
  }) async {
    try {
      List<CommentModel> response = await httpInstance.get(
        url: 'fiction/commentList',
        queryMap: {
          'fictionId': fictionId,
          'page': page,
          'pageSize': pageSize,
          'parentId': parentId,
        },
        complete: CommentModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  Future<CommentModel?> postNovelComment({
    required int fictionId,
    required String content,
    int? parentId,
    int? topId,
    String? img,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'fiction/saveComment',
        body: {
          "fictionId": fictionId,
          "content": content,
          "parentId": parentId,
          "img": img,
          "topId": topId
        },
        complete: CommentModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  /// 收藏/取消收藏 小说
  Future<bool> novelFavoriteOrCancel({
    required List<int> fictionId,
    required bool isLike,
  }) async {
    try {
      await httpInstance.post(
        url: 'fiction/like/submit',
        body: {
          'fictionIds': fictionId,
          'isLike': isLike,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
