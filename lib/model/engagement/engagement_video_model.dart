import 'package:json2dart_safe/json2dart.dart';

class EngagementVideoModel {
  String? authKey; //鉴权key
  List<String>? coverImg; //封面
  String? fileId; //文件Id
  int? playTime; //时长
  int? size; //文件size,单位byte
  int? type; //媒体类型：0-图片 1-视频 2-音频
  String? url; //媒体文件地址

  EngagementVideoModel({
    this.authKey,
    this.coverImg,
    this.fileId,
    this.playTime,
    this.size,
    this.type,
    this.url,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authKey', authKey)
      ..put('coverImg', coverImg)
      ..put('fileId', fileId)
      ..put('playTime', playTime)
      ..put('size', size)
      ..put('type', type)
      ..put('url', url);
  }

  EngagementVideoModel.fromJson(Map<String, dynamic> json) {
    authKey = json.asString('authKey');
    coverImg = json.asList<String>('coverImg');
    fileId = json.asString('fileId');
    playTime = json.asInt('playTime');
    size = json.asInt('size');
    type = json.asInt('type');
    url = json.asString('url');
  }

  static EngagementVideoModel toBean(dynamic json) => EngagementVideoModel.fromJson(json);
}
