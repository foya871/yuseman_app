import 'package:json2dart_safe/json2dart.dart';

class CommunityTopicModel {
  String? id; //话题id
  String? introduction; //话题简介
  String? logo; //话题头像
  String? name; //话题名
  int? participate; //参与人数
  List<String>? participateLogo; //参与人头像
  int? postNum; //话题动态数
  int? fakeFavorites; //伪造收藏次数
  int? fakeWatchTimes; //伪造被观看次数
  int? fakeLikeNum; //伪造被关注次数
  bool? isFavorites; //是否收藏

  CommunityTopicModel.empty() : this.fromJson({});

  CommunityTopicModel({
    this.id,
    this.introduction,
    this.logo,
    this.name,
    this.participate,
    this.participateLogo,
    this.postNum,
    this.fakeFavorites,
    this.fakeWatchTimes,
    this.fakeLikeNum,
    this.isFavorites,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('introduction', introduction)
      ..put('logo', logo)
      ..put('name', name)
      ..put('participate', participate)
      ..put('participateLogo', participateLogo)
      ..put('postNum', postNum)
      ..put('fakeFavorites', fakeFavorites)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('fakeLikeNum', fakeLikeNum)
      ..put('isFavorites', isFavorites);
  }

  CommunityTopicModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    introduction = json.asString('introduction');
    logo = json.asString('logo');
    name = json.asString('name');
    participate = json.asInt('participate');
    participateLogo = json.asList<String>('participateLogo');
    postNum = json.asInt('postNum');
    fakeFavorites = json.asInt('fakeFavorites');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    fakeLikeNum = json.asInt('fakeLikeNum');
    isFavorites = json.asBool('isFavorites');
  }

  static CommunityTopicModel toBean(dynamic json) =>
      CommunityTopicModel.fromJson(json);
}
