/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-03-12 20:20:15
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-25 10:44:48
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/routes/pages.dart
 */

import 'package:yuseman_app/modules/comic_detail_comment/controller.dart';
import 'package:yuseman_app/pages/comics/comic_list_by_classify/controller.dart';
import 'package:yuseman_app/pages/comics/comic_list_by_classify/view.dart';
import 'package:yuseman_app/pages/comics/comic_list_by_station/controller.dart';
import 'package:yuseman_app/pages/comics/comic_list_by_station/view.dart';
import 'package:yuseman_app/pages/comics/comic_list_by_tag/controller.dart';
import 'package:yuseman_app/pages/comics/comic_list_by_tag/page.dart';
import 'package:yuseman_app/pages/comics/detail/controller.dart';
import 'package:yuseman_app/pages/comics/detail/view.dart';
import 'package:yuseman_app/pages/comics/scored/controller.dart';
import 'package:yuseman_app/pages/comics/scored/page.dart';
import 'package:yuseman_app/pages/community/bindins/blogger_list_page_bindings.dart';
import 'package:yuseman_app/pages/community/views/blogger_list_page.dart';
import 'package:yuseman_app/pages/engagement/bindins/engagement_detail_page_bindings.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_classify_page.dart';
import 'package:yuseman_app/pages/engagement/views/engagement_detail_page.dart';
import 'package:yuseman_app/pages/forbidden/bindins/forbidden_community_detail_page_bindings.dart';
import 'package:yuseman_app/pages/forbidden/views/forbidden_community_detail_page.dart';
import 'package:yuseman_app/pages/home/anime/bindinds/anime_blogger_collection_page_bindings.dart';
import 'package:yuseman_app/pages/home/anime/bindinds/anime_choice_detail_page_bindings.dart';
import 'package:yuseman_app/pages/home/anime/bindinds/anime_choice_page_bindins.dart';
import 'package:yuseman_app/pages/home/anime/views/anime_blogger_collection_page.dart';
import 'package:yuseman_app/pages/home/anime/views/anime_choice_detail_page.dart';
import 'package:yuseman_app/pages/home/anime/views/anime_choice_page.dart';
import 'package:yuseman_app/pages/home/novel/controller/novel_content_page_controller.dart';
import 'package:yuseman_app/pages/home/novel/controller/novel_details_page_controller.dart';
import 'package:yuseman_app/pages/home/novel/controller/novel_comment_page_controller.dart';

import 'package:yuseman_app/pages/home/novel/controller/novel_recommend_page_controller.dart';

