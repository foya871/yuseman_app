/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 14:04:15
 * @FilePath: /yuseman_app/lib/app/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:get/get.dart';
import 'package:yuseman_app/model/ai/ai_models.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/model/choice/choice_models.dart';
import 'package:yuseman_app/model/station_model.dart';
import 'package:yuseman_app/utils/enum.dart';

import '../pages/player/controllers/video_play_controller.dart';

abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const _mainPrefix = '/home';
  static const main = '$_mainPrefix/:tab';

  static const launch = '/launch';
  static const search = '/search';
  static const searchresult = '/searchresult';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const recharge = '/recharge';
  static const vipRecord = '/vipRecord';
  static const rechargeRecord = '/rechargeRecord';
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const minebuy = '/mine/minebuy';

  static const profitmain = "/profitmain";
  static const imageviewer = '/imageviewer';
  static const rechargehint = '/rechargehint';

  ///community
  static const communityDetail = '/community/communityDetail';
  static const bloggerDetail = '/community/bloggerDetail';
  static const bloggerList = '/community/bloggerList';
  static const topicDetail = '/community/topicDetail';

  ///forbidden
  static const forbiddenCommunityDetail = '/forbidden/forbiddenCommunityDetail';

  ///engagement
  static const engagementDetail = '/engagement/engagementDetail';

  static const adultGameListByCollection = '/adult/game/list/by/collection';
  static const comicListByClassify = '/comic/list/by/classify';

  static const comicPlay = '/comic/play';
  static const comicDetail = '/comic/detail';

  static const comicListByStation = '/comic/list/by/station';
  static const comicListByTag = '/comic/list/by/tag';
  static const comicScored = '/comic/scored';

  //comics
  static const bookshelf = '/bookshelf';

  ///>>>>>>>>>>>>>>>>>>>>>>>>>>home>>>>>>>>>>>>>>>>>>>>>>>>>

  ///许愿
  static const home_wish = '/wish'; //许愿
  static const home_wish_most_popular = '/wish/most_popular'; //许愿榜单

  ///小说
  static const home_novel_details = '/novel_details'; //小说详情页
  static const home_novel_tags = '/novel_tags'; //小说TAG搜索页
  static const home_novel_contnent = '/novel_contnent'; //小说内容页(阅读页)

  ///<<<<<<<<<<<<<<<<<<<<<<<<<home<<<<<<<<<<<<<<<<<<<<<<<<<<

  ///>>>>>>>>>>>>>>>>>>>>>>>>>>mine>>>>>>>>>>>>>>>>>>>>>>>>>
  static const mine_download_records = '/mine_download_records';
  static const mine_message_center = '/mine/message_center'; // 消息中心
  static const mine_settings = '/mine/settings'; // 设置
  static const mine_settings_logo = '/mine/mine_settings_logo'; // 头像设置
  static const mine_register_login = '/mine/register_login'; // 注册和登陆
  static const mine_followers_fans = '/mine/followers_fans'; // 关注和粉丝
  static const mine_check_in = '/mine/check_in'; // 签到
  static const mine_check_in_rule = '/mine/check_in_rule'; // 签到规则
  static const mine_my_account = '/mine/my_account'; // 我的账户(钱包)
  static const mine_income = '/mine/my_income'; // 收益
  static const mine_membership_center = '/mine/membership_center'; // 会员中心
  static const mine_recharge_record = '/mine/recharge_record'; // 充值记录
  static const mine_my_posts = '/mine/my_posts'; // 我的帖子
  static const mine_my_purchases = '/mine/my_purchases'; // 我的购买
  static const mine_my_favorites = '/mine/my_favorites'; // 我的收藏
  static const mine_records = '/mine/records'; // 浏览记录
  static const mine_official_events = '/mine/official_events'; // 官方活动
  static const mine_restricted_area = '/mine/restricted_area'; // 禁区
  static const mine_earn_by_sharing = '/mine/earn_by_sharing'; // 分享赚钱
  static const mine_ai_generated = '/mine/ai_generated'; // Ai生成
  static const mine_retrieve_account = '/mine/retrieve_account'; // 找回账号
  static const mine_retrieve_scanner = '/mine/mine_retrieve_scanner'; // 找回账号

  static const mine_withdraw = '/mine/withdraw'; // 提现
  static const mine_withdraw_records = '/mine/withdraw_records'; // 提现记录
  // static const mine_online_customer_service = '/mine/ai_generated'; // 在线客服
  static const mine_redeem_code = '/mine/redeem_code'; // 兑换码
  static const mine_feedback = '/mine/feedback'; // 反馈意见
  // static const mine_app_store = '/mine/app_store'; // 应用商店
  static const mine_movie_tickets = '/mine/movie_tickets'; // 观影券
  static const mine_official_group = '/mine/mine_official_group'; // 官方团体

  static const mine_account_voucher = '/mine/account_voucher'; // 账号凭证
  static const mine_exchange_records = '/mine/exchange_records_page'; // 兑换记录
  ///<<<<<<<<<<<<<<<<<<<<<<<<<mine<<<<<<<<<<<<<<<<<<<<<<<<<<

  //  视频
  static const douyinmain = '/douyinmain';
  static const videoplay = '/videoplay';
  static const shortvideoplayer = '/shortvideoplayer';

  static const actressDetail = '/actressDetail'; // 女优详情
  static const videoChoice = '/videoChoice'; // 视频专题列表
  static const rank = '/rank'; // 排行榜
  static const videoChoiceDetail = '/videoChoice/detail'; // 视频专题详情
  static const videoBloggerCollection = '/videoBloggerCollection'; // 视频合集列表
  static const bloggerCollectionDetail = '/bloggerCollection/detail'; // 合集列表
  static const bloggerCollectionDetail2 = '/bloggerCollection/detail/2'; // 合集列表
  static const animeChoice = '/animeChoice'; // 动漫专题列表
  static const animeChoiceDetail = '/animeChoice/Detail'; //  动漫专题详情页
  static const animeBloggerCollection = '/animeBloggerCollection'; // 动漫合集列表
  static const stationDetail = '/stationDetail'; // 视频详情
  static const videoTagList = '/videoTagList'; // 视频标签(分类)
  static const videoTagDetail = '/videoTagDetail'; // 视频标签详情

  static const sysNotice = "/sysNotice";

  static const yuepao = '/yuepao';
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome([MainTabName tab = MainTabNameEnum.home]) =>
      offNamed('${Routes._mainPrefix}/$tab');

  toPlayVideo({required int videoId}) {
    if (Get.isRegistered<VideoPlayController>()) {
      final vc = Get.find<VideoPlayController>();
      vc.fetchVideoDetailById(videoId);
      until(
          (route) => (route.settings.name ?? '').startsWith(Routes.videoplay));
      return;
    }
    toNamed(
      Routes.videoplay,
      parameters: {
        'id': videoId.toString(),
      },
    );
  }

  toComonVideoPlay({required String url, double? asp}) =>
      toNamed(Routes.commonplayer,
          arguments: url,
          parameters: asp != null ? {'asp': asp.toString()} : null);

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

