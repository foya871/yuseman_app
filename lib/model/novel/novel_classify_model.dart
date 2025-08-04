/*
 * @Author: wangdazhuang
 * @Date: 2024-11-22 14:48:40
 * @LastEditTime: 2025-01-13 16:46:55
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/model/novel/novel_classify_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';

class NovelClassifyModel {
  int? tagId;
  String? title;

  NovelClassifyModel({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.tagId)
      ..put('title', this.title);
  }

  NovelClassifyModel.fromJson(Map<String, dynamic> json) {
    this.tagId = json.asInt('tagId');
    this.title = json.asString('title');
  }

  static NovelClassifyModel toBean(Map<String, dynamic> json) =>
      NovelClassifyModel.fromJson(json);
}
