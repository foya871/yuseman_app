import 'package:json2dart_safe/json2dart.dart';

class VideoTagModel {
  final int tagsId;
  final String tagsTitle;

  VideoTagModel.fromJson(Map<String, dynamic> json)
      : tagsId = json.asInt('tagsId'),
        tagsTitle = json.asString('tagsTitle');

  Map<String, dynamic> toJson() {
    return {
      'tagsId': tagsId,
      'tagsTitle': tagsTitle,
    };
  }

  static dynamic toBean(dynamic json) => VideoTagModel.fromJson(json);
}
