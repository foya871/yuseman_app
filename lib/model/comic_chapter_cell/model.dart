class ComicChapterCellModel {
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

  ComicChapterCellModel(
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

  ComicChapterCellModel.fromJson(Map<String, dynamic> json) {
    canWatch = json['canWatch'];
    chapterId = json['chapterId'];
    chapterNum = json['chapterNum'];
    chapterTitle = json['chapterTitle'];
    comicsId = json['comicsId'];
    coverImg = json['coverImg'];
    createdAt = json['createdAt'];
    domain = json['domain'];
    imgList = json['imgList'].cast<String>();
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
