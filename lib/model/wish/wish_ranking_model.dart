import 'package:json2dart_safe/json2dart.dart';

class WishRankingModel {
  String? comicsTitle;
  int? realSupportCount;
  int? supportCount;
  bool? supportFlag;
  int? wishId;

  WishRankingModel({
    this.comicsTitle,
    this.realSupportCount,
    this.supportCount,
    this.supportFlag,
    this.wishId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('comicsTitle', this.comicsTitle)
      ..put('realSupportCount', this.realSupportCount)
      ..put('supportCount', this.supportCount)
      ..put('supportFlag', this.supportFlag)
      ..put('wishId', this.wishId);
  }

  WishRankingModel.fromJson(Map<String, dynamic> json) {
    this.comicsTitle = json.asString('comicsTitle');
    this.realSupportCount = json.asInt('realSupportCount');
    this.supportCount = json.asInt('supportCount');
    this.supportFlag = json.asBool('supportFlag');
    this.wishId = json.asInt('wishId');
  }

  static WishRankingModel toBean(Map<String, dynamic> json) =>
      WishRankingModel.fromJson(json);

  // 修改助力状态的方法
  void toggleSupport() {
    if (supportFlag == false) {
      supportFlag = true;
      supportCount = (supportCount ?? 0) + 1;
    }
  }
}
