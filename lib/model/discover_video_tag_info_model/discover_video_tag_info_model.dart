import 'package:json2dart_safe/json2dart.dart';

class DiscoverVideoTagInfoModel {
  int? fakeFavorites;
  int? fakeWatchTimes;
  bool? hot;
  bool? isFavorite;
  bool? onlyVip;
  int? tagsId;
  String? tagsTitle;

  DiscoverVideoTagInfoModel({
    this.fakeFavorites,
    this.fakeWatchTimes,
    this.hot,
    this.isFavorite,
    this.onlyVip,
    this.tagsId,
    this.tagsTitle,
  });

  factory DiscoverVideoTagInfoModel.fromJson(Map<String, dynamic> json) {
    return DiscoverVideoTagInfoModel(
      fakeFavorites: json.asInt('fakeFavorites'),
      fakeWatchTimes: json.asInt('fakeWatchTimes'),
      hot: json.asBool('hot'),
      isFavorite: json.asBool('isFavorite'),
      onlyVip: json.asBool('onlyVip'),
      tagsId: json.asInt('tagsId'),
      tagsTitle: json.asString('tagsTitle'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fakeFavorites': fakeFavorites,
      'fakeWatchTimes': fakeWatchTimes,
      'hot': hot,
      'isFavorite': isFavorite,
      'onlyVip': onlyVip,
      'tagsId': tagsId,
      'tagsTitle': tagsTitle,
    };
  }

  DiscoverVideoTagInfoModel toBean() {
    return DiscoverVideoTagInfoModel(
      fakeFavorites: fakeFavorites,
      fakeWatchTimes: fakeWatchTimes,
      hot: hot,
      isFavorite: isFavorite,
      onlyVip: onlyVip,
      tagsId: tagsId,
      tagsTitle: tagsTitle,
    );
  }
}
