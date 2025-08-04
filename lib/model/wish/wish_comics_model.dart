import 'package:json2dart_safe/json2dart.dart';

class WishComicsModel {
  List<ComicsInfos>? comicsInfos;
  String? createdAt;
  String? id;
  int? number;
  int? numberId;
  String? updatedAt;

  WishComicsModel({
    this.comicsInfos,
    this.createdAt,
    this.id,
    this.number,
    this.numberId,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('comicsInfos', this.comicsInfos?.map((v) => v.toJson()).toList())
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('number', this.number)
      ..put('numberId', this.numberId)
      ..put('updatedAt', this.updatedAt);
  }

  WishComicsModel.fromJson(Map<String, dynamic> json) {
    this.comicsInfos = (json['comicsInfos'] as List<dynamic>?)?.map((item) {
      return ComicsInfos.fromJson(item);
    }).toList();
    this.createdAt = json.asString('createdAt');
    this.id = json.asString('id');
    this.number = json.asInt('number');
    this.numberId = json.asInt('numberId');
    this.updatedAt = json.asString('updatedAt');
  }

  static WishComicsModel toBean(Map<String, dynamic> json) =>
      WishComicsModel.fromJson(json);
}

class ComicsInfos {
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? id;
  int? price;
  int? watchCondition;

  ComicsInfos({
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.id,
    this.price,
    this.watchCondition,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('coverImg', this.coverImg)
      ..put('id', this.id)
      ..put('price', this.price)
      ..put('watchCondition', this.watchCondition);
  }

  ComicsInfos.fromJson(Map<String, dynamic> json) {
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.coverImg = json.asString('coverImg');
    this.id = json.asString('id');
    this.price = json.asInt('price');
    this.watchCondition = json.asInt('watchCondition');
  }
}
