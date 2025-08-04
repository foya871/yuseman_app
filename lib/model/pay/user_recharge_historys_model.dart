import 'package:json2dart_safe/json2dart.dart';

class UserRechargeHistorysModel {
  double? amount;
  int? balanceSurplus;
  String? chCode;
  String? createdAt;
  int? currencyType;
  int? deductAmount;
  String? desc;
  String? device;
  int? giveGold;
  int? goldSurplus;
  bool? isFirstReVip;
  int? mark;
  String? nikeName;
  int? operatorId;
  int? ownerId;
  String? ownerLogo;
  String? ownerNickName;
  int? payType;
  int? productId;
  int? rechargeMoney;
  String? remark;
  int? status;
  String? title;
  String? tradeNo;
  int? tranSource;
  int? tranType;
  String? updatedAt;
  int? userId;
  String? userRegAt;

  UserRechargeHistorysModel({
    this.amount,
    this.balanceSurplus,
    this.chCode,
    this.createdAt,
    this.currencyType,
    this.deductAmount,
    this.desc,
    this.device,
    this.giveGold,
    this.goldSurplus,
    this.isFirstReVip,
    this.mark,
    this.nikeName,
    this.operatorId,
    this.ownerId,
    this.ownerLogo,
    this.ownerNickName,
    this.payType,
    this.productId,
    this.rechargeMoney,
    this.remark,
    this.status,
    this.title,
    this.tradeNo,
    this.tranSource,
    this.tranType,
    this.updatedAt,
    this.userId,
    this.userRegAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('amount', this.amount)
      ..put('balanceSurplus', this.balanceSurplus)
      ..put('chCode', this.chCode)
      ..put('createdAt', this.createdAt)
      ..put('currencyType', this.currencyType)
      ..put('deductAmount', this.deductAmount)
      ..put('desc', this.desc)
      ..put('device', this.device)
      ..put('giveGold', this.giveGold)
      ..put('goldSurplus', this.goldSurplus)
      ..put('isFirstReVip', this.isFirstReVip)
      ..put('mark', this.mark)
      ..put('nikeName', this.nikeName)
      ..put('operatorId', this.operatorId)
      ..put('ownerId', this.ownerId)
      ..put('ownerLogo', this.ownerLogo)
      ..put('ownerNickName', this.ownerNickName)
      ..put('payType', this.payType)
      ..put('productId', this.productId)
      ..put('rechargeMoney', this.rechargeMoney)
      ..put('remark', this.remark)
      ..put('status', this.status)
      ..put('title', this.title)
      ..put('tradeNo', this.tradeNo)
      ..put('tranSource', this.tranSource)
      ..put('tranType', this.tranType)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('userRegAt', this.userRegAt);
  }

  UserRechargeHistorysModel.fromJson(Map<String, dynamic> json) {
    this.amount = json.asDouble('amount');
    this.balanceSurplus = json.asInt('balanceSurplus');
    this.chCode = json.asString('chCode');
    this.createdAt = json.asString('createdAt');
    this.currencyType = json.asInt('currencyType');
    this.deductAmount = json.asInt('deductAmount');
    this.desc = json.asString('desc');
    this.device = json.asString('device');
    this.giveGold = json.asInt('giveGold');
    this.goldSurplus = json.asInt('goldSurplus');
    this.isFirstReVip = json.asBool('isFirstReVip');
    this.mark = json.asInt('mark');
    this.nikeName = json.asString('nikeName');
    this.operatorId = json.asInt('operatorId');
    this.ownerId = json.asInt('ownerId');
    this.ownerLogo = json.asString('ownerLogo');
    this.ownerNickName = json.asString('ownerNickName');
    this.payType = json.asInt('payType');
    this.productId = json.asInt('productId');
    this.rechargeMoney = json.asInt('rechargeMoney');
    this.remark = json.asString('remark');
    this.status = json.asInt('status');
    this.title = json.asString('title');
    this.tradeNo = json.asString('tradeNo');
    this.tranSource = json.asInt('tranSource');
    this.tranType = json.asInt('tranType');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.userRegAt = json.asString('userRegAt');
  }

  static UserRechargeHistorysModel toBean(Map<String, dynamic> json) =>
      UserRechargeHistorysModel.fromJson(json);
}
