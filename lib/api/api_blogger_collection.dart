part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiBloggerCollection on _Api {
  // 合集列表-视频
  Future<List<BloggerVideoCollectionModel>?> fetchVideoBloggerCollectionList({
    required int page,
    required int pageSize,
    required int videoMark,
  }) =>
      _fetchBloggerCollectionList(
        mark: 1,
        page: page,
        pageSize: pageSize,
        videoMark: videoMark,
      );

  // 合集列表-动漫
  Future<List<BloggerVideoCollectionModel>?> fetchAnimeBloggerCollectionList({
    required int page,
    required int pageSize,
  }) =>
      _fetchBloggerCollectionList(
        mark: 2,
        page: page,
        pageSize: pageSize,
      );

  // 合集列表-有声漫
  Future<List<BloggerVideoCollectionModel>?>
      fetchSoundAnimeBloggerCollectionList({
    required int page,
    required int pageSize,
  }) =>
          _fetchBloggerCollectionList(
            mark: 3,
            page: page,
            pageSize: pageSize,
          );

  // 合集列表
  Future<List<BloggerVideoCollectionModel>?> _fetchBloggerCollectionList({
    required int mark,
    required int page,
    required int pageSize,
    int? videoMark,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'bloggerCollection/list',
        queryMap: {
          'mark': mark,
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
        },
        complete: BloggerVideoCollectionModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 购买合集
  Future<BaseRespModel> buyBloggerCollection(int collectionId) async {
    return await ApiCode.warp(
      httpInstance.post(
        url: 'bloggerCollection/tran/pur/collection',
        body: {'collectionId': collectionId},
      ),
    );
  }

  //据视频分类查询合集列表
  Future<List<BloggerVideoCollectionModel>?> getBloggerCollectionByClassify({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'bloggerCollection/getByClassify',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: BloggerVideoCollectionModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
