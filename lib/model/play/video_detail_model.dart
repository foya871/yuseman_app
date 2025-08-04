import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/env/environment_service.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/extension.dart';
import '../video_base_model.dart';
import 'cdn_model.dart';
import '../axis_cover.dart';

///演员model
class PermformersModel {
  String? briefIntroduction;
  String? logo;
  int? performerId;
  String? performerName;

  PermformersModel({
    briefIntroduction,
    logo,
    performerId,
    performerName,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('briefIntroduction', briefIntroduction)
      ..put('logo', logo)
      ..put('performerId', performerId)
      ..put('performerName', performerName);
  }

  PermformersModel.fromJson(Map<String, dynamic> json) {
    briefIntroduction = json.asString('briefIntroduction');
    logo = json.asString('logo');
    performerId = json.asInt('performerId');
    performerName = json.asString('performerName');
  }

  static dynamic toBean(Map json) =>
      PermformersModel.fromJson(Map<String, dynamic>.from(json));
}

///视频详情model
class VideoDetail extends AxisCover {
  bool? attention;
  String? authKey;
  int? bu;
  bool? canWatch;
  String? checkSum;
  int? collectionId;
  String? collectionName;
  int? commentNum;
  List<String>? coverImg;
  String? createdAt;
  int? fakeFavorites;
  int? fakeLikes;
  int? fakeShareNum;
  int? fakeWatchNum;
  bool? favorite;
  int? height;
  bool? like;
  String? logo;
  String? nickName;
  int? playTime;
  double? price;
//不能关于原因 1-无次数 2-需要付费 3-需要vip 4-无粉丝团门票
  VideoReasonTypeEnum? reasonType;
  int? size;
  String? title;
  int? userId;
  List<String>? verticalImg;
  int? videoId;
//视频类型：0-普通视频 1-VIP视频 2-付费视频
  VideoTypeEnum? videoType;
  String? videoUrl;
  int? width;
  int? workNum;
  List<String>? tagTitles;
  CdnRsp? cdnRes;
  int? mark;
  VideoMarkType? videoMark;
  int? contentId;
  Uri get authPlayUrl => Uri.parse(
      '${Environment.kbaseAPI}m3u8/decode/authPath?path=${videoUrl ?? ''}&auth_key=${authKey ?? ''}&id=${cdnRes?.id ?? ''}');
  List<VideoBaseModel>? collectionVideos;
  bool favoriteCollection = false;

  String? videoIntroduction;
  int? score;
  List<VideoBaseModel>? serialVideos;
  List<PermformersModel>? performers;

  @override
  String get vCover => verticalImg?.firstOrNull ?? '';
  @override
  String get hCover => coverImg?.firstOrNull ?? '';
  String get priceText => price?.toStringAsShort() ?? '';
  VideoDetail({
    favoriteCollection,
    contentId,
    attention,
    authKey,
    bu,
    mark,
    videoMark,
    canWatch,
    checkSum,
    collectionId,
    collectionName,
    commentNum,
    coverImg,
    createdAt,
    fakeFavorites,
    fakeLikes,
    fakeShareNum,
    fakeWatchNum,
    favorite,
    height,
    like,
    logo,
    nickName,
    playTime,
    price,
    reasonType,
    size,
    title,
    userId,
    verticalImg,
    videoId,
    videoType,
    videoUrl,
    width,
    workNum,
    tags,
    cdnRes,
    collectionVideos,
    videoIntroduction,
    score,
    serialVideos,
    performers,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('contentId', contentId)
      ..put('favoriteCollection', favoriteCollection)
      ..put('collectionVideos', collectionVideos)
      ..put('attention', attention)
      ..put('authKey', authKey)
      ..put('bu', bu)
      ..put('mark', mark)
      ..put('videoMark', videoMark)
      ..put('canWatch', canWatch)
      ..put('checkSum', checkSum)
      ..put('collectionId', collectionId)
      ..put('collectionName', collectionName)
      ..put('commentNum', commentNum)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('fakeFavorites', fakeFavorites)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeShareNum', fakeShareNum)
      ..put('fakeWatchNum', fakeWatchNum)
      ..put('favorite', favorite)
      ..put('height', height)
      ..put('like', like)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('size', size)
      ..put('title', title)
      ..put('userId', userId)
      ..put('verticalImg', verticalImg)
      ..put('videoId', videoId)
      ..put('videoType', videoType)
      ..put('videoUrl', videoUrl)
      ..put('width', width)
      ..put('workNum', workNum)
      ..put('cdnRes', cdnRes)
      ..put('videoIntroduction', videoIntroduction)
      ..put('score', score)
      ..put('serialVideos', serialVideos)
      ..put('performers', performers)
      ..put('tags', tagTitles);
  }

  VideoDetail.fromJson(Map<String, dynamic> json) {
    tagTitles = json.asList('tagTitles') ?? [];
    attention = json.asBool('attention');
    authKey = json.asString('authKey');
    bu = json.asInt('bu');
    contentId = json.asInt('contentId');
    mark = json.asInt('mark', 1);
    videoMark = json.asInt('videoMark', VideoMarkTypeEnum.long);
    canWatch = json.asBool('canWatch');
    checkSum = json.asString('checkSum');
    collectionId = json.asInt('collectionId');
    collectionName = json.asString('collectionName');
    commentNum = json.asInt('commentNum');
    coverImg = json.asList<String>('coverImg');
    createdAt = json.asString('createdAt');
    fakeFavorites = json.asInt('fakeFavorites');
    fakeLikes = json.asInt('fakeLikes');
    fakeShareNum = json.asInt('fakeShareNum');
    fakeWatchNum = json.asInt('fakeWatchNum');
    favorite = json.asBool('favorite');
    height = json.asInt('height');
    like = json.asBool('like');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    playTime = json.asInt('playTime');
    price = json.asDouble('price');
    reasonType = json.asInt('reasonType');
    size = json.asInt('size');
    title = json.asString('title');
    userId = json.asInt('userId');
    verticalImg = json.asList<String>('verticalImg', null);
    videoId = json.asInt('videoId');
    videoType = json.asInt('videoType');
    videoUrl = json.asString('videoUrl');
    width = json.asInt('width');
    workNum = json.asInt('workNum');
    favoriteCollection = json.asBool("favoriteCollection");
    cdnRes = json.asBean("cdnRes", CdnRsp.toBean);
    collectionVideos =
        json.asList('collectionVideos', VideoBaseModel.toBean) ?? [];

    videoIntroduction = json.asString("videoIntroduction");
    score = json.asInt('score');

    performers = json.asList("performers", PermformersModel.toBean);
    serialVideos = json.asList('serialVideos', VideoBaseModel.toBean) ?? [];
  }

  static dynamic toBean(Map json) =>
      VideoDetail.fromJson(Map<String, dynamic>.from(json));
}
