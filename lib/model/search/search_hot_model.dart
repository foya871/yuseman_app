/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-12 10:20:23
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-22 09:19:53
 * @FilePath: /yuseman_app/lib/app/model/search/search_hot_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
class SearHotModel {
  String? hotTitle;
  int? hotValue;

  SearHotModel({hotTitle, hotValue});

  SearHotModel.fromJson(Map<String, dynamic> json) {
    hotTitle = json['hotTitle'];
    hotValue = json['hotValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['hotTitle'] = hotTitle;
    data['hotValue'] = hotValue;
    return data;
  }
}
