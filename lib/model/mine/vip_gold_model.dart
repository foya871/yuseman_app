import 'package:json2dart_safe/json2dart.dart';

import 'gold_model.dart';
import 'vip_card_model.dart';

class VipGoldModel {
  List<VipCardModel>? vipCardList;
  List<GoldModel>? goldVipList;

  VipGoldModel({
    this.vipCardList,
    this.goldVipList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('vipCardList', vipCardList?.map((v) => v.toJson()).toList())
      ..put('goldVipList', goldVipList?.map((v) => v.toJson()).toList());
  }

  VipGoldModel.fromJson(Map<String, dynamic> json) {
    vipCardList = json.asList<VipCardModel>('vipCardList', VipCardModel.toBean);
    goldVipList = json.asList<GoldModel>('goldVipList', GoldModel.toBean);
  }

  static dynamic toBean(Map<String, dynamic> json) =>
      VipGoldModel.fromJson(json);
}
