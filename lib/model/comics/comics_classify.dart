/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-26 10:14:35
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-01-13 16:41:22
 * @FilePath: /yuseman_app/lib/app/model/comics/comics_classify.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
class ComicsClassifyModel {
  int? tagId;
  String? createdAt;
  String? id;
  int? status;
  String? title;
  String? updatedAt;

  ComicsClassifyModel({classId, createdAt, id, status, title, updatedAt});

  ComicsClassifyModel.fromJson(Map<String, dynamic> json) {
    tagId = json['tagId'];
    createdAt = json['createdAt'];
    id = json['id'];
    status = json['status'];
    title = json['title'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tagId'] = tagId;
    data['createdAt'] = createdAt;
    data['id'] = id;
    data['status'] = status;
    data['title'] = title;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
