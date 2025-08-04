/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 15:37:15
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-07 15:41:42
 * @FilePath: /51yuseman_app/lib/app/model/comment/comment_send_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class CommentSendModel {
  String? content;
  int? gossipId;
  List<String>? img;
  int? parentId;
  int? topId;
  int? dynamicId;

  CommentSendModel({
    content,
    gossipId,
    img,
    parentId,
    topId,
    dynamicId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('content', content)
      ..put('gossipId', gossipId)
      ..put('img', img)
      ..put('parentId', parentId)
      ..put('topId', topId)
      ..put('dynamicId', dynamicId);
  }

  CommentSendModel.fromJson(Map<String, dynamic> json) {
    content = json.asString('content');
    gossipId = json.asInt('gossipId');
    img = json.asList<String>('img', null);
    parentId = json.asInt('parentId');
    topId = json.asInt('topId');
    dynamicId = json.asInt('dynamicId');
  }

  static CommentSendModel toBean(Map<String, dynamic> json) =>
      CommentSendModel.fromJson(json);
}
