part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiCheckIn on _Api {
  // 签到信息查询
  Future<UserCheckInResp?> fetchCheckInInfo() async {
    try {
      final resp = await httpInstance.get(
        url: 'checkin/info',
        complete: UserCheckInResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 签到
  Future<CheckInRewardModel?> doCheckIn() async {
    try {
      final resp = await httpInstance.post(
        url: 'checkin/do',
        complete: CheckInRewardModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 领取红包
  Future<ReceiveHbResp?> receiveCheckInHongBao() async {
    try {
      final resp = await httpInstance.post(
        url: 'checkin/receiveHb',
        complete: ReceiveHbResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 领取签到(邀请)奖励
  Future<bool?> receiveCheckInReward({required String rewardId}) async {
    try {
      logger.d('rewardId $rewardId');
      await httpInstance.post(
        url: 'checkin/receiveReward',
        body: {'rewardId': rewardId},
      );
      return true;
    } catch (e) {
      return null;
    }
  }

  ///获取用户签到信息
  Future<UserSigninInfoModel?> getUserSigninInfo() async {
    try {
      final resp = await httpInstance.get(
        url: "signIn/getUserSignInInfo",
        complete: UserSigninInfoModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取用户签到规则
  Future<List<UserSigninInfoModel>> getUserSigninRules() async {
    try {
      final resp = await httpInstance.get(
        url: "signIn/querySignInIntegralRules",
        complete: UserSigninInfoModel.fromJson,
      );
      return resp;
    } catch (e) {
      return [];
    }
  }

  /// 签到
  Future<bool> postCheckIn() async {
    try {
      await httpInstance.post(
        url: 'signIn/checkin',
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///查询福利任务信息
  Future<QueryMissionTaskInfo?> getQueryTaskInfo() async {
    try {
      final resp = await httpInstance.get(
          url: "signIn/queryMissionTaskInfo",
          complete: QueryMissionTaskInfo.fromJson);
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///积分领取
  Future<bool> postReceiveIntegral({required int missionId}) async {
    try {
      await httpInstance.post(
        url: 'signIn/receiveIntegral',
        body: {'id': missionId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///积分兑换
  Future<bool> postExchange({required int prizeId}) async {
    try {
      await httpInstance.post(
        url: 'signIn/exchange',
        body: {'prizeId': prizeId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取兑换记录
  Future<List<ExchangePrizeModel>> getExchangeRecords(
      {required int page}) async {
    try {
      final response = await httpInstance.get(
        url: "signIn/queryExchangeIntegralRecords",
        queryMap: {
          "page": page,
          "pageSize": 20,
        },
        complete: ExchangePrizeModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }
}
