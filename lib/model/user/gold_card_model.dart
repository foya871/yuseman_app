import 'package:json2dart_safe/json2dart.dart';

import 'package:yuseman_app/utils/extension.dart';
import '../pay/recharge_pay_type_model.dart';

class GoldCardModel {
  final String desc;
  final int freeGoldNum;
  final int goldId;
  final int goldNum;
  final String name;
  final double price;
  final List<RechargePayTypeModel> types;

  String get priceText => price.toStringAsShort();

  GoldCardModel.fromJson(Map<String, dynamic> json)
      : desc = json.asString('desc'),
        freeGoldNum = json.asInt('freeGoldNum'),
        goldId = json.asInt('goldId'),
        goldNum = json.asInt('goldNum'),
        name = json.asString('name'),
        price = json.asDouble('price'),
        types = json.asList<RechargePayTypeModel>(
                'types', RechargePayTypeModel.toBean) ??
            [];
}
