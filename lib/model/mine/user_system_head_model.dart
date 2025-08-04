import 'package:json2dart_safe/json2dart.dart';

class UserSystemModelResp {
  int? total;
  List<UserSystemHeadModel>? items;
  String? domain;

  UserSystemModelResp({
    this.total,
    this.items,
    this.domain,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('total', total)
      ..put('data', items?.map((v) => v.toJson()).toList())
      ..put('domain', domain);
  }

  UserSystemModelResp.fromJson(Map<String, dynamic> json) {
    total = json.asInt('total');
    items = json.asList<UserSystemHeadModel>(
        'data', (v) => UserSystemHeadModel.fromJson(v));
    domain = json.asString('domain');
  }

  static UserSystemModelResp toBean(Map<String, dynamic> json) =>
      UserSystemModelResp.fromJson(json);
}

class UserSystemHeadModel {
  String? id;
  String? img;
  int? status;
  String? createdAt;
  String? updatedAt;

  UserSystemHeadModel({
    this.id,
    this.img,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('img', img)
      ..put('status', status)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt);
  }

  UserSystemHeadModel.fromJson(Map<dynamic, dynamic> json) {
    id = json.asString('id');
    img = json.asString('img');
    status = json.asInt('status');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }
}
