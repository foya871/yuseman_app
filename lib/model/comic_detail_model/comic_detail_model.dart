import 'package:yuseman_app/model/comic_chapter_detail_model/comic_chapter_detail_model.dart';

class ComicDetailModel {
  String? backImg;
  bool? buy;
  List<ComicChapterDetailModel>? chapterList;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  int? commentNum;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeReviewCount;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  bool? isLike;
  int? lastWatchChapterId;
  String? logo;
  String? nickName;
  int? portrayNum;
  int? price;
  double? score;
  bool? scoredFlag;
  int? starRating;
  List<TagList>? tagList;
  int? type;
  String? updatedAt;
  int? userId;
  int? watchCondition;
  String? authorName;
  ComicDetailModel(
      {backImg,
      buy,
      chapterList,
      chapterNewNum,
      classList,
      comicsId,
      comicsTitle,
      commentNum,
      coverImg,
      createdAt,
      domain,
      fakeLikes,
      fakeReviewCount,
      fakeWatchTimes,
      info,
      isEnd,
      isLike,
      lastWatchChapterId,
      logo,
      nickName,
      portrayNum,
      price,
      score,
      scoredFlag,
      starRating,
      tagList,
      type,
      updatedAt,
      userId,
      watchCondition,
      authorName});

  ComicDetailModel.fromJson(Map<String, dynamic> json) {
    backImg = json['backImg'];
    buy = json['buy'];
    if (json['chapterList'] != null) {
      chapterList = <ComicChapterDetailModel>[];
      json['chapterList'].forEach((v) {
        chapterList!.add(ComicChapterDetailModel.fromJson(v));
      });
    }
    chapterNewNum = json['chapterNewNum'];
    if (json['classList'] != null) {
      classList = <ClassList>[];
      json['classList'].forEach((v) {
        classList!.add(ClassList.fromJson(v));
      });
    }
    comicsId = json['comicsId'];
    comicsTitle = json['comicsTitle'];
    commentNum = json['commentNum'];
    coverImg = json['coverImg'];
    createdAt = json['createdAt'];
    domain = json['domain'];
    fakeLikes = json['fakeLikes'];
    fakeReviewCount = json['fakeReviewCount'];
    fakeWatchTimes = json['fakeWatchTimes'];
    info = json['info'];
    isEnd = json['isEnd'];
    isLike = json['isLike'];
    lastWatchChapterId = json['lastWatchChapterId'];
    logo = json['logo'];
    nickName = json['nickName'];
    portrayNum = json['portrayNum'];
    price = json['price'];
    if (json['score'] == 0) {
      score = 0.0;
    } else {
      score = json['score'];
    }
    scoredFlag = json['scoredFlag'];
    starRating = json['starRating'];
    if (json['tagList'] != null) {
      tagList = <TagList>[];
      json['tagList'].forEach((v) {
        tagList!.add(TagList.fromJson(v));
      });
    }
    type = json['type'];
    updatedAt = json['updatedAt'];
    userId = json['userId'];
    watchCondition = json['watchCondition'];
    authorName = json['authorName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['backImg'] = backImg;
    data['buy'] = buy;
    if (chapterList != null) {
      data['chapterList'] = chapterList!.map((v) => v.toJson()).toList();
    }
    data['chapterNewNum'] = chapterNewNum;
    if (classList != null) {
      data['classList'] = classList!.map((v) => v.toJson()).toList();
    }
    data['comicsId'] = comicsId;
    data['comicsTitle'] = comicsTitle;
    data['commentNum'] = commentNum;
    data['coverImg'] = coverImg;
    data['createdAt'] = createdAt;
    data['domain'] = domain;
    data['fakeLikes'] = fakeLikes;
    data['fakeReviewCount'] = fakeReviewCount;
    data['fakeWatchTimes'] = fakeWatchTimes;
    data['info'] = info;
    data['isEnd'] = isEnd;
    data['isLike'] = isLike;
    data['lastWatchChapterId'] = lastWatchChapterId;
    data['logo'] = logo;
    data['nickName'] = nickName;
    data['portrayNum'] = portrayNum;
    data['price'] = price;
    data['score'] = score;
    data['scoredFlag'] = scoredFlag;
    data['starRating'] = starRating;
    if (tagList != null) {
      data['tagList'] = tagList!.map((v) => v.toJson()).toList();
    }
    data['type'] = type;
    data['updatedAt'] = updatedAt;
    data['userId'] = userId;
    data['watchCondition'] = watchCondition;
    data['authorName'] = authorName;
    return data;
  }
}

class ClassList {
  int? classId;
  String? title;

  ClassList({classId, title});

  ClassList.fromJson(Map<String, dynamic> json) {
    classId = json['classId'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['classId'] = classId;
    data['title'] = title;
    return data;
  }
}

class TagList {
  int? tagId;
  String? title;

  TagList({tagId, title});

  TagList.fromJson(Map<String, dynamic> json) {
    tagId = json['tagId'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tagId'] = tagId;
    data['title'] = title;
    return data;
  }
}
