import 'package:json2dart_safe/json2dart.dart';

import 'package:yuseman_app/utils/enum.dart';

class RechargePayTypeModel {
  final String name;
  final PaymentType payMent;
  final String type;

  bool get isBalance => PaymentTypeEnum.isBalance(payMent);
  bool get isAlipay => PaymentTypeEnum.isAlipay(payMent);
  bool get isWechat => PaymentTypeEnum.isWechat(payMent);
  bool get isUnionPay => PaymentTypeEnum.isUnionPay(payMent);

  bool get isEmpty => payMent == PaymentTypeEnum.none;
  RechargePayTypeModel.empty() : this.fromJson({});

  RechargePayTypeModel.balance()
      : name = '余额',
        payMent = PaymentTypeEnum.balance,
        type = 'fixedBalance';

  RechargePayTypeModel.fromJson(Map<String, dynamic> json)
      : name = json.asString('name'),
        payMent = json.asString('payMent', PaymentTypeEnum.none),
        type = json.asString('type');

  Map<String, dynamic> toJson() => {
        'name': name,
        'payMent': payMent,
        'type': type,
      };

  static dynamic toBean(dynamic json) => RechargePayTypeModel.fromJson(json);
}
