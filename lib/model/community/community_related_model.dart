import 'package:json2dart_safe/json2dart.dart';

class CommunityRelatedModel {
  String? targetId;
  String? title;

  CommunityRelatedModel({
    this.targetId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('targetId', targetId)
      ..put('title', title);
  }

  CommunityRelatedModel.fromJson(Map<String, dynamic> json) {
    targetId = json.asString('targetId');
    title = json.asString('title');
  }

  static CommunityRelatedModel toBean(dynamic json) =>
      CommunityRelatedModel.fromJson(json);
}
