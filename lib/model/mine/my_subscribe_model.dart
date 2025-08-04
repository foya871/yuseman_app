import 'package:json2dart_safe/json2dart.dart';

class MySubscribeModel {
  int? bloggerId;
  String? bloggerLogo;
  String? bloggerNickName;
  String? expiredTime;
  int? ticketType;

  MySubscribeModel({
    this.bloggerId,
    this.bloggerLogo,
    this.bloggerNickName,
    this.expiredTime,
    this.ticketType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('bloggerId', this.bloggerId)
      ..put('bloggerLogo', this.bloggerLogo)
      ..put('bloggerNickName', this.bloggerNickName)
      ..put('expiredTime', this.expiredTime)
      ..put('ticketType', this.ticketType);
  }

  MySubscribeModel.fromJson(Map<String, dynamic> json) {
    this.bloggerId = json.asInt('bloggerId');
    this.bloggerLogo = json.asString('bloggerLogo');
    this.bloggerNickName = json.asString('bloggerNickName');
    this.expiredTime = json.asString('expiredTime');
    this.ticketType = json.asInt('ticketType');
  }

  static MySubscribeModel toBean(Map<String, dynamic> json) =>
      MySubscribeModel.fromJson(json);
}