import 'package:yuseman_app/pages/home/novel/page/novel_content_page.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_details_page.dart';
import 'package:yuseman_app/pages/home/novel/page/novel_tag_page.dart';
import 'package:yuseman_app/pages/home/wish/wish_most_popular_page.dart';
import 'package:yuseman_app/pages/home/wish/wish_most_popular_page_controller.dart';
import 'package:yuseman_app/pages/home/wish/wish_page.dart';
import 'package:yuseman_app/pages/home/wish/wish_page_controller.dart';
import 'package:yuseman_app/pages/mine/ai_generated/ai_generated_page.dart';
import 'package:yuseman_app/pages/mine/ai_generated/ai_generated_page_controller.dart';
import 'package:yuseman_app/pages/mine/check_in/check_in_page_controller.dart';
import 'package:yuseman_app/pages/mine/check_in/check_in_rule_page.dart';
import 'package:yuseman_app/pages/mine/check_in/exchange_records_page.dart';
import 'package:yuseman_app/pages/mine/check_in/exchange_records_page_controller.dart';
import 'package:yuseman_app/pages/mine/check_in/sigin_in_page.dart';
import 'package:yuseman_app/pages/mine/earn_by_sharing/earn_by_sharing_page.dart';
import 'package:yuseman_app/pages/mine/earn_by_sharing/earn_by_sharing_page_controller.dart';
import 'package:yuseman_app/pages/mine/feedback/feedback_page.dart';
import 'package:yuseman_app/pages/mine/feedback/feedback_page_controller.dart';
import 'package:yuseman_app/pages/mine/followers_fans/followers_fans_page.dart';
import 'package:yuseman_app/pages/mine/followers_fans/followers_fans_page_controller.dart';
import 'package:yuseman_app/pages/mine/income/income_page.dart';
import 'package:yuseman_app/pages/mine/income/income_page_controller.dart';
import 'package:yuseman_app/pages/mine/membership_center/membership_center_page.dart';
import 'package:yuseman_app/pages/mine/membership_center/membership_center_page_controller.dart';
import 'package:yuseman_app/pages/mine/message_conter/message_center_sys_page.dart';
import 'package:yuseman_app/pages/mine/message_conter/message_center_page.dart';
import 'package:yuseman_app/pages/mine/message_conter/message_center_page_controller.dart';
import 'package:yuseman_app/pages/mine/movie_tickets/movie_tickets_page.dart';
import 'package:yuseman_app/pages/mine/my_account/my_account_page.dart';
import 'package:yuseman_app/pages/mine/my_account/my_account_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_page.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_posts_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_favorites/my_favorites_yuepao_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_posts/my_dynamic_page.dart';
import 'package:yuseman_app/pages/mine/my_posts/my_dynamic_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_comic_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_game_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_page.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_community_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_purchases/my_purchases_yuepao_page_controller.dart';
import 'package:yuseman_app/pages/mine/my_voucher/account_voucher_page.dart';
import 'package:yuseman_app/pages/mine/my_voucher/account_voucher_page_controller.dart';
import 'package:yuseman_app/pages/mine/official_events/official_events_page.dart';
import 'package:yuseman_app/pages/mine/official_events/official_events_page_controller.dart';
import 'package:yuseman_app/pages/mine/official_group/official_group_page_controller.dart';
import 'package:yuseman_app/pages/mine/recharge_record/recharge_record_page.dart';
import 'package:yuseman_app/pages/mine/recharge_record/recharge_record_page_controller.dart';
import 'package:yuseman_app/pages/mine/records/records_comic_page_controller.dart';
import 'package:yuseman_app/pages/mine/records/records_page.dart';
import 'package:yuseman_app/pages/mine/records/records_blogger_page_controller.dart';
import 'package:yuseman_app/pages/mine/redeem_code/redeem_code_page.dart';
import 'package:yuseman_app/pages/mine/redeem_code/redeem_code_page_controller.dart';
import 'package:yuseman_app/pages/mine/register_login/register_login_page.dart';
import 'package:yuseman_app/pages/mine/register_login/register_login_page_controller.dart';
import 'package:yuseman_app/pages/mine/restricted_area/restricted_area_page.dart';
import 'package:yuseman_app/pages/mine/restricted_area/restricted_area_page_controller.dart';
import 'package:yuseman_app/pages/mine/retrieve_account/retrieve_account_page.dart';
import 'package:yuseman_app/pages/mine/retrieve_account/retrieve_account_page_controller.dart';
import 'package:yuseman_app/pages/mine/retrieve_account/retrieve_scanner_page.dart';
import 'package:yuseman_app/pages/mine/settings/settings_page.dart';
import 'package:yuseman_app/pages/mine/settings/settings_page_controller.dart';
import 'package:yuseman_app/pages/mine/settings/settings_user_logo_page.dart';
import 'package:yuseman_app/pages/mine/withdraw/withdraw_page.dart';
import 'package:yuseman_app/pages/mine/withdraw_records/withdraw_records_page.dart';
import 'package:yuseman_app/pages/player/controllers/common_video_play_controller.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/actress_detail_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/blogger_collection_detail_2_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/blogger_collection_detail_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/station_detail_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/video_blogger_collection_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/rank_page_binddings.dart';

