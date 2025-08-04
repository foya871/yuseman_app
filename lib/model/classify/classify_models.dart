/*
 * @Author: wangdazhuang
 * @Date: 2024-11-26 20:00:03
 * @LastEditTime: 2025-01-13 16:56:53
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/model/classify/classify_models.dart
 */
import 'package:json2dart_safe/json2dart.dart';

import 'package:yuseman_app/utils/enum.dart';

/// tab分类
class ClassifyModel {
  final int classifyId;
  final int tagsId;
  final String classifyTitle;
  final String tagsTitle;
  final ClassifyType type;
  // 前端自定义
  ClassifyMark _mark;

  ClassifyMark get mark => _mark;
  void setMark(ClassifyMark mark) => _mark = mark;

  bool get isAnime => mark == ClassifyMarkEnum.anime;
  bool get isShiPin => mark == ClassifyMarkEnum.shiPin;
  bool get isEmpty => tagsId == 0;

  ClassifyModel.empty() : this.fromJson({});

  ClassifyModel.fromJson(Map<String, dynamic> json)
      : tagsId = json.asInt('tagsId'),
        classifyId = json.asInt('classifyId'),
        classifyTitle = json.asString('classifyTitle'),
        tagsTitle = json.asString('tagsTitle'),
        type = json.asInt('type', ClassifyTypeEnum.none),
        _mark = ClassifyMarkEnum.none;
}
