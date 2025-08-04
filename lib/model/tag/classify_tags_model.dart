/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 17:19:28
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-09-02 14:06:44
 * @FilePath: /yuseman_app/lib/src/model/tag/classify_tags_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class ClassifyTagsModel {
  int? classifyId;
  String? classifyTitle;
  List<Tags>? tags;

  ClassifyTagsModel({
    this.classifyId,
    this.classifyTitle,
    this.tags,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classifyId', this.classifyId)
      ..put('classifyTitle', this.classifyTitle)
      ..put('tags', this.tags?.map((v) => v.toJson()).toList());
  }

  ClassifyTagsModel.fromJson(Map<String, dynamic> json) {
    this.classifyId = json.asInt('classifyId');
    this.classifyTitle = json.asString('classifyTitle');
    this.tags = json.asList<Tags>(
        'tags', (v) => Tags.fromJson(Map<String, dynamic>.from(v)));
  }

  static ClassifyTagsModel toBean(Map<String, dynamic> json) =>
      ClassifyTagsModel.fromJson(json);
}

class Tags {
  int? classifyId;
  int? sortNum;
  int? tagsId;
  String? tagsTitle;

  Tags({
    this.classifyId,
    this.sortNum,
    this.tagsId,
    this.tagsTitle,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classifyId', this.classifyId)
      ..put('sortNum', this.sortNum)
      ..put('tagsId', this.tagsId)
      ..put('tagsTitle', this.tagsTitle);
  }

  Tags.fromJson(Map<String, dynamic> json) {
    this.classifyId = json.asInt('classifyId');
    this.sortNum = json.asInt('sortNum');
    this.tagsId = json.asInt('tagsId');
    this.tagsTitle = json.asString('tagsTitle');
  }
}
