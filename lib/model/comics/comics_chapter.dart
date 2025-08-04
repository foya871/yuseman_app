/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-26 20:12:35
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-26 20:21:02
 * @FilePath: /yuseman_app/lib/app/model/comics/comics_chapter.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
// ignore: camel_case_types
class ComicsChapterModel {
  bool? canWatch;
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  String? createdAt;
  String? domain;
  List<String>? imgList;
  int? reasonType;
  String? updatedAt;
  int? userId;

  ComicsChapterModel(
      {canWatch,
      chapterId,
      chapterNum,
      chapterTitle,
      comicsId,
      coverImg,
      createdAt,
      domain,
      imgList,
      reasonType,
      updatedAt,
      userId});

  ComicsChapterModel.fromJson(Map<String, dynamic> json) {
    canWatch = json['canWatch'];
    chapterId = json['chapterId'];
    chapterNum = json['chapterNum'];
    chapterTitle = json['chapterTitle'];
    comicsId = json['comicsId'];
    coverImg = json['coverImg'];
    createdAt = json['createdAt'];
    domain = json['domain'];

    if (json['imgList'] != null) {
      imgList = <String>[];

      json['imgList'].forEach((v) {
        imgList!.add(v);
      });
    }
    reasonType = json['reasonType'];
    updatedAt = json['updatedAt'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['canWatch'] = canWatch;
    data['chapterId'] = chapterId;
    data['chapterNum'] = chapterNum;
    data['chapterTitle'] = chapterTitle;
    data['comicsId'] = comicsId;
    data['coverImg'] = coverImg;
    data['createdAt'] = createdAt;
    data['domain'] = domain;
    data['imgList'] = imgList;
    data['reasonType'] = reasonType;
    data['updatedAt'] = updatedAt;
    data['userId'] = userId;
    return data;
  }
}
