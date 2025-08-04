import 'package:json2dart_safe/json2dart.dart';

class RechargeResp {
  final String url;

  Map<String, dynamic> toJson() => {'url': url};

  RechargeResp.fromJson(Map<String, dynamic> json) : url = json.asString('url');

  static dynamic toBean(dynamic json) => RechargeResp.fromJson(json);
}
