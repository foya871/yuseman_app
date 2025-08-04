import 'package:json2dart_safe/json2dart.dart';

class RankClassifyModel {
  int? classifyId;
  String? classifyName;

  RankClassifyModel.addTab(
      int this.classifyId, String this.classifyName);

  RankClassifyModel({
    this.classifyId,
    this.classifyName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classifyId', classifyId)
      ..put('classifyName', classifyName);
  }

  RankClassifyModel.fromJson(Map<String, dynamic> json) {
    classifyId = json.asInt('classifyId');
    classifyName = json.asString('classifyName');
  }

  static RankClassifyModel toBean(dynamic json) =>
      RankClassifyModel.fromJson(json);
}
