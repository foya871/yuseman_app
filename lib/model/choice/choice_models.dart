import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/utils/enum.dart';

class ChoiceBaseModel {
  final int choiceId;
  final String choiceTitle;
  final String coverImg;
  final String createdAt;
  final String desc;
  final String id;
  final ChoiceMark mark;
  final int sortNum;
  final bool status;
  final String updatedAt;
  final int videoNum;

  bool get isEmpty => choiceId == 0;
  bool get isVideo => mark == ChoiceMarkEnum.video;

  ChoiceBaseModel.empty() : this.fromJson({});

  ChoiceBaseModel.fromJson(Map<String, dynamic> json)
      : choiceId = json.asInt('choiceId'),
        choiceTitle = json.asString('choiceTitle'),
        coverImg = json.asString('coverImg'),
        createdAt = json.asString('createdAt'),
        desc = json.asString('desc'),
        id = json.asString('id'),
        mark = json.asInt('mark', ChoiceMarkEnum.none),
        sortNum = json.asInt('sortNum'),
        status = json.asBool('status'),
        updatedAt = json.asString('updatedAt'),
        videoNum = json.asInt('videoNum');
}
