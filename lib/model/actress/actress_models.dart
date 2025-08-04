import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/utils/enum.dart';

class ActressVideoModel {
  final int actressId;
  final String actressName;
  final int fakePlayNum;
  final bool favorite;
  final String headImg;
  final int videoNum;
  final List<VideoActressModel> videos;
  // 前端定义
  bool showV;

  ActressVideoModel.fromJson(Map<String, dynamic> json)
      : actressId = json.asInt('actressId'),
        actressName = json.asString('actressName'),
        fakePlayNum = json.asInt('fakePlayNum'),
        favorite = json.asBool('favorite'),
        headImg = json.asString('headImg'),
        videoNum = json.asInt('videoNum'),
        videos = json.asList<VideoActressModel>(
                'videos', VideoActressModel.toBean) ??
            [],
        showV = false;
}

class VideoActressModel {
  final List<String> coverImg;
  final int fakeWatchNum;
  final int playTime;
  final double price;
  final String title;
  final int videoId;
  final VideoTypeEnum videoType;

  String get cover => coverImg.firstOrNull ?? '';

  VideoActressModel.fromJson(Map<String, dynamic> json)
      : coverImg = json.asList<String>('coverImg') ?? [],
        fakeWatchNum = json.asInt('fakeWatchNum'),
        playTime = json.asInt('playTime'),
        price = json.asDouble('price'),
        title = json.asString('title'),
        videoId = json.asInt('videoId'),
        videoType = json.asInt('videoType', VideoTypeValueEnum.None);
  static dynamic toBean(dynamic json) => VideoActressModel.fromJson(json);
}

class ActressModel {
  final int actressId;
  final String actressName;
  final int fakePlayNum;
  bool favorite;
  final String headImg;
  final String selfImg;
  final int videoNum;
  // 前端定义
  bool showV;

  ActressModel.empty() : this.fromJson({});

  bool get isEmpty => actressId == 0;

  ActressModel.fromJson(Map<String, dynamic> json)
      : actressId = json.asInt('actressId'),
        actressName = json.asString('actressName'),
        fakePlayNum = json.asInt('fakePlayNum'),
        favorite = json.asBool('favorite'),
        headImg = json.asString('headImg'),
        selfImg = json.asString('selfImg'),
        videoNum = json.asInt('videoNum'),
        showV = false;
}
