import 'package:json2dart_safe/json2dart.dart';

class CardsPackModel {
  int? couponsId;
  String? createdAt;
  String? desc;
  String? id;
  String? name;
  int? num;
  int? price;
  int? sortNum;
  int? status;
  int? subscribeType;
  int? type;
  String? updatedAt;

  CardsPackModel({
    this.couponsId,
    this.createdAt,
    this.desc,
    this.id,
    this.name,
    this.num,
    this.price,
    this.sortNum,
    this.status,
    this.subscribeType,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('couponsId', this.couponsId)
      ..put('createdAt', this.createdAt)
      ..put('desc', this.desc)
      ..put('id', this.id)
      ..put('name', this.name)
      ..put('num', this.num)
      ..put('price', this.price)
      ..put('sortNum', this.sortNum)
      ..put('status', this.status)
      ..put('subscribeType', this.subscribeType)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt);
  }

  CardsPackModel.fromJson(Map<String, dynamic> json) {
    this.couponsId = json.asInt('couponsId');
    this.createdAt = json.asString('createdAt');
    this.desc = json.asString('desc');
    this.id = json.asString('id');
    this.name = json.asString('name');
    this.num = json.asInt('num');
    this.price = json.asInt('price');
    this.sortNum = json.asInt('sortNum');
    this.status = json.asInt('status');
    this.subscribeType = json.asInt('subscribeType');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt');
  }

  static CardsPackModel toBean(Map<String, dynamic> json) =>
      CardsPackModel.fromJson(json);
}
