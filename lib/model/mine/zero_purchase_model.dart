import 'package:yuseman_app/model/pay/recharge_pay_type_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class ZeroPurchaseModel {
  int? cardType;
  String? desc;
  int? goldNum;
  int? goodsId;
  String? image;
  String? name;
  double? price;
  List<RechargePayTypeModel>? types;

  ZeroPurchaseModel({
    this.cardType,
    this.desc,
    this.goldNum,
    this.goodsId,
    this.image,
    this.name,
    this.price,
    this.types,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cardType', cardType)
      ..put('desc', desc)
      ..put('goldNum', goldNum)
      ..put('goodsId', goodsId)
      ..put('image', image)
      ..put('name', name)
      ..put('price', price)
      ..put('types', types?.map((v) => v.toJson()).toList());
  }

  ZeroPurchaseModel.fromJson(Map<String, dynamic> json) {
    cardType = json.asInt('cardType');
    desc = json.asString('desc');
    goldNum = json.asInt('goldNum');
    goodsId = json.asInt('goodsId');
    image = json.asString('image');
    name = json.asString('name');
    price = json.asDouble('price');
    types = json.asList<RechargePayTypeModel>('types',
        (v) => RechargePayTypeModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static ZeroPurchaseModel toBean(Map<String, dynamic> json) =>
      ZeroPurchaseModel.fromJson(json);
}
