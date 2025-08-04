import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/utils/enum.dart';

/// 博主
class BloggerModel {
  String? area;
  int? bu;
  String? bust;
  UserGenderType? gender;
  bool? isAttention;
  String? logo;
  String? nickName;
  int? playNum;
  int? userId;
  int? workNum;
  int? dynNum;

  BloggerModel.addText(
    this.nickName,
  );

  BloggerModel.empty() : this.fromJson({});

  BloggerModel.fromJson(Map<String, dynamic> json)
      : area = json.asString('area'),
        bu = json.asInt('bu'),
        bust = json.asString('bust'),
        gender = json.asInt('gender', UserGenderTypeEnum.none),
        isAttention = json.asBool('isAttention'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        playNum = json.asInt('playNum'),
        userId = json.asInt('userId'),
        workNum = json.asInt('workNum'),
        dynNum = json.asInt('dynNum');

  static dynamic toBean(dynamic json) => BloggerModel.fromJson(json);
}
