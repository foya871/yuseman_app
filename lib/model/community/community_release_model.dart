import 'package:yuseman_app/model/community/community_video_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class CommunityReleaseModel {
  int? dynamicType; //动态类型:1-图文 2-视频
  String? title; //动态标题
  String? contentText; //动态文本内容
  double? price; //价格
  List<String>? images; //图片
  List<String>? topics; //话题
  CommunityVideoModel? video; //视频

  CommunityReleaseModel({
    this.dynamicType,
    this.title,
    this.contentText,
    this.price,
    this.images,
    this.topics,
    this.video,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicType', dynamicType)
      ..put('title', title)
      ..put('contentText', contentText)
      ..put('price', price)
      ..put('images', images)
      ..put('topics', topics)
      ..put('video', video?.toJson());
  }

  CommunityReleaseModel.fromJson(Map<String, dynamic> json) {
    dynamicType = json.asInt('dynamicType');
    title = json.asString('title');
    contentText = json.asString('contentText');
    price = json.asDouble('price');
    images = json.asList<String>('images');
    topics = json.asList<String>('topics');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityReleaseModel toBean(dynamic json) =>
      CommunityReleaseModel.fromJson(json);
}
