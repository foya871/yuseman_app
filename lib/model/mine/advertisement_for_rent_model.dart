import 'package:json2dart_safe/json2dart.dart';

class AdvertisementForRentModel {
  String? contactNo;
  String? createdAt;
  String? id;
  int? sortNum;
  String? title;
  String? updatedAt;

  AdvertisementForRentModel({
    this.contactNo,
    this.createdAt,
    this.id,
    this.sortNum,
    this.title,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('contactNo', this.contactNo)
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('sortNum', this.sortNum)
      ..put('title', this.title)
      ..put('updatedAt', this.updatedAt);
  }

  AdvertisementForRentModel.fromJson(Map<String, dynamic> json) {
    this.contactNo = json.asString('contactNo');
    this.createdAt = json.asString('createdAt');
    this.id = json.asString('id');
    this.sortNum = json.asInt('sortNum');
    this.title = json.asString('title');
    this.updatedAt = json.asString('updatedAt');
  }

  static AdvertisementForRentModel toBean(Map<String, dynamic> json) =>
      AdvertisementForRentModel.fromJson(json);
}
