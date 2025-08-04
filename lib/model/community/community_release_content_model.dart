import 'package:json2dart_safe/json2dart.dart';

class CommunityReleaseContentModel {
  int? type; //类型 0-文章 1-图片 2-视频

  CommunityReleaseContentModel.addText(
    int this.type,
  );

  CommunityReleaseContentModel.addImage(
    int this.type,
  );

  CommunityReleaseContentModel.addVideo(
    int this.type,
  );

  CommunityReleaseContentModel({
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}..put('type', type);
  }

  CommunityReleaseContentModel.fromJson(Map<String, dynamic> json) {
    type = json.asInt('type');
  }

  static CommunityReleaseContentModel toBean(dynamic json) =>
      CommunityReleaseContentModel.fromJson(json);
}
