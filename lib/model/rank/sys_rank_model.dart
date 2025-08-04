import 'package:yuseman_app/model/comics/comics_base.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';

class SysRankModel {
  List<ComicsBaseModel>? comicsList;
  String? rankingName;
  List<NovelModel>? fictionList;
  List<VideoBaseModel>? videoList;

  SysRankModel({comicsList, domain, fictionList, videoList});

  SysRankModel.fromJson(Map<String, dynamic> json) {
    if (json['comicsList'] != null) {
      comicsList = <ComicsBaseModel>[];
      json['comicsList'].forEach((v) {
        comicsList!.add(ComicsBaseModel.fromJson(v));
      });
    }
    rankingName = json['rankingName'];
    if (json['fictionList'] != null) {
      fictionList = <NovelModel>[];
      json['fictionList'].forEach((v) {
        fictionList!.add(NovelModel.fromJson(v));
      });
    }
    if (json['videoList'] != null) {
      videoList = <VideoBaseModel>[];
      json['videoList'].forEach((v) {
        videoList!.add(VideoBaseModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (comicsList != null) {
      data['comicsList'] = comicsList!.map((v) => v.toJson()).toList();
    }
    data['rankingName'] = rankingName;
    if (fictionList != null) {
      data['fictionList'] = fictionList!.map((v) => v.toJson()).toList();
    }
    if (videoList != null) {
      data['videoList'] = videoList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
