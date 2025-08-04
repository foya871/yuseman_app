class ComicCellModel {
  String? authorName;
  String? backImg;
  Category? category;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  int? commentNum;
  String? coverImg;
  String? createdAt;
  int? fakeLikes;
  int? fakeReviewCount;
  int? fakeWatchTimes;
  String? id;
  String? info;
  bool? isEnd;
  String? logo;
  String? nickName;
  int? portrayNum;
  int? price;
  int? realLikes;
  int? realReviewCount;
  int? realWatchTimes;
  bool? recommend;
  double? score;
  List<String>? searchTitle;
  int? starRating;
  List<StationList>? stationList;
  int? stationSort;
  int? status;
  List<TagList>? tagList;
  int? type;
  String? updatedAt;
  int? userId;
  int? watchCondition;

  ComicCellModel(
      {authorName,
      backImg,
      category,
      chapterNewNum,
      classList,
      comicsId,
      comicsTitle,
      commentNum,
      coverImg,
      createdAt,
      fakeLikes,
      fakeReviewCount,
      fakeWatchTimes,
      id,
      info,
      isEnd,
      logo,
      nickName,
      portrayNum,
      price,
      realLikes,
      realReviewCount,
      realWatchTimes,
      recommend,
      score,
      searchTitle,
      starRating,
      stationList,
      stationSort,
      status,
      tagList,
      type,
      updatedAt,
      userId,
      watchCondition});

  ComicCellModel.fromJson(Map<String, dynamic> json) {
    authorName = json['authorName'];
    backImg = json['backImg'];
    category =
        json['category'] != null ? Category.fromJson(json['category']) : null;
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
    fakeLikes = json['fakeLikes'];
    fakeReviewCount = json['fakeReviewCount'];
    fakeWatchTimes = json['fakeWatchTimes'];
    id = json['id'];
    info = json['info'];
    isEnd = json['isEnd'];
    logo = json['logo'];
    nickName = json['nickName'];
    portrayNum = json['portrayNum'];
    price = json['price'];
    realLikes = json['realLikes'];
    realReviewCount = json['realReviewCount'];
    realWatchTimes = json['realWatchTimes'];
    recommend = json['recommend'];
    if (json['score'] == 0) {
      score = 0.0;
    } else {
      score = json['score'];
    }
    if (json['searchTitle'] != null) {
      searchTitle = <String>[];
      json['searchTitle'].forEach((v) {
        searchTitle!.add(v);
      });
    }
    starRating = json['starRating'];
    if (json['stationList'] != null) {
      stationList = <StationList>[];
      json['stationList'].forEach((v) {
        stationList!.add(StationList.fromJson(v));
      });
    }
    stationSort = json['stationSort'];
    status = json['status'];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['authorName'] = authorName;
    data['backImg'] = backImg;
    if (category != null) {
      data['category'] = category!.toJson();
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
    data['fakeLikes'] = fakeLikes;
    data['fakeReviewCount'] = fakeReviewCount;
    data['fakeWatchTimes'] = fakeWatchTimes;
    data['id'] = id;
    data['info'] = info;
    data['isEnd'] = isEnd;
    data['logo'] = logo;
    data['nickName'] = nickName;
    data['portrayNum'] = portrayNum;
    data['price'] = price;
    data['realLikes'] = realLikes;
    data['realReviewCount'] = realReviewCount;
    data['realWatchTimes'] = realWatchTimes;
    data['recommend'] = recommend;
    data['score'] = score;
    data['searchTitle'] = searchTitle;
    data['starRating'] = starRating;
    if (stationList != null) {
      data['stationList'] = stationList!.map((v) => v.toJson()).toList();
    }
    data['stationSort'] = stationSort;
    data['status'] = status;
    if (tagList != null) {
      data['tagList'] = tagList!.map((v) => v.toJson()).toList();
    }
    data['type'] = type;
    data['updatedAt'] = updatedAt;
    data['userId'] = userId;
    data['watchCondition'] = watchCondition;
    return data;
  }
}

class Category {
  int? categoryId;
  String? categoryName;

  Category({categoryId, categoryName});

  Category.fromJson(Map<String, dynamic> json) {
    categoryId = json['categoryId'];
    categoryName = json['categoryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['categoryId'] = categoryId;
    data['categoryName'] = categoryName;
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

class StationList {
  int? stationId;
  String? stationName;

  StationList({stationId, stationName});

  StationList.fromJson(Map<String, dynamic> json) {
    stationId = json['stationId'];
    stationName = json['stationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stationId'] = stationId;
    data['stationName'] = stationName;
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
