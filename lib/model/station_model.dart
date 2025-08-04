import 'package:json2dart_safe/json2dart.dart';

import 'package:yuseman_app/utils/enum.dart';
import 'video_base_model.dart';

// 频道
class StationModel {
  final int stationId;
  final String stationName;
  final String subTitle;
  final StationType type;
  final List<VideoBaseModel> videoList;

  StationModel.empty() : this.fromJson({});

  bool get isEmpty => stationId == 0;
  int get pageSize => StationTypeEnum.pageSize(type);

  StationModel.fromJson(Map<String, dynamic> json)
      : stationId = json.asInt('stationId'),
        stationName = json.asString('stationName'),
        subTitle = json.asString('subTitle'),
        type = json.asInt('type', StationTypeEnum.none),
        videoList =
            json.asList<VideoBaseModel>('videoList', VideoBaseModel.toBean) ??
                [];

  static dynamic toBean(dynamic json) => StationModel.fromJson(json);
}
