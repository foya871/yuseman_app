import 'package:json2dart_safe/json2dart.dart';

class UserChallengeInfoModel {
  int? challengeNum;
  String? createdAt;
  String? id;
  bool? isStart;
  int? signInNum;
  String? updatedAt;
  int? userId;

  UserChallengeInfoModel({
    this.challengeNum,
    this.createdAt,
    this.id,
    this.isStart,
    this.signInNum,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('challengeNum', this.challengeNum)
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('isStart', this.isStart)
      ..put('signInNum', this.signInNum)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  UserChallengeInfoModel.fromJson(Map<String, dynamic> json) {
    this.challengeNum = json.asInt('challengeNum');
    this.createdAt = json.asString('createdAt');
    this.id = json.asString('id');
    this.isStart = json.asBool('isStart');
    this.signInNum = json.asInt('signInNum');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static UserChallengeInfoModel toBean(Map<String, dynamic> json) =>
      UserChallengeInfoModel.fromJson(json);
}
