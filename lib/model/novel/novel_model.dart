import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/model/common_tag_model.dart';

import 'novel_chapter.dart';

class NovelModel {
  String? authorName;
  String? backImg;
  bool? canWatch;
  bool? end;
  List<NovelChapter>? chapters;
  int? chapterNewNum;
  int? commentNum;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? feeType;
  int? fictionId;
  int? fictionSpace;
  String? fictionTitle;
  int? fictionType;
  String? info;
  bool? isLike;
  String? logo;
  String? nickName;
  int? price;
  int? reasonType;
  List<CommonTagModel>? tagList;
  String? updatedAt;
  int? userId;

  NovelModel({
    this.authorName,
    this.backImg,
    this.canWatch,
    this.chapters,
    this.chapterNewNum,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.feeType,
    this.fictionId,
    this.fictionSpace,
    this.fictionTitle,
    this.fictionType,
    this.info,
    this.isLike,
    this.logo,
    this.nickName,
    this.price,
    this.reasonType,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authorName', authorName)
      ..put('backImg', backImg)
      ..put('canWatch', canWatch)
      ..put('end', end)
      ..put('chapters', chapters?.map((v) => v.toJson()).toList())
      ..put('chapterNewNum', chapterNewNum)
      ..put('commentNum', commentNum)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('domain', domain)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('feeType', feeType)
      ..put('fictionId', fictionId)
      ..put('fictionSpace', fictionSpace)
      ..put('fictionTitle', fictionTitle)
      ..put('fictionType', fictionType)
      ..put('info', info)
      ..put('isLike', isLike)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('tagList', tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', updatedAt)
      ..put('userId', userId);
  }

  NovelModel.fromJson(Map<String, dynamic> json) {
    authorName = json.asString('authorName');
    backImg = json.asString('backImg');
    canWatch = json.asBool('canWatch');
    end = json.asBool('end');
    chapters = (json['chapters'] as List<dynamic>?)?.map((item) {
      return NovelChapter.fromJson(item);
    }).toList();
    chapterNewNum = json.asInt('chapterNewNum');
    commentNum = json.asInt('commentNum');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    domain = json.asString('domain');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    feeType = json.asInt('feeType');
    fictionId = json.asInt('fictionId');
    fictionSpace = json.asInt('fictionSpace');
    fictionTitle = json.asString('fictionTitle');
    fictionType = json.asInt('fictionType');
    info = json.asString('info');
    isLike = json.asBool('isLike');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    price = json.asInt('price');
    reasonType = json.asInt('reasonType');
    tagList = (json['tagList'] as List<dynamic>?)?.map((item) {
      return CommonTagModel.fromJson(item);
    }).toList();
    updatedAt = json.asString('updatedAt');
    userId = json.asInt('userId');
  }

  static NovelModel toBean(Map<String, dynamic> json) =>
      NovelModel.fromJson(json);
}
