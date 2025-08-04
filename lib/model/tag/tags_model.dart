/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 16:29:07
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-06 09:32:21
 * @FilePath: /51yuseman_app/lib/app/model/tag/tags_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class TagsModel {
  int? classifyId;
  int? tagsId;
  String? tagsTitle;
  int? sortNum;

  TagsModel({
    this.classifyId,
    this.tagsId,
    this.tagsTitle,
    this.sortNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classifyId', this.classifyId)
      ..put('tagsId', this.tagsId)
      ..put('tagsTitle', this.tagsTitle)
      ..put('sortNum', this.sortNum);
  }

  bool get isEmpty => tagsId == 0;

  TagsModel.empty() : this.fromJson({});

  TagsModel.fromJson(Map<String, dynamic> json) {
    this.classifyId = json.asInt('classifyId');
    this.tagsId = json.asInt('tagsId');
    this.tagsTitle = json.asString('tagsTitle');
    this.sortNum = json.asInt('sortNum');
  }

  static dynamic toBean(Map<String, dynamic> json) => TagsModel.fromJson(json);
}
