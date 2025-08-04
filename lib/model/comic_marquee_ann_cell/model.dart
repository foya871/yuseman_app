class ComicMarqueeAnnCellModel {
  int? annId;
  String? annJumpUrl;
  int? annPlatform;
  int? annType;
  String? appCenterUrl;
  String? buttonName;
  String? content;
  String? createdAt;
  String? creator;
  String? endTime;
  String? name;
  String? startTime;
  bool? status;
  String? updatedAt;

  ComicMarqueeAnnCellModel(
      {annId,
      annJumpUrl,
      annPlatform,
      annType,
      appCenterUrl,
      buttonName,
      content,
      createdAt,
      creator,
      endTime,
      name,
      startTime,
      status,
      updatedAt});

  ComicMarqueeAnnCellModel.fromJson(Map<String, dynamic> json) {
    annId = json['annId'];
    annJumpUrl = json['annJumpUrl'];
    annPlatform = json['annPlatform'];
    annType = json['annType'];
    appCenterUrl = json['appCenterUrl'];
    buttonName = json['buttonName'];
    content = json['content'];
    createdAt = json['createdAt'];
    creator = json['creator'];
    endTime = json['endTime'];
    name = json['name'];
    startTime = json['startTime'];
    status = json['status'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['annId'] = annId;
    data['annJumpUrl'] = annJumpUrl;
    data['annPlatform'] = annPlatform;
    data['annType'] = annType;
    data['appCenterUrl'] = appCenterUrl;
    data['buttonName'] = buttonName;
    data['content'] = content;
    data['createdAt'] = createdAt;
    data['creator'] = creator;
    data['endTime'] = endTime;
    data['name'] = name;
    data['startTime'] = startTime;
    data['status'] = status;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
