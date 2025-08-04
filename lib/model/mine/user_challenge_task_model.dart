import 'package:json2dart_safe/json2dart.dart';

class UserChallengeTaskModel {
  String? challengeDesc;
  int? challengeNum;
  int? challengeType;
  bool? isBeforeChallenge;
  int? progressNum;
  List<RecordList>? recordList;
  int? signInNum;
  int? todayStatus;

  UserChallengeTaskModel({
    this.challengeDesc,
    this.challengeNum,
    this.challengeType,
    this.isBeforeChallenge,
    this.progressNum,
    this.recordList,
    this.signInNum,
    this.todayStatus,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('challengeDesc', this.challengeDesc)
      ..put('challengeNum', this.challengeNum)
      ..put('challengeType', this.challengeType)
      ..put('isBeforeChallenge', this.isBeforeChallenge)
      ..put('progressNum', this.progressNum)
      ..put('recordList', this.recordList?.map((v) => v.toJson()).toList())
      ..put('signInNum', this.signInNum)
      ..put('todayStatus', this.todayStatus);
  }

  UserChallengeTaskModel.fromJson(Map<String, dynamic> json) {
    this.challengeDesc = json.asString('challengeDesc');
    this.challengeNum = json.asInt('challengeNum');
    this.challengeType = json.asInt('challengeType');
    this.isBeforeChallenge = json.asBool('isBeforeChallenge');
    this.progressNum = json.asInt('progressNum');
    this.recordList = json.asList<RecordList>(
        'recordList', (v) => RecordList.fromJson(Map<String, dynamic>.from(v)));
    this.signInNum = json.asInt('signInNum');
    this.todayStatus = json.asInt('todayStatus');
  }

  static UserChallengeTaskModel toBean(Map<String, dynamic> json) =>
      UserChallengeTaskModel.fromJson(json);
}

class RecordList {
  String? challengeDesc;
  int? challengeType;
  String? createdAt;
  String? id;
  bool? isEnd;
  String? recordDate;
  int? recordId;
  int? status;
  int? supplementSignInType;
  String? updatedAt;
  int? userId;

  RecordList({
    this.challengeDesc,
    this.challengeType,
    this.createdAt,
    this.id,
    this.isEnd,
    this.recordDate,
    this.recordId,
    this.status,
    this.supplementSignInType,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('challengeDesc', this.challengeDesc)
      ..put('challengeType', this.challengeType)
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('isEnd', this.isEnd)
      ..put('recordDate', this.recordDate)
      ..put('recordId', this.recordId)
      ..put('status', this.status)
      ..put('supplementSignInType', this.supplementSignInType)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  RecordList.fromJson(Map<String, dynamic> json) {
    this.challengeDesc = json.asString('challengeDesc');
    this.challengeType = json.asInt('challengeType');
    this.createdAt = json.asString('createdAt');
    this.id = json.asString('id');
    this.isEnd = json.asBool('isEnd');
    this.recordDate = json.asString('recordDate');
    this.recordId = json.asInt('recordId');
    this.status = json.asInt('status');
    this.supplementSignInType = json.asInt('supplementSignInType');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }
}
