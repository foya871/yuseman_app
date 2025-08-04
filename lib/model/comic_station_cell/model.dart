import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';

class ComicStationCellModel {
  int? categoryId;
  List<ComicCellModel>? comicsBaseList;
  String? coverImg;
  String? createdAt;
  String? id;
  String? info;
  int? location;
  int? sortNum;
  int? stationId;
  String? stationName;
  String? stationSubTile;
  bool? status;
  int? type;
  String? updatedAt;
  int? workNum;

  ComicStationCellModel(
      {categoryId,
      comicsBaseList,
      coverImg,
      createdAt,
      id,
      info,
      location,
      sortNum,
      stationId,
      stationName,
      stationSubTile,
      status,
      type,
      updatedAt,
      workNum});

  ComicStationCellModel.fromJson(Map<String, dynamic> json) {
    categoryId = json['categoryId'];
    if (json['comicsBaseList'] != null) {
      comicsBaseList = <ComicCellModel>[];
      json['comicsBaseList'].forEach((v) {
        comicsBaseList!.add(ComicCellModel.fromJson(v));
      });
    }
    coverImg = json['coverImg'];
    createdAt = json['createdAt'];
    id = json['id'];
    info = json['info'];
    location = json['location'];
    sortNum = json['sortNum'];
    stationId = json['stationId'];
    stationName = json['stationName'];
    stationSubTile = json['stationSubTile'];
    status = json['status'];
    type = json['type'];
    updatedAt = json['updatedAt'];
    workNum = json['workNum'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['categoryId'] = categoryId;
    if (comicsBaseList != null) {
      data['comicsBaseList'] = comicsBaseList!.map((v) => v.toJson()).toList();
    }
    data['coverImg'] = coverImg;
    data['createdAt'] = createdAt;
    data['id'] = id;
    data['info'] = info;
    data['location'] = location;
    data['sortNum'] = sortNum;
    data['stationId'] = stationId;
    data['stationName'] = stationName;
    data['stationSubTile'] = stationSubTile;
    data['status'] = status;
    data['type'] = type;
    data['updatedAt'] = updatedAt;
    data['workNum'] = workNum;
    return data;
  }
}
