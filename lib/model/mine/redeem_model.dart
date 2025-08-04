import 'package:json2dart_safe/json2dart.dart';

class RedeemModel {
  String? cardName;
  String? reCode;
  String? usedTime;
  int? status;
  int? vipDay;
  RedeemModel(
      {this.cardName, this.reCode, this.usedTime, this.status, this.vipDay});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cardName', cardName)
      ..put('reCode', reCode)
      ..put('usedTime', usedTime)
      ..put('status', status)
      ..put('vipDay', vipDay);
  }

  RedeemModel.fromJson(Map<String, dynamic> json) {
    cardName = json.asString('cardName');
    reCode = json.asString('reCode');
    usedTime = json.asString('usedTime');
    status = json.asInt('status');
    vipDay = json.asInt('vipDay');
  }

  static RedeemModel toBean(Map<String, dynamic> json) =>
      RedeemModel.fromJson(json);
}
