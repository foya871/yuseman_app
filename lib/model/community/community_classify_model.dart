import 'package:json2dart_safe/json2dart.dart';

class CommunityClassifyModel {
  String? id;
  String? name;
  int? type; //类型：0-话题 1-关注 2-推荐 3-探花
  bool? select;
  int? classifyId;
  String? classifyName;

  CommunityClassifyModel.attention()
      : classifyName = '关注',
        classifyId = 10002;

  CommunityClassifyModel.recommend()
      : classifyName = '推荐',
        classifyId = 10001;

  CommunityClassifyModel.hook()
      : classifyName = '探花基地',
        classifyId = 10003;

  CommunityClassifyModel.addTab(
      String this.name, int this.type, bool this.select);

  CommunityClassifyModel({
    this.id,
    this.name,
    this.type,
    this.select,
    this.classifyId,
    this.classifyName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('name', name)
      ..put('type', type)
      ..put('select', select)
      ..put('classifyId', classifyId)
      ..put('classifyName', classifyName);
  }

  CommunityClassifyModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    name = json.asString('name');
    type = json.asInt('type');
    select = json.asBool('select');
    classifyId = json.asInt('classifyId');
    classifyName = json.asString('classifyName');
  }

  static CommunityClassifyModel toBean(dynamic json) =>
      CommunityClassifyModel.fromJson(json);
}
