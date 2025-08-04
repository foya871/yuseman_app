/*
 * @Author: wangdazhuang
 * @Date: 2024-11-26 14:47:36
 * @LastEditTime: 2024-11-26 14:54:49
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/model/play/gold_wtch_num_buy_resp_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';

///观影劵购买后的详情model
class GoldWatchNumBuyVideoResp {
  String? authKey;
  bool? canWatch;
  String? videoUrl;

  GoldWatchNumBuyVideoResp({
    required this.authKey,
    required this.canWatch,
    required this.videoUrl,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('authKey', authKey)
      ..put('canWatch', canWatch)
      ..put('videoUrl', videoUrl);
  }

  GoldWatchNumBuyVideoResp.fromJson(Map<String, dynamic> json) {
    authKey = json.asString('authKey', '');
    canWatch = json.asBool('canWatch', false);
    videoUrl = json.asString('videoUrl', '');
  }

  static dynamic toBean(Map<String, dynamic> json) =>
      GoldWatchNumBuyVideoResp.fromJson(json);
}
