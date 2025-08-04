/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 09:23:02
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-22 10:18:35
 * @FilePath: /yuseman_app/lib/app/model/search/search_rec_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/model/comic_cell_model/comic_cell_model.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/model/video_base_model.dart';

class SearchRecModel {
  List<ComicCellModel>? comicsList;
  String? domain;
  List<NovelModel>? fictionList;
  List<VideoBaseModel>? videoList;

  SearchRecModel({comicsList, domain, fictionList, videoList});

  SearchRecModel.fromJson(Map<String, dynamic> json) {
    if (json['comicsList'] != null) {
      comicsList = <ComicCellModel>[];
      json['comicsList'].forEach((v) {
        comicsList!.add(ComicCellModel.fromJson(v));
      });
    }
    domain = json['domain'];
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
    data['domain'] = domain;
    if (fictionList != null) {
      data['fictionList'] = fictionList!.map((v) => v.toJson()).toList();
    }
    if (videoList != null) {
      data['videoList'] = videoList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
