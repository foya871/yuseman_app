/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 20:18:50
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-22 10:43:35
 * @FilePath: /51yuseman_app/lib/app/api/api_search.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSearch on _Api {
  Future<List<SearHotModel>?> getHotTag() async {
    try {
      final resp = await httpInstance.get<SearHotModel>(
        url: 'video/hot/list',
        complete: SearHotModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
