import 'package:json2dart_safe/json2dart.dart';

import '../common_tag_model.dart';


class NovelChaptersDetailsModel {
  String? backImg;
  bool? canWatch;
  int? chapterId;
  String? chapterTitle;
  List<ClassList>? classList;
  int? commentNum;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? fictionSpace;
  int? fictionType;
  String? fictionUrl;
  int? income;
  String? info;
  String? playPath;
  int? playTime;
  int? price;
  int? reasonType;
  int? size;
  List<CommonTagModel>? tagList;
  String? updatedAt;
  int? userId;
  int? feeType;

  NovelChaptersDetailsModel({
    this.backImg,
    this.canWatch,
    this.chapterId,
    this.chapterTitle,
    this.classList,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.fictionSpace,
    this.fictionType,
    this.fictionUrl,
    this.income,
    this.info,
    this.playPath,
    this.playTime,
    this.price,
    this.reasonType,
    this.size,
    this.tagList,
    this.updatedAt,
    this.userId,
    this.feeType,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('backImg', this.backImg)
      ..put('canWatch', this.canWatch)
      ..put('chapterId', this.chapterId)
      ..put('chapterTitle', this.chapterTitle)
      ..put('classList', this.classList?.map((v) => v.toJson()).toList())
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('fictionSpace', this.fictionSpace)
      ..put('fictionType', this.fictionType)
      ..put('fictionUrl', this.fictionUrl)
      ..put('income', this.income)
      ..put('info', this.info)
      ..put('playPath', this.playPath)
      ..put('playTime', this.playTime)
      ..put('price', this.price)
      ..put('reasonType', this.reasonType)
      ..put('size', this.size)
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('feeType', this.feeType)
      ..put('userId', this.userId);
  }

  NovelChaptersDetailsModel.fromJson(Map<String, dynamic> json) {
    this.backImg = json.asString('backImg');
    this.canWatch = json.asBool('canWatch');
    this.chapterId = json.asInt('chapterId');
    this.chapterTitle = json.asString('chapterTitle');
    this.classList = json['classList'] != null
        ? List<ClassList>.from(
            json['classList'].map((x) => ClassList.fromJson(x)))
        : null;
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.domain = json.asString('domain');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.fictionSpace = json.asInt('fictionSpace');
    this.fictionType = json.asInt('fictionType');
    this.fictionUrl = json.asString('fictionUrl');
    this.income = json.asInt('income');
    this.info = json.asString('info');
    this.playPath = json.asString('playPath');
    this.playTime = json.asInt('playTime');
    this.price = json.asInt('price');
    this.reasonType = json.asInt('reasonType');
    this.size = json.asInt('size');
    this.tagList = (json['tagList'] as List<dynamic>?)?.map((item) {
      return CommonTagModel.fromJson(item);
    }).toList();
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.feeType = json.asInt('feeType');
  }

  static NovelChaptersDetailsModel toBean(Map<String, dynamic> json) =>
      NovelChaptersDetailsModel.fromJson(json);
}

class ClassList {
  int? classId;
  String? title;

  ClassList({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('title', this.title);
  }

  ClassList.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.title = json.asString('title');
  }
}
