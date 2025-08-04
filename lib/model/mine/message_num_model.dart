import 'package:json2dart_safe/json2dart.dart';

class MessageNumModel {
  int? commentNoticeNum;
  String? createdAt;
  int? followedNoticedNum;
  String? id;
  int? praisedNoticeNum;
  String? sysLastCleanTime;
  int? sysNoticeNum;
  String? updatedAt;
  int? userId;

  MessageNumModel({
    this.commentNoticeNum,
    this.createdAt,
    this.followedNoticedNum,
    this.id,
    this.praisedNoticeNum,
    this.sysLastCleanTime,
    this.sysNoticeNum,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('commentNoticeNum', this.commentNoticeNum)
      ..put('createdAt', this.createdAt)
      ..put('followedNoticedNum', this.followedNoticedNum)
      ..put('id', this.id)
      ..put('praisedNoticeNum', this.praisedNoticeNum)
      ..put('sysLastCleanTime', this.sysLastCleanTime)
      ..put('sysNoticeNum', this.sysNoticeNum)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  MessageNumModel.fromJson(Map<String, dynamic> json) {
    this.commentNoticeNum = json.asInt('commentNoticeNum');
    this.createdAt = json.asString('createdAt');
    this.followedNoticedNum = json.asInt('followedNoticedNum');
    this.id = json.asString('id');
    this.praisedNoticeNum = json.asInt('praisedNoticeNum');
    this.sysLastCleanTime = json.asString('sysLastCleanTime');
    this.sysNoticeNum = json.asInt('sysNoticeNum');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static MessageNumModel toBean(Map<String, dynamic> json) =>
      MessageNumModel.fromJson(json);
}
