import 'package:json2dart_safe/json2dart.dart';

import 'message_conter_model.dart';

class MineMessageModelResp {
  int? total;
  List<MessageConterModel>? items;
  String? domain;

  MineMessageModelResp({
    this.total,
    this.items,
    this.domain,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('total', total)
      ..put('data', items?.map((v) => v.toJson()).toList())
      ..put('domain', domain);
  }

  MineMessageModelResp.fromJson(Map<dynamic, dynamic> json) {
    total = json.asInt('total');
    items = json.asList<MessageConterModel>(
        'data', (v) => MessageConterModel.fromJson(v));
    domain = json.asString('domain');
  }

  static MineMessageModelResp toBean(Map<dynamic, dynamic> json) =>
      MineMessageModelResp.fromJson(json);
}
