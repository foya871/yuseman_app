part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 根据classify 查询视频
  Future<List<VideoBaseModel>?> fetchVideosByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
    required ClassifyMark mark,
    String? tagsTitle,
    int? collectionId,
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getByClassifyId',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyId': classifyId,
          'sortType': sortType,
          'mark': mark,
          'tagTitle': tagsTitle, // tagTitle~
          'collectionId': collectionId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // // 根据tagsTitle 查询视频
  // Future<List<VideoBaseModel>?> fetchVideosByTagsTitle({
  //   required String tagsTitle,
  //   required int page,
  //   required int pageSize,
  //   required ClassifyMark mark,
  //   int? sortType,
  // }) async {
  //   try {
  //     final resp = await httpInstance.get(
  //       url: 'video/getByTagsTitle',
  //       queryMap: {
  //         'page': page,
  //         'pageSize': pageSize,
  //         'tagsTitle': tagsTitle,
  //         'sortType': sortType,
  //         'mark': mark,
  //       },
  //       complete: VideoBaseModel.fromJson,
  //     );
  //     return resp ?? [];
  //   } catch (e) {
  //     return null;
  //   }
  // }

  // 查询专题下的视频
  Future<List<VideoBaseModel>?> fetchVideosByChoice(
      {required int choiceId,
      required int page,
      required int pageSize,
      required int sortType}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getByChoice',
        queryMap: {
          'choiceId': choiceId,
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

  // 查询合集下的视频
  Future<BloggerCollectionVideoListResp?> fetchVideosByCollection({
    required int collectionId,
    required int page,
    required int pageSize,
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getByCollection',
        queryMap: {
          'collectionId': collectionId,
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: BloggerCollectionVideoListResp.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<TagsModel>?> fetchVideoTagsList(
          {required int page, required int pageSize}) =>
      _fetchTagsList(
        mark: 1,
        page: page,
        pageSize: pageSize,
      );

  Future<List<TagsModel>?> _fetchTagsList({
    required int mark,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tags/list',
        queryMap: {
          'mark': mark,
          'page': page,
          'pageSize': pageSize,
        },
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询标签下视频
  Future<List<VideoBaseModel>?> fetchVideosByTagsTitle({
    required int mark,
    VideoMarkType? videoMark,
    int? sortType,
    required String tagsTitle,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getByTagsTitle',
        queryMap: {
          'mark': mark,
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          'tagsTitle': tagsTitle,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
