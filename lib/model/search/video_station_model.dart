/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 14:00:24
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-22 14:01:38
 * @FilePath: /yuseman_app/lib/app/model/search/video_station_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/model/video_base_model.dart';

// ignore: camel_case_types
class videoStationModel {
  int? stationId;
  String? stationName;
  String? subTitle;
  int? type;
  List<VideoBaseModel>? videoList;

  videoStationModel({stationId, stationName, subTitle, type, videoList});

  videoStationModel.fromJson(Map<String, dynamic> json) {
    stationId = json['stationId'];
    stationName = json['stationName'];
    subTitle = json['subTitle'];
    type = json['type'];
    if (json['videoList'] != null) {
      videoList = <VideoBaseModel>[];
      json['videoList'].forEach((v) {
        videoList!.add(VideoBaseModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stationId'] = stationId;
    data['stationName'] = stationName;
    data['subTitle'] = subTitle;
    data['type'] = type;
    if (videoList != null) {
      data['videoList'] = videoList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
