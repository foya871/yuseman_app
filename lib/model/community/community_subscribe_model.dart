import 'package:json2dart_safe/json2dart.dart';

class CommunitySubscribeModel {
  int? type;
  String? title;
  bool? isSelected;

  CommunitySubscribeModel.addData(
      int this.type, String this.title, bool this.isSelected);

  CommunitySubscribeModel({
    this.type,
    this.title,
    this.isSelected,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('type', type)
      ..put('title', title)
      ..put('isSelected', isSelected);
  }

  CommunitySubscribeModel.fromJson(Map<String, dynamic> json) {
    type = json.asInt('type');
    title = json.asString('title');
    isSelected = json.asBool('isSelected');
  }

  static CommunitySubscribeModel toBean(dynamic json) =>
      CommunitySubscribeModel.fromJson(json);
}
