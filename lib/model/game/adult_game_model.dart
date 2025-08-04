/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 09:52:41
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-25 10:00:52
 * @FilePath: /yuseman_app/lib/app/model/game/game_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
class AdultGameModel {
  String? backImg;
  int? buyNum;
  String? coverPicture;
  String? createdAt;
  String? downUrl;
  int? gameId;
  String? gameIntroduction;
  double? gameLastVersion;
  String? gameName;
  int? hostType;
  bool? isLock;
  String? pcDownUrl;
  int? priceGold;
  List<String>? publicityList;
  List<String>? tag;
  int? vipType;

  AdultGameModel(
      {backImg,
      buyNum,
      coverPicture,
      createdAt,
      downUrl,
      gameId,
      gameIntroduction,
      gameLastVersion,
      gameName,
      hostType,
      isLock,
      pcDownUrl,
      priceGold,
      publicityList,
      tag,
      vipType});

  AdultGameModel.fromJson(Map<String, dynamic> json) {
    backImg = json['backImg'];
    buyNum = json['buyNum'];
    coverPicture = json['coverPicture'];
    createdAt = json['createdAt'];
    downUrl = json['downUrl'];
    gameId = json['gameId'];
    gameIntroduction = json['gameIntroduction'];
    gameLastVersion = json['gameLastVersion'];
    gameName = json['gameName'];
    hostType = json['hostType'];
    isLock = json['isLock'];
    pcDownUrl = json['pcDownUrl'];
    priceGold = json['priceGold'];

    if (json['publicityList'] != null) {
      publicityList = <String>[];
      json['publicityList'].forEach((v) {
        publicityList!.add(v);
      });
    }
    if (json['tag'] != null) {
      tag = <String>[];
      json['tag'].forEach((v) {
        tag!.add(v);
      });
    }

    vipType = json['vipType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['backImg'] = backImg;
    data['buyNum'] = buyNum;
    data['coverPicture'] = coverPicture;
    data['createdAt'] = createdAt;
    data['downUrl'] = downUrl;
    data['gameId'] = gameId;
    data['gameIntroduction'] = gameIntroduction;
    data['gameLastVersion'] = gameLastVersion;
    data['gameName'] = gameName;
    data['hostType'] = hostType;
    data['isLock'] = isLock;
    data['pcDownUrl'] = pcDownUrl;
    data['priceGold'] = priceGold;
    data['publicityList'] = publicityList;
    data['tag'] = tag;
    data['vipType'] = vipType;
    return data;
  }
}