import 'package:yuseman_app/pages/shi_pin/bindings/video_choice_detail_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/video_choice_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/video_tag_list_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/bindings/video_tag_detail_page_bindings.dart';
import 'package:yuseman_app/pages/shi_pin/views/actress_detail_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/blogger_collection_detail_2_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/blogger_collection_detail_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/station_detail_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/video_blogger_collection_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/rank_page.dart';

import 'package:yuseman_app/pages/shi_pin/views/video_choice_detail_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/video_choice_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/video_tag_list_page.dart';
import 'package:yuseman_app/pages/shi_pin/views/video_tag_detail_page.dart';
import 'package:yuseman_app/pages/short/discover/short_discover_page_controller.dart';
import 'package:yuseman_app/pages/short/douyin_main_page.dart';
import 'package:yuseman_app/components/image_viewer/image_viewer_bindings.dart';
import 'package:yuseman_app/components/image_viewer/image_viewer_page.dart';
import 'package:yuseman_app/pages/community/bindins/blogger_detail_page_bindings.dart';
import 'package:yuseman_app/pages/community/bindins/community_detail_page_bindings.dart';
import 'package:yuseman_app/pages/community/bindins/topic_detail_page_bindings.dart';
import 'package:yuseman_app/pages/community/views/blogger_detail_page.dart';
import 'package:yuseman_app/pages/community/views/community_detail_page.dart';
import 'package:yuseman_app/pages/community/views/topic_detail_page.dart';
import 'package:yuseman_app/launch_page.dart';
import 'package:yuseman_app/pages/main/bindings/main_bindings.dart';
import 'package:yuseman_app/pages/main/views/main_page.dart';
import 'package:yuseman_app/pages/no_signal/no_signal.dart';
import 'package:yuseman_app/pages/player/common_player_page.dart';
import 'package:yuseman_app/pages/player/video_play_page.dart';

// import 'package:yuseman_app/app/pages/products/product_detil_page.dart';
// import 'package:yuseman_app/app/pages/resource/resource_detail_page.dart';

import 'package:yuseman_app/pages/search/result/search_result_bindings.dart';
import 'package:yuseman_app/pages/search/result/search_result_page.dart';
import 'package:yuseman_app/pages/search/search_page.dart';
import 'package:yuseman_app/pages/search/search_page_bindings.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:get/get.dart';

import '../pages/home/novel/controller/novel_tag_page_controller.dart';
import '../pages/mine/download_records/download_records_page.dart';
import '../pages/mine/download_records/download_records_page_controller.dart';
import '../pages/mine/message_conter/message_center_sys_page_controller.dart';
import '../pages/mine/my_purchases/my_purchases_collection_list_page_controller.dart';
import '../pages/mine/my_purchases/my_purchases_novel_page_controller.dart';

import '../pages/mine/official_group/official_group_page.dart';
import '../pages/mine/records/records_novel_page_controller.dart';

import '../pages/no_signal/no_net_work.dart';
import '../pages/short/dou_yin_main_page_controller.dart';
import '../pages/mine/withdraw/withdraw_page_controller.dart';
import '../pages/mine/withdraw_records/withdraw_records_page_controller.dart';
import '../pages/short/short_video_play/short_video_player_controller.dart';
import '../pages/short/short_video_play/short_video_player_page.dart';

class Pages {
  Pages._();

