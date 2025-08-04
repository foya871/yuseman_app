/*
 * @Author: wangdazhuang
 * @Date: 2024-09-26 17:25:01
 * @LastEditTime: 2024-11-22 16:33:48
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/model/play/cdn_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';

class CdnRsp {
  String? id;
  String? line;
  String? mark;
  bool? vip;

  CdnRsp({
    id,
    line,
    mark,
    vip,
  });

  Map<dynamic, dynamic> toJson() {
    return <dynamic, dynamic>{}
      ..put('id', id)
      ..put('line', line)
      ..put('mark', mark)
      ..put('vip', vip);
  }

  CdnRsp.fromJson(Map<dynamic, dynamic> json) {
    id = json.asString('id');
    line = json.asString('line');
    mark = json.asString('mark');
    vip = json.asBool('vip');
  }

  static dynamic toBean(Map<dynamic, dynamic> json) => CdnRsp.fromJson(json);
}
