import 'package:json2dart_safe/json2dart.dart';

class ChallengeCompletionNoticeModel {
  List<RecordList>? recordList;
  int? totalUserNum;

  ChallengeCompletionNoticeModel({
    this.recordList,
    this.totalUserNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('recordList', this.recordList?.map((v) => v.toJson()).toList())
      ..put('totalUserNum', this.totalUserNum);
  }

  ChallengeCompletionNoticeModel.fromJson(Map<String, dynamic> json) {
    this.recordList = json.asList<RecordList>(
        'recordList', (v) => RecordList.fromJson(Map<String, dynamic>.from(v)));
    this.totalUserNum = json.asInt('totalUserNum');
  }

  static ChallengeCompletionNoticeModel toBean(Map<String, dynamic> json) =>
      ChallengeCompletionNoticeModel.fromJson(json);
}

class RecordList {
  String? createdAt;
  String? id;
  String? nickName;
  String? updatedAt;
  int? userId;

  RecordList({
    this.createdAt,
    this.id,
    this.nickName,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('nickName', this.nickName)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  RecordList.fromJson(Map<String, dynamic> json) {
    this.createdAt = json.asString('createdAt');
    this.id = json.asString('id');
    this.nickName = json.asString('nickName');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }
}
