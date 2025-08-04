import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/model/engagement/engagement_model.dart';
import 'package:yuseman_app/model/game/adult_game_model.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';

class SearchResModel {
  List<AdultGameModel>? adultGameResList;
  List<ComicCellModel>? comicsList;
  String? domain;
  List<CommunityModel>? dynamicList;
  List<NovelModel>? fictionList;
  List<ComicCellModel>? guessComicsList;
  List<EngagementModel>? meetUserList;
  List<VideoBaseModel>? videoList;

  SearchResModel(
      {adultGameResList,
      comicsList,
      domain,
      dynamicList,
      guessComicsList,
      meetUserList,
      videoList});

  SearchResModel.fromJson(Map<String, dynamic> json) {
    if (json['adultGameResList'] != null) {
      adultGameResList = <AdultGameModel>[];
      json['adultGameResList'].forEach((v) {
        adultGameResList!.add(AdultGameModel.fromJson(v));
      });
    }
    if (json['comicsList'] != null) {
      comicsList = <ComicCellModel>[];
      json['comicsList'].forEach((v) {
        comicsList!.add(ComicCellModel.fromJson(v));
      });
    }
    domain = json['domain'];
    if (json['dynamicList'] != null) {
      dynamicList = <CommunityModel>[];
      json['dynamicList'].forEach((v) {
        dynamicList!.add(CommunityModel.fromJson(v));
      });
    }
    if (json['guessComicsList'] != null) {
      guessComicsList = <ComicCellModel>[];
      json['guessComicsList'].forEach((v) {
        guessComicsList!.add(ComicCellModel.fromJson(v));
      });
    }
    if (json['meetUserList'] != null) {
      meetUserList = <EngagementModel>[];
      json['meetUserList'].forEach((v) {
        meetUserList!.add(EngagementModel.fromJson(v));
      });
    }
    if (json['videoList'] != null) {
      videoList = <VideoBaseModel>[];
      json['videoList'].forEach((v) {
        videoList!.add(VideoBaseModel.fromJson(v));
      });
    }
    if (json['fictionList'] != null) {
      fictionList = <NovelModel>[];
      json['fictionList'].forEach((v) {
        fictionList!.add(NovelModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (adultGameResList != null) {
      data['adultGameResList'] =
          adultGameResList!.map((v) => v.toJson()).toList();
    }
    if (comicsList != null) {
      data['comicsList'] = comicsList!.map((v) => v.toJson()).toList();
    }
    data['domain'] = domain;
    if (dynamicList != null) {
      data['dynamicList'] = dynamicList!.map((v) => v.toJson()).toList();
    }
    if (guessComicsList != null) {
      data['guessComicsList'] =
          guessComicsList!.map((v) => v.toJson()).toList();
    }
    if (meetUserList != null) {
      data['meetUserList'] = meetUserList!.map((v) => v.toJson()).toList();
    }
    if (videoList != null) {
      data['videoList'] = videoList!.map((v) => v.toJson()).toList();
    }
    if (fictionList != null) {
      data['fictionList'] = fictionList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CdnRes {
  String? id;
  String? line;
  int? mark;
  bool? vip;

  CdnRes({id, line, mark, vip});

  CdnRes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    line = json['line'];
    mark = json['mark'];
    vip = json['vip'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['line'] = line;
    data['mark'] = mark;
    data['vip'] = vip;
    return data;
  }
}
