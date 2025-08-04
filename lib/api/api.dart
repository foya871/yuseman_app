/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 19:34:53
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-10 17:04:04
 * @FilePath: /yuseman_app/lib/app/api/api.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/actress/actress_models.dart';

import 'package:yuseman_app/model/announcement/announcement.dart';
import 'package:yuseman_app/model/blogger/blogger_models.dart';
import 'package:yuseman_app/model/blogger/blogger_video_collection.dart';
import 'package:yuseman_app/model/check_in/check_in_models.dart';
import 'package:yuseman_app/model/check_in/exchange_prize_model.dart';
import 'package:yuseman_app/model/check_in/user_signin_info_model.dart';

import 'package:yuseman_app/model/choice/choice_models.dart';
import 'package:yuseman_app/model/comic_category_cell_model/comic_category_cell_model.dart';
import 'package:yuseman_app/model/comic_comment_cell_model/model.dart';
import 'package:yuseman_app/model/comic_detail_model/comic_detail_model.dart';
import 'package:yuseman_app/model/comic_marquee_ann_cell/model.dart';
import 'package:yuseman_app/model/comic_station_cell/model.dart';

import 'package:yuseman_app/model/community/city_list_model.dart';
import 'package:yuseman_app/model/community/community_classify_model.dart';
import 'package:yuseman_app/model/community/community_release_model.dart';
import 'package:yuseman_app/model/community/topic_model.dart';

import 'package:yuseman_app/model/engagement/engagement_model.dart';
import 'package:yuseman_app/model/game/adult_game_model.dart';
import 'package:yuseman_app/model/global_hotspot/global_hotspot_models.dart';
import 'package:yuseman_app/model/mine/activity_center_model.dart';
import 'package:yuseman_app/model/mine/advertisement_for_rent_model.dart';
import 'package:yuseman_app/model/mine/fans_follower_model.dart';
import 'package:yuseman_app/model/mine/my_subscribe_model.dart';
import 'package:yuseman_app/model/mine/official_community_model.dart';
import 'package:yuseman_app/model/mine/redeem_model.dart';
import 'package:yuseman_app/model/mine/subscribe_config_model.dart';
import 'package:yuseman_app/model/mine/sys_notice_model.dart';
import 'package:yuseman_app/model/mine/system_notice_model.dart';
import 'package:yuseman_app/model/mine/user_proxy_data_model.dart';
import 'package:yuseman_app/model/mine/user_system_head_model.dart';
import 'package:yuseman_app/model/mine/vip_gold_model.dart';
import 'package:yuseman_app/model/mine/withdraw_record_model.dart';
import 'package:yuseman_app/model/novel/novel_classify_model.dart';
import 'package:yuseman_app/model/pay/pay_link_model.dart';
import 'package:yuseman_app/model/pay/recharge_request_model.dart';
import 'package:yuseman_app/model/search/search_res_model.dart';
import 'package:yuseman_app/model/tag/tags_model.dart';
import 'package:yuseman_app/model/user/gold_card_model.dart';
import 'package:yuseman_app/model/user/user_info_model.dart';
import 'package:yuseman_app/services/storage_service.dart';
import 'package:yuseman_app/utils/logger.dart';

import 'package:yuseman_app/http/api_code.dart';
import 'package:yuseman_app/http/base_repsponse_model.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/consts.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/model/advertisements/app_update.dart';
import 'package:yuseman_app/model/ai/ai_models.dart';
import 'package:yuseman_app/model/check_in/query_mission_taskInfo_model.dart';
import 'package:yuseman_app/model/classify/classify_models.dart';
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/model/comment/comment_model.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/model/community/community_topic_model.dart';
import 'package:yuseman_app/model/deduct/deduct_models.dart';
import 'package:yuseman_app/model/episode/episode_models.dart';
import 'package:yuseman_app/model/mine/message_num_model.dart';
import 'package:yuseman_app/model/mine/mine_message_model.dart';
import 'package:yuseman_app/model/mine/service_model.dart';
import 'package:yuseman_app/model/mine/share_link_model.dart';
import 'package:yuseman_app/model/mine/withdraw_config_model.dart';
import 'package:yuseman_app/model/novel/novel_chapters_details_model.dart';
import 'package:yuseman_app/model/novel/novel_details_model.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/model/pay/recharge_historys_model.dart';
import 'package:yuseman_app/model/pay/user_recharge_historys_model.dart';
import 'package:yuseman_app/model/play/cdn_model.dart';
import 'package:yuseman_app/model/play/gold_wtch_num_buy_resp_model.dart';
import 'package:yuseman_app/model/play/video_detail_model.dart';
import 'package:yuseman_app/model/search/search_hot_model.dart';
import 'package:yuseman_app/model/station_model.dart';
import 'package:yuseman_app/model/tag/classify_tags_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/model/wish/wish_comics_model.dart';
import 'package:yuseman_app/model/wish/wish_ranking_model.dart';

part 'api_actress.dart';
part 'api_ai.dart';
part 'api_check_in.dart';
part 'api_choice.dart';
part 'api_classify.dart';
part 'api_comics.dart';
part 'api_community.dart';
part 'api_forbidden.dart';
part 'api_deduct.dart';
part 'api_engagement.dart';
part 'api_episode.dart';
part 'api_global.dart';
part 'api_info_promotion.dart';
part 'api_mine.dart';
part 'api_mine_message.dart';
part 'api_novel.dart';
part 'api_player.dart';
part 'api_rech.dart';
part 'api_search.dart';
part 'api_station.dart';
part 'api_sys.dart';
part 'api_user.dart';
part 'api_video.dart';
part 'api_blogger_collection.dart';
part 'api_comics_station.dart';
part 'api_purchases.dart';
part 'api_favorites.dart';
// part 'api_comics_comment.dart';

class _Api {}

// ignore: non_constant_identifier_names
final Api = _Api();
