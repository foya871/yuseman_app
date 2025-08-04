import 'package:json2dart_safe/json2dart.dart';

import 'package:yuseman_app/utils/enum.dart';

class AdRspModel {
  List<AdvertisementInfos>? advertisementInfos;
  List<AdvertisementPlaces>? advertisementPlaces;
  String? domain;

  AdRspModel({
    this.advertisementInfos,
    this.advertisementPlaces,
    this.domain,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('advertisementInfos',
          advertisementInfos?.map((v) => v.toJson()).toList())
      ..put('advertisementPlaces',
          advertisementPlaces?.map((v) => v.toJson()).toList())
      ..put('domain', domain);
  }

  AdRspModel.fromJson(Map<String, dynamic> json) {
    advertisementInfos = json.asList<AdvertisementInfos>('advertisementInfos',
        (v) => AdvertisementInfos.fromJson(Map<String, dynamic>.from(v)));
    advertisementPlaces = json.asList<AdvertisementPlaces>(
        'advertisementPlaces',
        (v) => AdvertisementPlaces.fromJson(Map<String, dynamic>.from(v)));
    domain = json.asString('domain');
  }

  static AdRspModel toBean(Map<String, dynamic> json) =>
      AdRspModel.fromJson(json);
}

class AdvertisementInfos {
  int? adId;
  String? adImage;
  String? adJump;
  String? adName;
  String? adPlay;
  String? adSerialNumber;
  int? adSort;
  String? adStartTime;
  String? adStopTime;
  String? adType;
  int? adWeight;
  int? clickNum;
  String? createdAt;
  String? id;
  int? jumpType;
  int? minStaySecond;
  String? ownerName;
  String? placeId;
  int? status;
  int? todayIncome;
  String? updatedAt;

  AdvertisementInfos({
    this.adId,
    this.adImage,
    this.adJump,
    this.adName,
    this.adPlay,
    this.adSerialNumber,
    this.adSort,
    this.adStartTime,
    this.adStopTime,
    this.adType,
    this.adWeight,
    this.clickNum,
    this.createdAt,
    this.id,
    this.jumpType,
    this.minStaySecond,
    this.ownerName,
    this.placeId,
    this.status,
    this.todayIncome,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('adId', adId)
      ..put('adImage', adImage)
      ..put('adJump', adJump)
      ..put('adName', adName)
      ..put('adPlay', adPlay)
      ..put('adSerialNumber', adSerialNumber)
      ..put('adSort', adSort)
      ..put('adStartTime', adStartTime)
      ..put('adStopTime', adStopTime)
      ..put('adType', adType)
      ..put('adWeight', adWeight)
      ..put('clickNum', clickNum)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('jumpType', jumpType)
      ..put('minStaySecond', minStaySecond)
      ..put('ownerName', ownerName)
      ..put('placeId', placeId)
      ..put('status', status)
      ..put('todayIncome', todayIncome)
      ..put('updatedAt', updatedAt);
  }

  AdvertisementInfos.fromJson(Map<String, dynamic> json) {
    adId = json.asInt('adId');
    adImage = json.asString('adImage');
    adJump = json.asString('adJump');
    adName = json.asString('adName');
    adPlay = json.asString('adPlay');
    adSerialNumber = json.asString('adSerialNumber');
    adSort = json.asInt('adSort');
    adStartTime = json.asString('adStartTime');
    adStopTime = json.asString('adStopTime');
    adType = json.asString('adType');
    adWeight = json.asInt('adWeight');
    clickNum = json.asInt('clickNum');
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    jumpType = json.asInt('jumpType');
    minStaySecond = json.asInt('minStaySecond');
    ownerName = json.asString('ownerName');
    placeId = json.asString('placeId');
    status = json.asInt('status');
    todayIncome = json.asInt('todayIncome');
    updatedAt = json.asString('updatedAt');
  }
}

class AdvertisementPlaces {
  int? adNumber;
  AdPlaceEnum? adPlaceEnum;
  String? createdAt;
  String? id;
  String? loadTypeEnum;
  String? name;
  String? nickName;
  int? ruleIntervalNum;
  String? updatedAt;

  AdvertisementPlaces({
    this.adNumber,
    this.adPlaceEnum,
    this.createdAt,
    this.id,
    this.loadTypeEnum,
    this.name,
    this.nickName,
    this.ruleIntervalNum,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('adNumber', adNumber)
      ..put('adPlaceEnum', adPlaceEnum)
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('loadTypeEnum', loadTypeEnum)
      ..put('name', name)
      ..put('nickName', nickName)
      ..put('ruleIntervalNum', ruleIntervalNum)
      ..put('updatedAt', updatedAt);
  }

  AdvertisementPlaces.fromJson(Map<String, dynamic> json) {
    adNumber = json.asInt('adNumber');
    adPlaceEnum = json.asString('adPlaceEnum');
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    loadTypeEnum = json.asString('loadTypeEnum');
    name = json.asString('name');
    nickName = json.asString('nickName');
    ruleIntervalNum = json.asInt('ruleIntervalNum');
    updatedAt = json.asString('updatedAt');
  }
}
