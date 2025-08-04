/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 15:37:15
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-07 15:42:25
 * @FilePath: /51yuseman_app/lib/app/model/comment/comment_video_send_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class CommentVideoSendModel {
  String? content;
  int? videoId;
  List<String>? img;
  int? parentId;
  int? topId;

  CommentVideoSendModel({
    content,
    videoId,
    img,
    parentId,
    topId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('content', content)
      ..put('videoId', videoId)
      ..put('img', img)
      ..put('parentId', parentId)
      ..put('topId', topId);
  }

  CommentVideoSendModel.fromJson(Map<String, dynamic> json) {
    content = json.asString('content');
    videoId = json.asInt('videoId');
    img = json.asList<String>('img', null);
    parentId = json.asInt('parentId');
    topId = json.asInt('topId');
  }

  static CommentVideoSendModel toBean(Map<String, dynamic> json) =>
      CommentVideoSendModel.fromJson(json);
}
