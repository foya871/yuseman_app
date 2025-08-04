import 'package:yuseman_app/model/pay/recharge_pay_type_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class VipCardModel {
  String? activityImg;
  int? cardId;
  String? cardName;
  int? cardType;
  String? desc;
  double? disPrice;
  String? expiredDate;
  int? expiredTime;
  bool? isActivity;
  bool? isDeduct;
  bool? isNewUserDeduct;
  double? price;
  List<RightsDesc>? rightsDesc;
  String? startDate;
  List<RechargePayTypeModel>? types;
  int? vipNumber;
  String? assetsCardType;
  String? assetsCardBg;
  String? assetsCardDesc;

  VipCardModel({
    this.activityImg,
    this.cardId,
    this.cardName,
    this.cardType,
    this.desc,
    this.disPrice,
    this.expiredDate,
    this.expiredTime,
    this.isActivity,
    this.isDeduct,
    this.isNewUserDeduct,
    this.price,
    this.rightsDesc,
    this.startDate,
    this.types,
    this.vipNumber,
    this.assetsCardType,
    this.assetsCardBg,
    this.assetsCardDesc,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('activityImg', activityImg)
      ..put('cardId', cardId)
      ..put('cardName', cardName)
      ..put('cardType', cardType)
      ..put('desc', desc)
      ..put('disPrice', disPrice)
      ..put('expiredDate', expiredDate)
      ..put('expiredTime', expiredTime)
      ..put('isActivity', isActivity)
      ..put('isDeduct', isDeduct)
      ..put('isNewUserDeduct', isNewUserDeduct)
      ..put('price', price)
      ..put('rightsDesc', rightsDesc?.map((v) => v.toJson()).toList())
      ..put('startDate', startDate)
      ..put('types', types?.map((v) => v.toJson()).toList())
      ..put('vipNumber', vipNumber);
  }

  VipCardModel.fromJson(Map<String, dynamic> json) {
    activityImg = json.asString('activityImg');
    cardId = json.asInt('cardId');
    cardName = json.asString('cardName');
    cardType = json.asInt('cardType');
    desc = json.asString('desc');
    disPrice = json.asDouble('disPrice');
    expiredDate = json.asString('expiredDate');
    expiredTime = json.asInt('expiredTime');
    isActivity = json.asBool('isActivity');
    isDeduct = json.asBool('isDeduct');
    isNewUserDeduct = json.asBool('isNewUserDeduct');
    price = json.asDouble('price');
    rightsDesc = json.asList<RightsDesc>(
        'rightsDesc', (v) => RightsDesc.fromJson(Map<String, dynamic>.from(v)));
    startDate = json.asString('startDate');
    types = json.asList<RechargePayTypeModel>('types',
        (v) => RechargePayTypeModel.fromJson(Map<String, dynamic>.from(v)));
    vipNumber = json.asInt('vipNumber');
    assetsCardType = json.asString('assetsCardType');
    assetsCardBg = json.asString('assetsCardBg');
    assetsCardDesc = json.asString('assetsCardDesc');
  }

  static dynamic toBean(dynamic json) => VipCardModel.fromJson(json);
}

class RightsDesc {
  String? desc;
  String? title;

  RightsDesc({
    this.desc,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('desc', desc)
      ..put('title', title);
  }

  RightsDesc.fromJson(Map<String, dynamic> json) {
    desc = json.asString('desc');
    title = json.asString('title');
  }
}
