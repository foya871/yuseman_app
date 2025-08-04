import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';

import '../../model/pay/recharge_pay_type_model.dart';
import '../../services/user_service.dart';
import '../../generate/app_image_path.dart';
import '../assets/styles.dart';
import '../components/easy_button.dart';
import '../components/easy_toast.dart';
import '../components/inkwell_button.dart';
import '../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../utils/ad_jump.dart';
import '../utils/consts.dart';
import '../utils/enum.dart';
import '../utils/extension.dart';

class DefaultSelectPayTypeBottomSheet extends SelectPayTypeBottomSheet {
  DefaultSelectPayTypeBottomSheet({
    required super.amount,
    required super.payTypes,
    super.onPay,
    super.autoBackOnPay,
    super.addBalanceIfNotExists = true,
    super.showToastIfBalanceNotEnough = true,
  }) : super(onKf: () => kOnLineService());
}

class SelectPayTypeBottomSheet extends AbstractBottomSheet {
  final List<RechargePayTypeModel> rawPayTypes;
  List<RechargePayTypeModel>? _payTypes;
  final double amount;
  final ValueCallback<RechargePayTypeModel>? onPay;
  final VoidCallback? onKf;
  final bool? autoBackOnPay;
  final bool addBalanceIfNotExists;
  final bool showToastIfBalanceNotEnough;

  List<RechargePayTypeModel> get payTypes {
    if (_payTypes == null) {
      _payTypes = [...rawPayTypes];
      if (addBalanceIfNotExists) {
        final i =
            rawPayTypes.indexWhere((e) => e.payMent == PaymentTypeEnum.balance);
        if (i < 0) {
          _payTypes!.add(RechargePayTypeModel.balance());
        }
      }
    }
    return _payTypes!;
  }

  SelectPayTypeBottomSheet({
    required this.amount,
    required List<RechargePayTypeModel> payTypes,
    required this.addBalanceIfNotExists,
    required this.showToastIfBalanceNotEnough,
    this.onPay,
    this.onKf,
    this.autoBackOnPay,
  }) : rawPayTypes = payTypes;

  @override
  Widget build() {
    return GetBuilder<_CheckController>(
      init: _CheckController(defaultSelected: payTypes.firstOrNull),
      builder: (_) => _buildBody(_),
    );
  }

  Widget _buildBody(_CheckController _) {
    return Container(
      width: double.infinity,
      color: COLOR.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildClose(),
          SizedBox(height: 10.w),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.w),
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.w),
                topRight: Radius.circular(15.w),
              ),
            ),
            child: Column(
              children: [
                Text(
                  "选择支付方式",
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 10.w),
                _buildPayAmount(),
                SizedBox(height: 15.w),
                _buildPayTypes(_),
                SizedBox(height: 18.w),
                _buildPayButton(_),
                SizedBox(height: 10.w),
                _buildTips(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClose() {
    return Row(
      children: [
        const Expanded(child: SizedBox.shrink()),
        ImageView(
          AppImagePath.home_wish_dialog_close,
          width: 25.w,
          height: 25.w,
        ).onTap(() {
          Get.back();
        }),
        SizedBox(width: 15.w),
      ],
    );
  }

  Widget _buildPayAmount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "支付金额 ",
          style: TextStyle(
            color: COLOR.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.start,
        ),
        Text(
          "${Consts.cny}${amount.toStringAsShort()}",
          style: TextStyle(
            color: COLOR.color_ff813e,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.start,
        ),
      ],
    );
  }

  Widget _buildPayTypes(_CheckController _) {
    if (payTypes.isEmpty) {
      return Text(
        '暂无可用支付方式',
        style: TextStyle(color: Styles.color.toastText),
      );
    }
    final rows = payTypes.map((model) {
      String icon;
      if (model.isAlipay) {
        icon = AppImagePath.pay_ali;
      } else if (model.isWechat) {
        icon = AppImagePath.pay_we_chat;
      } else if (model.isUnionPay) {
        icon = AppImagePath.pay_balance;
      } else {
        icon = AppImagePath.pay_balance;
      }

      final row = Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(icon, width: 27.w, height: 27.w).paddingRight(15.w),
              model.isBalance
                  ? Obx(() {
                      final _ = Get.find<UserService>();
                      final name = '${model.name} (${_.assets.bala ?? .0}元)';
                      return Text(
                        name,
                        style: TextStyle(
                          color: Styles.color.primaryText,
                          fontSize: Styles.fontSize.m,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    })
                  : Text(
                      model.name,
                      style: TextStyle(
                        color: Styles.color.primaryText,
                        fontSize: Styles.fontSize.m,
                        fontWeight: FontWeight.bold,
                      ),
                    )
            ],
          ),
          Obx(
            () => _.isSelected(model)
                ? Image.asset(
                    AppImagePath.icons_check_y,
                    width: 20.w,
                    height: 20.w,
                  )
                : const SizedBox.shrink(),
          )
        ],
      );

      return InkwellButton(
          height: 37.w,
          child: row,
          onTap: () {
            if (model.isBalance) {
              final bala = Get.find<UserService>().assets.bala ?? 0;
              if (bala < amount) {
                if (showToastIfBalanceNotEnough) {
                  EasyToast.show('余额不足,请选择其他支付方式');
                }
                return;
              }
            }
            _.onTapSelect(model);
          });
    }).toList();
    return Column(children: rows.joinHeight(15.w));
  }

  Widget _buildPayButton(_CheckController _) {
    return EasyButton(
      '支付',
      width: double.infinity,
      height: 37.w,
      textStyle: TextStyle(
        color: COLOR.black,
        fontSize: 15.w,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: COLOR.color_ffe585,
      borderRadius: BorderRadius.circular(20.w),
      onTap: () async {
        if (_.selected.value.isEmpty) {
          EasyToast.show('没有可用支付方式');
          return;
        }
        onPay?.call(_.selected.value);
        if (autoBackOnPay == true) {
          Get.back();
        }
      },
    );
  }

  Widget _buildTips() {
    return Text(
      "温馨提示：每日充值额度库存有限，若充值失败可尝试其他额度或稍后再试，亦可联系在线客服处理",
      textAlign: TextAlign.start,
      style: TextStyle(
        color: COLOR.color_7b808e,
        fontSize: 12.w,
      ),
    );
  }
}

class _CheckController extends GetxController {
  final RechargePayTypeModel? _default;
  final selected = RechargePayTypeModel.empty().obs;

  _CheckController({required RechargePayTypeModel? defaultSelected})
      : _default = defaultSelected;

  bool isSelected(RechargePayTypeModel model) =>
      model.payMent == selected.value.payMent;

  void onTapSelect(RechargePayTypeModel model) => selected.value = model;

  @override
  void onInit() {
    if (_default != null) {
      selected.value = _default;
    }
    super.onInit();
  }
}
