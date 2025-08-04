/*
 * @Author: wangdazhuang
 * @Date: 2024-08-27 21:28:32
 * @LastEditTime: 2024-08-27 21:29:14
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/src/services/user_info_adapter.dart
 */
import 'package:yuseman_app/model/user/user_info_model.dart';
import 'package:hive/hive.dart';

class UserInfoTypeAdapter extends TypeAdapter<UserInfo> {
  @override
  int get typeId => 12;

  @override
  void write(BinaryWriter writer, UserInfo obj) {
    writer.write(obj.toJson());
  }

  @override
  UserInfo read(BinaryReader reader) {
    final v = reader.read();
    if (v is Map) {
      return UserInfo.fromJson(Map<String, dynamic>.from(v));
    }
    return UserInfo.fromJson({});
  }
}
