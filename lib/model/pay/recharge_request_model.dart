import 'package:get/get.dart';

import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/services/storage_service.dart';
import 'recharge_pay_type_model.dart';

const _source = 0;

class RechargeRequestModel {
  final String money; //充值金额
  final int nums; //数量
  final PurType purType; //购买类型 (1-常规充值; 2-购买VIP; 3-购买金币; 4-购买门票; 5-购买0元购商品)
  final RechType rechType; //支付类型 (0-余额; 1-支付宝; 2-微信; 3-云闪付)
  final int source; //来源：0-平台
  final int targetId;

  // 是否是余额支付
  bool get isBalanceRechType => rechType == RechTypeEnum.balance;

  Map<String, dynamic> toJson([bool addDeviceId = true]) {
    final json = {
      'money': money,
      'nums': nums,
      'purType': purType,
      'rechType': rechType,
      'source': source,
      'targetId': targetId,
    };
    if (addDeviceId) {
      json['deviceId'] = Get.find<StorageService>().deviceId ?? '';
    }
    return json;
  }

  RechargeRequestModel.gold({
    required this.money,
    required RechargePayTypeModel payType,
    required int goldId,
  })  : nums = 1,
        purType = PurTypeEnum.gold,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = goldId;

  RechargeRequestModel.vip({
    required this.money,
    required RechargePayTypeModel payType,
    required int cardId,
  })  : nums = 1,
        purType = PurTypeEnum.vip,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = cardId;

  RechargeRequestModel.ticket({
    required this.money,
    required RechargePayTypeModel payType,
    required int ticketId,
  })  : nums = 1,
        purType = PurTypeEnum.ticket,
        rechType = PaymentTypeEnum.toRechType(payType.payMent),
        source = _source,
        targetId = ticketId;
}