  static final pages = [
    GetPage(name: Routes.no_net_work, page: () => const NoNetWork()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),
    GetPage(
      name: Routes.search,
      page: () => const SearchPage(),
      binding: SearchPageBindings(),
    ),
    GetPage(
      name: Routes.searchresult,
      page: () => const SearchResultPage(),
      binding: SearchResultBindings(),
    ),
    GetPage(
      name: Routes.yuepao,
      page: () => const EngagementClassifyPage(),
    ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),
    GetPage(
      name: Routes.actressDetail,
      page: () => const ActressDetailPage(),
      binding: ActressDetailPageBindings(),
    ),
    GetPage(
      name: Routes.videoChoice,
      page: () => const VideoChoicePage(),
      binding: VideoChoicePageBindings(),
    ),
    GetPage(
      name: Routes.rank,
      page: () => const RankPage(),
      binding: RankPageBindings(),
    ),
    GetPage(
      name: Routes.videoChoiceDetail,
      page: () => const VideoChoiceDetailPage(),
      binding: VideoChoiceDetailPageBindings(),
    ),
    GetPage(
      name: Routes.videoBloggerCollection,
      page: () => const VideoBloggerCollectionPage(),
      binding: VideoBloggerCollectionPageBindings(),
    ),
    GetPage(
      name: Routes.bloggerCollectionDetail,
      page: () => const BloggerCollectionDetailPage(),
      binding: BloggerCollectionDetailPageBindings(),
    ),
    GetPage(
      name: Routes.bloggerCollectionDetail2,
      page: () => const BloggerCollectionDetail2Page(),
      binding: BloggerCollectionDetail2PageBindings(),
    ),
    GetPage(
      name: Routes.videoTagList,
      page: () => const VideoTagListPage(),
      binding: VideoTagListPageBindings(),
    ),
    GetPage(
      name: Routes.animeChoice,
      page: () => const AnimeChoicePage(),
      binding: AnimeChoicePageBindings(),
    ),
    GetPage(
      name: Routes.animeChoiceDetail,
      page: () => const AnimeChoiceDetailPage(),
      binding: AnimeChoiceDetailPageBindings(),
    ),
    GetPage(
      name: Routes.animeBloggerCollection,
      page: () => const AnimeBloggerCollectionPage(),
      binding: AnimeBloggerCollectionPageBindings(),
    ),
    GetPage(
      name: Routes.stationDetail,
      page: () => const StationDetailPage(),
      binding: StationDetailPageBindings(),
    ),
    GetPage(
      name: Routes.videoTagDetail,
      page: () => const VideoTagDetailPage(),
      binding: VideoTagDetailPageBindings(),
    ),
    GetPage(
      name: Routes.comicListByClassify,
      page: () => const ComicListByClassify(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ComicListByClassifyController>(
            () => ComicListByClassifyController());
      }),
    ),
    GetPage(
      name: Routes.comicListByTag,
      page: () => const ComicListByTagPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ComicListByTagController>(() => ComicListByTagController());
      }),
    ),
    GetPage(
      name: Routes.comicDetail,
      page: () => const ComicDetailPage(),
      binding: BindingsBuilder(() {
        if (Get.isRegistered<ComicDetailController>()) {
          Get.delete<ComicDetailController>();
        }
        if (Get.isRegistered<ComicDetailCommentController>()) {
          Get.delete<ComicDetailCommentController>();
        }
        Get.lazyPut<ComicDetailController>(() => ComicDetailController());
        Get.lazyPut<ComicDetailCommentController>(
            () => ComicDetailCommentController());
      }),
    ),
    GetPage(
      name: Routes.comicScored,
      page: () => const ComicsScoredPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ComicsScoredController>(() => ComicsScoredController());
      }),
    ),
    GetPage(
      name: Routes.comicListByStation,
      page: () => const ComicListByStationPageView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ComicListByStationController>(
            () => ComicListByStationController());
      }),
    ),
    ...home,
    ...content,
    ...mine,
    ...forbidden,
    ...engagement,
    ...playrelated,
  ];

  /// 首页相关
  static final home = <GetPage>[
    ///>>>>>>>>>>>>>>>>>许愿>>>>>>>>>>>>>>>>>>>
    GetPage(
      name: Routes.home_wish,
      page: () => const WishPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<WishPageController>(() => WishPageController());
      }),
    ),
    GetPage(
      name: Routes.home_wish_most_popular,
      page: () => const WishMostPopularPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<WishMostPopularPageController>(
            () => WishMostPopularPageController());
      }),
    ),

    ///<<<<<<<<<<<<<<<<<许愿<<<<<<<<<<<<<<<<<<<<
    ///>>>>>>>>>>>>>>>>>小说>>>>>>>>>>>>>>>>>>>
    GetPage(
      name: Routes.home_novel_details,
      page: () => const NovelDetailsPage(),
      binding: BindingsBuilder(() {
        Get.create<NovelDetailsPageController>(
            () => NovelDetailsPageController());
        Get.create<NovelRecommendPageController>(
            () => NovelRecommendPageController());
        Get.create<NovelCommentPageController>(
            () => NovelCommentPageController());
      }),
    ),
    GetPage(
      name: Routes.home_novel_tags,
      page: () => const NovelTagPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NovelTagPageController>(() => NovelTagPageController());
      }),
    ),
    GetPage(
      name: Routes.home_novel_contnent,
      page: () => const NovelContentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NovelContentPageController>(
            () => NovelContentPageController());
      }),
    ),

    ///<<<<<<<<<<<<<<<<<小说<<<<<<<<<<<<<<<<<<<<
  ];

  static final content = <GetPage>[
    GetPage(
      name: Routes.communityDetail,
      page: () => CommunityDetailPage(),
      binding: CommunityDetailPageBindings(),
    ),
    GetPage(
      name: Routes.bloggerDetail,
      page: () => const BloggerDetailPage(),
      binding: BloggerDetailPageBindings(),
    ),
    GetPage(
      name: Routes.bloggerList,
      page: () => BloggerListPage(),
      binding: BloggerListPageBindings(),
    ),
    GetPage(
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: TopicDetailPageBinding(),
    ),
  ];

  ///禁区相关
  static final forbidden = <GetPage>[
    GetPage(
      name: Routes.forbiddenCommunityDetail,
      page: () => const ForbiddenCommunityDetailPage(),
      binding: ForbiddenCommunityDetailPageBindings(),
    ),
  ];

  ///播放相关
  static final playrelated = <GetPage>[
    GetPage(
      name: Routes.videoplay,
      page: () => const VideoPlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoPlayController>(() => VideoPlayController());
      }),
    ),
    GetPage(
      name: Routes.shortvideoplayer,
      page: () =>
          const ShortVideoPlayerPage(type: ShortVideoPlayTypeValue.common),
      binding: BindingsBuilder(() {
        const type = ShortVideoPlayTypeValue.common;
        Get.lazyPut(() => ShortVideoPlayerController(type), tag: type);
      }),
    ),

    ///短视频
    GetPage(
      name: Routes.douyinmain,
      page: () => const DouyinMainPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DouYinMainPageController>(() => DouYinMainPageController());
        Get.lazyPut(() => ShortDiscoverPageController());
        const type = ShortVideoPlayTypeValue.recommend;
        Get.lazyPut(() => ShortVideoPlayerController(type), tag: type);
      }),
    ),
  ];
  static final engagement = <GetPage>[
    GetPage(
      name: Routes.engagementDetail,
      page: () => const EngagementDetailPage(),
      binding: EngagementDetailPageBindings(),
    ),
  ];

  ///个人中心相关

  static final mine = <GetPage>[
    GetPage(
      name: Routes.mine_message_center,
      page: () => const MessageCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageCenterPageController>(
            () => MessageCenterPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_settings,
      page: () => const SettingsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SettingsPageController>(() => SettingsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_settings_logo,
      page: () => const SettingUserLogoPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SettingsPageController>(() => SettingsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_register_login,
      page: () => const RegisterLoginPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RegisterLoginPageController>(
            () => RegisterLoginPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_followers_fans,
      page: () => const FollowersFansPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FollowersFansPageController>(
            () => FollowersFansPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_check_in,
      page: () => const SignInPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CheckInPageController>(() => CheckInPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_check_in_rule,
      page: () => const CheckInRulePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CheckInPageController>(() => CheckInPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_exchange_records,
      page: () => const ExchangeRecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ExchangeRecordsPageController>(
            () => ExchangeRecordsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_account,
      page: () => const MyAccountPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyAccountPageController>(() => MyAccountPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_income,
      page: () => const IncomePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<IncomePageController>(() => IncomePageController());
      }),
    ),
    GetPage(
      name: Routes.mine_download_records,
      page: () => const DownloadRecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DownloadRecordsPageController>(
            () => DownloadRecordsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_membership_center,
      page: () => const MembershipCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MembershipCenterPageController>(
            () => MembershipCenterPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_recharge_record,
      page: () => const RechargeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RechargeRecordPageController>(
            () => RechargeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_posts,
      page: () => const MyDynamicPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyDynamicPageController>(() => MyDynamicPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_purchases,
      page: () => const MyPurchasesPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyPurchasesComicPageController>(
            () => MyPurchasesComicPageController());

        Get.lazyPut<MyPurchasesNovelPageController>(
            () => MyPurchasesNovelPageController());
        Get.lazyPut<MyPurchasesPageController>(
            () => MyPurchasesPageController());

        Get.lazyPut<MyPurchasesCollectionPageController>(
            () => MyPurchasesCollectionPageController());

        Get.lazyPut<MyPurchasesYuePaoPageController>(
            () => MyPurchasesYuePaoPageController());
        Get.lazyPut<MyPurchasesGamePageController>(
            () => MyPurchasesGamePageController());
        Get.lazyPut<MyPurchasesCommunityPageController>(
            () => MyPurchasesCommunityPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_my_favorites,
      page: () => const MyFavoritesPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MyFavoritesPageController>(
            () => MyFavoritesPageController());
        Get.lazyPut<MyFavoritesYuePaoPageController>(
            () => MyFavoritesYuePaoPageController());
        Get.lazyPut<MyFavoritesPostsPageController>(
            () => MyFavoritesPostsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_records,
      page: () => const RecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RecordsComicPageController>(
            () => RecordsComicPageController());
        Get.lazyPut<RecordsBloggerPageController>(
            () => RecordsBloggerPageController());
        Get.lazyPut<RecordsNovelPageController>(
            () => RecordsNovelPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_official_events,
      page: () => const OfficialEventsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<OfficialEventsPageController>(
            () => OfficialEventsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_restricted_area,
      page: () => const RestrictedAreaPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RestrictedAreaPageController>(
            () => RestrictedAreaPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_earn_by_sharing,
      page: () => const EarnBySharingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<EarnBySharingPageController>(
            () => EarnBySharingPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_ai_generated,
      page: () => const AiGeneratedPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AiGeneratedPageController>(
            () => AiGeneratedPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_retrieve_account,
      page: () => const RetrieveAccountPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RetrieveAccountPageController>(
            () => RetrieveAccountPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_retrieve_scanner,
      page: () => RetrieveScannerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RetrieveAccountPageController>(
            () => RetrieveAccountPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_redeem_code,
      page: () => const RedeemCodePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RedeemCodePageController>(() => RedeemCodePageController());
      }),
    ),
    GetPage(
      name: Routes.mine_feedback,
      page: () => const FeedbackPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FeedbackController>(() => FeedbackController());
      }),
    ),
    GetPage(
      name: Routes.mine_movie_tickets,
      page: () => const MovieTicketsPage(),
      binding: BindingsBuilder(() {}),
    ),
    GetPage(
      name: Routes.sysNotice,
      page: () => const MessageCenterSysPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageCenterSysPageController>(
            () => MessageCenterSysPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_official_group,
      page: () => const OfficialGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<OfficialGroupPageController>(
            () => OfficialGroupPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_account_voucher,
      page: () => const AccountVoucherPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AccountVoucherPageController>(
            () => AccountVoucherPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_withdraw,
      page: () => const WithdrawPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<WithdrawPageController>(() => WithdrawPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_withdraw_records,
      page: () => const WithdrawRecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<WithdrawRecordsPageController>(
            () => WithdrawRecordsPageController());
      }),
    ),
  ];
}
