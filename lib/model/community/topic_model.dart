import 'package:json2dart_safe/json2dart.dart';

class TopicModel {
  String? id;
  String? name;
  bool? selected;

  TopicModel({
    this.id,
    this.name,
    this.selected,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('name', name)
      ..put('selected', selected);
  }

  TopicModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    name = json.asString('name');
    selected = json.asBool('selected');
  }

  static TopicModel toBean(dynamic json) => TopicModel.fromJson(json);
}
