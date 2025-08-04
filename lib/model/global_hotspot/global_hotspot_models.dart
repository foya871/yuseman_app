import 'package:json2dart_safe/json2dart.dart';

class GlobalHotspotModel {
  final int classifyId;
  final String createdAt;
  final String globalWords;
  final String id;
  final String jumpUrl;
  final int sortNum;
  final int type;
  final String updatedAt;

  GlobalHotspotModel.fromJson(Map<String, dynamic> json)
      : classifyId = json.asInt('classifyId'),
        createdAt = json.asString('createdAt'),
        globalWords = json.asString('globalWords'),
        id = json.asString('id'),
        jumpUrl = json.asString('jumpUrl'),
        sortNum = json.asInt('sortNum'),
        type = json.asInt('type'),
        updatedAt = json.asString('updatedAt');

  static dynamic toBean(dynamic json) => GlobalHotspotModel.fromJson(json);
}
