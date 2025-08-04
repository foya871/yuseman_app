class ComicCommendCellModel {
  int? beUserId;
  String? beUserName;
  int? comicsId;
  int? commentId;
  String? content;
  String? createdAt;
  int? fakeLikes;
  bool? isLike;
  String? logo;
  String? nickName;
  int? parentId;
  int? replyNum;
  int? type;
  int? userId;
  int? vipType;

  ComicCommendCellModel(
      {beUserId,
      beUserName,
      comicsId,
      commentId,
      content,
      createdAt,
      fakeLikes,
      isLike,
      logo,
      nickName,
      parentId,
      replyNum,
      type,
      userId,
      vipType});

  ComicCommendCellModel.fromJson(Map<String, dynamic> json) {
    beUserId = json['beUserId'];
    beUserName = json['beUserName'];
    comicsId = json['comicsId'];
    commentId = json['commentId'];
    content = json['content'];
    createdAt = json['createdAt'];
    fakeLikes = json['fakeLikes'];
    isLike = json['isLike'];
    logo = json['logo'];
    nickName = json['nickName'];
    parentId = json['parentId'];
    replyNum = json['replyNum'];
    type = json['type'];
    userId = json['userId'];
    vipType = json['vipType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['beUserId'] = beUserId;
    data['beUserName'] = beUserName;
    data['comicsId'] = comicsId;
    data['commentId'] = commentId;
    data['content'] = content;
    data['createdAt'] = createdAt;
    data['fakeLikes'] = fakeLikes;
    data['isLike'] = isLike;
    data['logo'] = logo;
    data['nickName'] = nickName;
    data['parentId'] = parentId;
    data['replyNum'] = replyNum;
    data['type'] = type;
    data['userId'] = userId;
    data['vipType'] = vipType;
    return data;
  }
}
