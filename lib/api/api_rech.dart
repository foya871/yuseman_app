/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-07 19:57:24
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-10 17:03:50
 * @FilePath: /yuseman_app/lib/app/api/api_rech.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiRech on _Api {
  // 获取支付链接
  Future<PayLinkModel?> submitRecharge(RechargeRequestModel req) async {
    try {
      final resp = await httpInstance.post(
        url: 'rech/sumbit',
        body: req.toJson(),
        complete: PayLinkModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
