import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/utils/enum.dart';

class CheckInRewardModel {
  final String id;
  final int needNum;
  final String prizeName;
  final int prizeNum;
  final int prizeType;
  CheckInRewardStatus status;

  bool get isEmpty => status == CheckInRewardStatusEnum.none;

  CheckInRewardModel.empty() : this.fromJson({});

  CheckInRewardModel.fromJson(Map<String, dynamic> json)
      : id = json.asString('id'),
        needNum = json.asInt('needNum'),
        prizeName = json.asString('prizeName'),
        prizeNum = json.asInt('prizeNum'),
        prizeType = json.asInt('prizeType'),
        status = json.asInt('status', CheckInRewardStatusEnum.none);

  static dynamic toBean(dynamic json) => CheckInRewardModel.fromJson(json);
}

class UserCheckInResp {
  int checkinCount;
  final List<CheckInRewardModel> checkinRewardList;
  final List<CheckInRewardModel> inviteRewardList;
  int remainHbNum;
  CheckInRewardModel? todayReward;

  UserCheckInResp.empty() : this.fromJson({});

  UserCheckInResp.fromJson(Map<String, dynamic> json)
      : checkinCount = json.asInt('checkinCount'),
        checkinRewardList = json.asList<CheckInRewardModel>(
                'checkinRewardList', CheckInRewardModel.toBean) ??
            [],
        inviteRewardList = json.asList<CheckInRewardModel>(
                'inviteRewardList', CheckInRewardModel.toBean) ??
            [],
        remainHbNum = json.asInt('remainHbNum'),
        todayReward = json.asBean<CheckInRewardModel>(
            'todayReward', CheckInRewardModel.toBean);
}

class ReceiveHbResp {
  final String prizeName;
  final int remainHbNum;

  ReceiveHbResp.fromJson(Map<String, dynamic> json)
      : prizeName = json.asString('prizeName'),
        remainHbNum = json.asInt('remainHbNum');
}
