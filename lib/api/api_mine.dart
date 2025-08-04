part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiMine on _Api {
  ///获取商务联系方式(官方商务、联系官方)
  Future<OfficialCommunityModel?> getBusinessInfo() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/getBusinessInfo',
        complete: OfficialCommunityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///系统公共(需要获取里面的精品应用--appCenterUrl)
  Future<AnnouncementModel?> getAppUrl() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/ann',
        complete: AnnouncementModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取里面的精品应用--appCenterUrl)
  Future<String> getRecommendH5Url() async {
    try {
      final response = await httpInstance.get(
        url: 'url/recommend/getH5Url',
      );
      String url = response['url'];
      return url;
    } catch (e) {
      return "";
    }
  }

  ///获取通知消息
  ///[informationType] 4:评论  5:粉丝  6:点赞  7订阅  不传全部
  Future<MineMessageModelResp> getMessagess(
      {int? informationType, required int page}) async {
    try {
      final raw = await httpInstance.get(
        url: 'information/user/notice',
        queryMap: {
          'informationType': informationType,
          'page': page,
          'pageSize': 20,
        },
      );

      final resp = MineMessageModelResp.fromJson(raw);
      return resp;
    } catch (e) {
      return MineMessageModelResp.fromJson({});
    }
  }

  ///消息通知--联系官方(广告招租)
  Future<List<AdvertisementForRentModel>>
      getMessagessAdvertisementForRent() async {
    try {
      List<AdvertisementForRentModel> response = await httpInstance.get(
        url: 'ad/rental/list',
        complete: AdvertisementForRentModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///用户注册||用户登陆
  ///[isRegister] true 注册   false 登陆
  Future<UserInfo?> userRegisterLogin({
    required isRegister,
    required String account,
    required String password,
  }) async {
    try {
      final response = await httpInstance.post(
        url: isRegister ? 'user/register' : 'user/account/login',
        body: {
          'account': account,
          'password': password,
        },
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///修改用户信息
  Future<UserInfo?> modifyUserInformation(
      {String? logo, String? nickName, int? gender}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/modify/info',
        body: {"logo": logo, "nickName": nickName, "gender": gender},
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取个人动态
  ///[status] 1-审核中，2-审核通过，3-审核拒绝
  Future<List<CommunityModel>> getMyDynamic({
    // required int userId,
    required int type,
    required int page,
    required int pageSize,
    int? status,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/person/list',
        queryMap: {
          // 'userId': userId,
          'type': type,
          'page': page,
          'status': status,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///关注
  Future<List<FansFollowerModel>> getFollowers({required int page}) async {
    try {
      List<FansFollowerModel> response = await httpInstance.get(
        url: 'user/attentionList',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: FansFollowerModel.fromJson,
      );

      return response;
    } catch (e) {
      return [];
    }
  }

  ///粉丝
  Future<List<FansFollowerModel>> getFans({required int page}) async {
    try {
      List<FansFollowerModel> response = await httpInstance.get(
          url: 'user/fansList',
          queryMap: {
            'page': page,
            'pageSize': 20,
          },
          complete: FansFollowerModel.fromJson);

      return response;
    } catch (e) {
      return [];
    }
  }

  ///关注
  Future<bool> follwers({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention',
        body: {'toUserId': toUserId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///取消关注
  Future<bool> follwersCancel({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention/cancel',
        body: {'toUserId': toUserId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///我的订阅
  Future<List<MySubscribeModel>> getMySubscribe() async {
    try {
      List<MySubscribeModel> response = await httpInstance.get(
        url: 'bloggerSubscribe/getMySubscribe',
        complete: MySubscribeModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///获取订阅配置
  Future<SubscribeConfigModel?> getSubscribeConfig(
      {required int userId}) async {
    try {
      final response = await httpInstance.get(
        url: 'bloggerSubscribe/getSubscribeConfig',
        queryMap: {"userId": userId},
        complete: SubscribeConfigModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///订阅
  Future<bool> startSubscribe({
    required int type,
    required int userId,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'bloggerSubscribe/subscribe',
        body: {
          "type": type,
          "userId": userId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // ///我的喜欢--视频
  // Future<List<VideoBaseModel>> getVideoLikes({
  //   required int page,
  //   int pageSize = 20,
  // }) async {
  //   try {
  //     List<VideoBaseModel> response = await httpInstance.get(
  //       url: 'video/userLikes',
  //       queryMap: {
  //         'page': page,
  //         'pageSize': pageSize,
  //       },
  //       complete: VideoBaseModel.fromJson,
  //     );
  //     return response;
  //   } catch (e) {
  //     return [];
  //   }
  // }

  // ///我的喜欢--吃瓜
  // Future<List<ChiguaBaseModel>> getGossipLikes({
  //   required int page,
  //   int pageSize = 20,
  // }) async {
  //   try {
  //     List<ChiguaBaseModel> response = await httpInstance.get(
  //         url: 'gossip/userFavorite',
  //         queryMap: {
  //           'page': page,
  //           'pageSize': pageSize,
  //         },
  //         complete: ChiguaBaseModel.fromJson);
  //     return response;
  //   } catch (e) {
  //     return [];
  //   }
  // }

  ///我的喜欢--动态
  Future<List<CommunityModel>> getDynamicLikes({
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

  ///我的喜欢--漫画
  Future<List<ComicCellModel>> getComicsLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<ComicCellModel> response = await httpInstance.get(
          url: 'comics/like/list',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicCellModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  ///购买视频记录
  Future<List<VideoBaseModel>> getBuyVideoRecord({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<VideoBaseModel> response = await httpInstance.get(
        url: 'video/userPurVideo',
        queryMap: {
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

  ///获取用户观看记录--视频
  ///[searchType] 1-漫画，2-动漫，3-视频，4-帖子，5-小说
  ///[complete] 解析函数
  Future<List<T>> getUserWatchRecords<T>({
    required int searchType,
    required int page,
    required T Function(Map<String, dynamic>) complete,
  }) async {
    try {
      final response = await httpInstance.get(
        url: "user/getUserWatchRecordList",
        queryMap: {
          "searchType": searchType,
          "page": page,
          "pageSize": 20,
        },
        complete: complete,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///获取用户观看记录--动漫
  ///[searchType] 1-漫画，2-动漫，3-视频，4-帖子，5-小说
  Future<List<VideoBaseModel>> getUserWatchRecordsComics(
      {required int searchType, required int page}) async {
    try {
      List<VideoBaseModel> response = await httpInstance.get(
        url: "user/getUserWatchRecordList",
        queryMap: {
          "searchType": searchType,
          "page": page,
          "pageSize": 20,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///会员卡和金币列表
  Future<VipGoldModel?> getVipGoldCards() async {
    try {
      final response = await httpInstance.get(
        url: 'user/vip/card/list',
        complete: VipGoldModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取分享链接
  Future<ShareRespModel?> getShareLink() async {
    final response = await httpInstance.get(
      url: 'user/shared/link',
      queryMap: {},
      complete: ShareRespModel.fromJson,
    );
    return response;
  }

  ///加群开车
  Future<List<OfficialCommunityModel>> getOfficialCommunity() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/group/list',
        complete: OfficialCommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<UserSystemModelResp?> getUserSystemResp() async {
    try {
      final raw = await httpInstance.get(
        url: 'user/getSystemHead',
        queryMap: {
          'page': 1,
          'pageSize': 100,
        },
      );
      final resp = UserSystemModelResp.fromJson(raw);
      return resp;
    } catch (e) {
      return UserSystemModelResp.fromJson({});
    }
  }

  ///获取活动列表
  Future<List<ActivityCenterModel>> getActivityList(
      {required int classifyType, required int page}) async {
    try {
      final response = await httpInstance.get(
        url: "activity/getActivityList",
        queryMap: {
          "classifyType": classifyType,
          "page": page,
          "pageSize": 20,
        },
        complete: ActivityCenterModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取用户兑换记录
  Future<List<RedeemModel>> getUserRedeemList({required int page}) async {
    try {
      final response = await httpInstance.get(
        url: "user/redeem/record",
        queryMap: {
          "page": page,
          "pageSize": 20,
        },
        complete: RedeemModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  // 兑换码兑换vip
  Future<BaseRespModel> getVipByRedeemCode(String redeemCode) async {
    return await ApiCode.warp(
      httpInstance.post(
        url: 'user/redeem/vip',
        body: {'reCode': redeemCode},
      ),
    );
  }

  ///提交意见反馈
  Future<BaseRespModel> feedback(List<String> imgItems, String desc) async {
    return await ApiCode.warp(
      httpInstance.put(
        url: 'news/put/feedback',
        body: {'img': imgItems, 'desc': desc},
      ),
    );
  }

  Future<OfficialCommunityModel?> joinGroup(int groupType) async {
    try {
      final response = await httpInstance.get(
        url: 'news/official/group',
        queryMap: {
          "groupType": groupType,
        },
        complete: OfficialCommunityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///购买记录
  ///[rechType] 2:vip  3:金币
  Future<List<RechargeHistorysModel>> getPurchaseHistorys(
      {required int page, required int rechType}) async {
    try {
      List<RechargeHistorysModel> response = await httpInstance.get(
        url: "rech/list",
        queryMap: {
          "rechType": rechType,
          "page": page,
          "pageSize": 20,
        },
        complete: RechargeHistorysModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }
  ///用户充值记录
  ///[rechType] 2:vip  3:金币
  Future<List<UserRechargeHistorysModel>> getUserPurchaseHistorys(
      {required int page, required int rechType}) async {
    try {
      List<UserRechargeHistorysModel> response = await httpInstance.get(
        url: 'tran/view/list',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: UserRechargeHistorysModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///获取代理用户业绩
  Future<UserProxyDataModel?> getUserProxyData() async {
    try {
      final resp = await httpInstance.get(
          url: "user/proxy/data", complete: UserProxyDataModel.fromJson);
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取提现配置
  Future<WithdrawConfigModel?> getWithdrawalConfig() async {
    try {
      final resp = await httpInstance.get(
        url: "wd/config",
        complete: WithdrawConfigModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///申请提现
  ///[payType]提现方式 (0-余额; 1-支付宝; 2-微信; 3-云闪付)
  ///[purType]提现货币类型 (1-余额; 2-金币)
  Future<bool> applyWithdrawal({
    required String money,
    required String receiptName,
    required String accountNo,
    required int purType,
  }) async {
    try {
      await httpInstance.post(
        url: "wd/apply",
        body: {
          "accountNo": accountNo,
          "money": money,
          "payType": 3,
          "purType": purType,
          "receiptName": receiptName
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///提现记录
  Future<List<WithdrawRecordModel>> getWithdrawRecords(
      {required int page}) async {
    try {
      List<WithdrawRecordModel> response = await httpInstance.get(
        url: "wd/record",
        queryMap: {
          "page": page,
          "pageSize": 20,
        },
        complete: WithdrawRecordModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///保存凭证上报
  Future<bool> userAccountVoucher() async {
    try {
      await httpInstance.get(
        url: "user/accountVoucher",
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