// toProductDetail({required int id}) => toNamed(
//       Routes.productDetail,
//       parameters: {'id': id.toString()},
//     );

// toResourceDetail({required int id}) => toNamed(
//       Routes.resourceDetail,
//       parameters: {'id': id.toString()},
//     );

  toCommunityDetail({required int dynamicId}) => toNamed(
        Routes.communityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toBloggerDetail({required int userId}) => toNamed(
        Routes.bloggerDetail,
        parameters: {
          'userId': '$userId',
        },
      );

  toTopicDetail({required String name}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'name': name,
        },
      );

  toForbiddenCommunityDetail({required int dynamicId}) => toNamed(
        Routes.forbiddenCommunityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toEngagementDetail({required int meetUserId}) => toNamed(
        Routes.engagementDetail,
        parameters: {
          'meetUserId': '$meetUserId',
        },
      );

  ///vip
  toVip() => toNamed(Routes.mine_membership_center);

  ///钱包充值
  toWallet() => toNamed(Routes.mine_my_account);

  ///分享
  toShare() => toNamed(Routes.mine_earn_by_sharing);

  // 女优详情
  toActressDetail(int actressId, {required bool showV}) => toNamed(
        Routes.actressDetail,
        arguments: {'actressId': actressId, 'showV': showV},
      );

  // 视频专题详情
  toVideoChoiceDetail(ChoiceBaseModel choice) =>
      toNamed(Routes.videoChoiceDetail, arguments: {'choice': choice});

  // 动漫专题详情
  toAnimeChoiceDetail(ChoiceBaseModel choice) =>
      toNamed(Routes.animeChoiceDetail, arguments: {'choice': choice});

  // 合集详情(有购买)
  toBloggerCollectionDetail(int collectionId) => toNamed(
        Routes.bloggerCollectionDetail,
        arguments: {'collectionId': collectionId},
      );

  // 合集详情(没购买)
  toBloggerCollectionDetail2(
          int classifyId, BloggerVideoCollectionModel model) =>
      toNamed(
        Routes.bloggerCollectionDetail2,
        arguments: {
          'classifyId': classifyId,
          'collection': model,
        },
      );

  toStationDetail(StationModel model) =>
      toNamed(Routes.stationDetail, arguments: {'station': model});

  ///跳转播放
  toShortVideoPlay(List<int> videoIdList, {required int idx}) => toNamed(
        Routes.shortvideoplayer,
        arguments: videoIdList,
        parameters: {"idx": '$idx'},
      );

  _toRank([int? index]) => toNamed(Routes.rank, arguments: {'tabIndex': index});

  toRankComics() => _toRank(0);

  toRankAnime() => _toRank(1);

  toRankVideo() => _toRank(2);

  toRankNovel() => _toRank(3);

  // 标签详情页-不传入classifyId
  toVideoTagDetail({
    required String tagsTitle,
    required ClassifyMark mark,
    VideoMarkType? videoMark,
    int? classifyId, // 传入将会调用不同接口
  }) =>
      toNamed(Routes.videoTagDetail, arguments: {
        'tagsTitle': tagsTitle,
        'mark': mark,
        'videoMark': videoMark,
        'classifyId': classifyId,
      });
}
