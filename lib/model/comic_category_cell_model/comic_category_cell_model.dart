class ComicCategoryCellModel {
  int? categoryId;
  String? categoryName;
  int? classMark;
  String? createdAt;
  String? id;
  int? sortNum;
  int? status;
  int? type;
  String? updatedAt;

  ComicCategoryCellModel(
      {categoryId,
      categoryName,
      classMark,
      createdAt,
      id,
      sortNum,
      status,
      type,
      updatedAt});

  ComicCategoryCellModel.fromJson(Map<String, dynamic> json) {
    categoryId = json['categoryId'];
    categoryName = json['categoryName'];
    classMark = json['classMark'];
    createdAt = json['createdAt'];
    id = json['id'];
    sortNum = json['sortNum'];
    status = json['status'];
    type = json['type'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['categoryId'] = categoryId;
    data['categoryName'] = categoryName;
    data['classMark'] = classMark;
    data['createdAt'] = createdAt;
    data['id'] = id;
    data['sortNum'] = sortNum;
    data['status'] = status;
    data['type'] = type;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
