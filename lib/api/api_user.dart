part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiUser on _Api {
  // 关注
  Future<bool> attentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: 'user/attention',
        body: {'toUserId': userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 取消关注
  Future<bool> cancelAttentionUser(int userId) async {
    try {
      await httpInstance.post(
        url: 'user/attention/cancel',
        body: {'toUserId': userId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // toogle关注
  Future<bool> toogleAttentionUser(int userId, {required bool? attention}) =>
      attention == true ? cancelAttentionUser(userId) : attentionUser(userId);

  // 金币列表
  Future<List<GoldCardModel>?> fetchGoldCardList() async {
    try {
      final resp = await httpInstance.get(
        url: 'user/gold/card/list',
        complete: GoldCardModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
