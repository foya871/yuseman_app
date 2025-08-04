/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2024-12-04 15:20:47
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/api/api_player.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiPlayer on _Api {
  /// 上传观影记录
  Future uploadWatchRc(
      {required int duration,
      ////观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
      required int lookType,
      required int videoId,

      ///进度(视频看到多少秒)
      required int progress}) async {
    try {
      await httpInstance.post(
        url: 'video/addStatisticsTimes',
        body: {
          'videoId': videoId,
          'duration': duration,
          "lookType": lookType,
          "progress": progress
        },
      );
    } catch (_) {}
  }

  /// 获取classify下的视频
  Future<List<VideoBaseModel>?> fetchShortVideoListByClassifyId({
    required int page,
    required int pageSize,

    ///排序：1-推荐 2-最新 3-周热 4-热销 5-最多收藏 6-随机排序
    required int sortType,

    ///标识：1-视频 2-动漫
    required int mark,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryShortVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          "mark": mark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///推荐视频
  // Future<List<int>?> fetchRcommendVideoList({
  //   required int page,
  //   required int pageSize,
  // }) async {
  //   try {
  //     final resp = await httpInstance.get(
  //       url: 'video/getRecommendVideo',
  //       queryMap: {
  //         'page': page,
  //         'pageSize': pageSize,
  //         "mark": 1,
  //       },
  //     );
  //     return resp ?? [];
  //   } catch (e) {
  //     return null;
  //   }
  // }

  ///购买视频
  Future<bool?> buyVideoAction({required int videoId}) async {
    try {
      await httpInstance
          .post(url: 'tran/pur/video', body: {"videoId": videoId});
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 获取视频详情
  Future<VideoDetail?> fetchShortVideoDetail({
    required int videoId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoDetail>(
        url: 'video/getVideoById',
        queryMap: {"videoId": videoId},
        complete: VideoDetail.fromJson,
      );
      return resp ?? VideoDetail.fromJson({});
    } catch (e) {
      return null;
    }
  }

  /// 关注或者取关某人
  Future<bool> focusAction(
      {required int userId, required bool attention}) async {
    try {
      await httpInstance.post(
        url: attention ? 'user/attention/cancel' : 'user/attention',
        body: {"toUserId": userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 获取猜你喜欢
  Future<List<VideoBaseModel>?> fetchGuessLikeVideoList({
    required int videoId,

    ///标识：1-视频 2-动漫 3-有声漫
    required int mark,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/guessLike',
        queryMap: {"videoId": videoId},
        complete: VideoBaseModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///线路CDN列表
  Future<List<CdnRsp>?> fetchCdnLines() async {
    try {
      final resp = await httpInstance.get<CdnRsp>(
        url: 'video/cdn/cdnList',
        complete: CdnRsp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///点赞视频评论
  Future<bool> likeVideoComment(
      {required bool toLike, required int commentId}) async {
    try {
      await httpInstance.post(
        url: toLike ? 'video/comment/saveLike' : 'video/comment/unLike',
        body: {"commentId": commentId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 获取收藏或者购买的视频
  Future<List<VideoBaseModel>?> fetchBuyedOrLikeShortVideoList(
      {required int page,
      required int pageSize,
      required int userId,
      required bool isBuy}) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: isBuy ? 'video/userPurVideo' : 'video/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'userId': userId,
          "videoMark": 2
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 视频反馈
  /// reasonType :反馈原因分类：1-不能播放 2-内容不符 3-视频卡顿
  Future<bool> feedbBackVideo(
      {required int reasonType, required int videoId}) async {
    try {
      await httpInstance.post<VideoBaseModel>(
        url: 'video/feedback',
        body: {
          'reasonType': reasonType,
          'videoId': videoId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///购买视频
  Future<bool> buyVideo({required int videoId}) async {
    try {
      await httpInstance
          .post(url: "tran/pur/video", body: {"videoId": videoId});
      return true;
    } catch (_) {
      return false;
    }
  }

  ///收藏合集
  Future<bool> likeCollection(
      {required int collectionId, required bool isLike}) async {
    try {
      await httpInstance.post(
        url: "bloggerCollection/favoriteCollection",
        body: {"collectionId": collectionId, "type": isLike ? 1 : 0},
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  ///收藏视频
  Future<bool> favoriteVideoAction(
      {required int videoId, required bool isLike}) async {
    try {
      await httpInstance.post(
          url: isLike ? "video/favoriteVideo" : 'video/cancelVideoFavorite',
          body: {"videoId": videoId});
      return true;
    } catch (_) {
      return false;
    }
  }

  ///获取视频信息
  Future<VideoDetail?> fetchVideoById({required int videoId}) async {
    try {
      final resp = await httpInstance.get<VideoDetail>(
          url: "video/getVideoById",
          complete: VideoDetail.fromJson,
          queryMap: {"videoId": videoId});
      if (resp is VideoDetail == false || resp == null) {
        return null;
      }
      return resp;
    } catch (_) {
      return null;
    }
  }

  ///观影劵购买
  Future<GoldWatchNumBuyVideoResp?> buyVideoWithGoldNumber(
      {required int videoId}) async {
    try {
      final resp = await httpInstance.post<GoldWatchNumBuyVideoResp>(
        url: "video/useVideoCoupon",
        complete: GoldWatchNumBuyVideoResp.fromJson,
        body: {"videoId": videoId},
      );
      if (resp is GoldWatchNumBuyVideoResp == false || resp == null) {
        return null;
      }
      return resp;
    } catch (_) {
      return null;
    }
  }
}
