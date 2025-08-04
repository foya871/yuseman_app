import 'package:yuseman_app/model/pay/recharge_request_model.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:yuseman_app/popups/select_pay_type_bottom_sheet.dart';
import 'package:yuseman_app/utils/ad_jump.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../api/api.dart';
import '../../model/user/gold_card_model.dart';
import '../../generate/app_image_path.dart';
import '../assets/styles.dart';
import '../components/base_page/base_loading_widget.dart';
import '../components/get_builder.dart';
import '../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../utils/consts.dart';
import '../utils/extension.dart';

class BuyGoldBottomSheet extends AbstractBottomSheet {
  final double? needGold;
  final String? title;
  BuyGoldBottomSheet({this.needGold, this.title});

  Widget _buildTitleRow() {
    String text = '';
    if (title != null) {
      text = title!;
    } else {
      text = '余额不足,完整版视频需要${needGold?.toStringAsShort() ?? ''}金币才能观看';
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox.shrink(),
        Text(
          text,
          style: TextStyle(
            fontSize: Styles.fontSize.m,
            fontWeight: FontWeight.bold,
          ),
        ),
        Image.asset(AppImagePath.icons_close, width: 16.2.w, height: 16.2.w)
            .onTap(() => Get.back()),
      ],
    );
  }

  @override
  Widget build() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.m,
        color: Styles.color.whithBg,
      ),
      child: Column(
        children: [
          SizedBox(height: 30.w),
          _buildTitleRow(),
          SizedBox(height: 22.w),
          Expanded(child: _GoldCardList()),
        ],
      ).baseMarginHorizontal,
    );
  }
}

class _GoldCardList extends StatelessWidget {
  Widget _buildFreeGoldNum(int freeGoldNum) {
    if (freeGoldNum == 0) {
      return const SizedBox.shrink();
    }
    return Container(
      width: 76.w,
      height: 18.w,
      decoration: const BoxDecoration(
        color: Colors.amber,
        image: DecorationImage(
          image: AssetImage(AppImagePath.shi_pin_gold_card_free_bg),
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        '赠送$freeGoldNum金币',
        style: TextStyle(
          color: Styles.color.whiteText,
          fontSize: Styles.fontSize.s,
        ),
      ),
    );
  }

  Widget _buildOneCard(GoldCardModel model, _Controller _) {
    return Container(
      width: 116.w,
      height: 120.w,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xfff5cfab)),
        borderRadius: Styles.borderRadius.m,
        color:
            _.selected?.goldId == model.goldId ? const Color(0xfffedba5) : null,
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _buildFreeGoldNum(model.freeGoldNum),
          ),
          SizedBox(height: 14.w),
          Text(
            model.name,
            style: TextStyle(
              fontSize: Styles.fontSize.l,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10.w),
          Text(
            '${Consts.cny}${model.priceText}',
            style: TextStyle(
              fontSize: Styles.fontSize.lm,
              fontWeight: FontWeight.bold,
              color: const Color(0xff59210c),
            ),
          )
        ],
      ),
    ).onTap(() => _.onTapCard(model));
  }

  Widget _buildCards(_Controller _) {
    final rows = _.cards
        .slices(3)
        .map(
          (s) => Row(
            children:
                s.map((e) => _buildOneCard(e, _)).toList().joinWidth(10.w),
          ),
        )
        .toList();
    return Column(children: rows.joinHeight(20.w));
  }

  Widget _buildButton(_Controller _) {
    return Container(
      width: double.infinity,
      height: 46.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.shi_pin_gold_card_buy_btn_bg),
        ),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${Consts.cny}${_.selected?.priceText ?? ''}',
            style: TextStyle(
              fontSize: Styles.fontSize.xxl,
              fontWeight: FontWeight.bold,
              color: const Color(0xffc06902),
            ),
          ),
          SizedBox(width: 20.w),
          Text(
            '立即购买',
            style: TextStyle(
              fontSize: Styles.fontSize.m,
              color: const Color(0xffc06901),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ).onTap(_.onTapBuy);
  }

  Widget _buildBody(_Controller _) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: 260.w,
          child: SingleChildScrollView(
            child: _buildCards(_),
          ),
        ),
        _buildButton(_).paddingBottom(40.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Styles.color.whithBg,
      body: LocalGetBuilder(
        init: _Controller(),
        builder: (_) {
          return _.obx(
            (state) => _buildBody(_),
            onLoading: const BaseLoadingWidget(),
            onError: (_) => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _Controller extends GetxController with StateMixin<void> {
  final cards = <GoldCardModel>[];
  GoldCardModel? selected;

  void onTapCard(GoldCardModel card) {
    selected = card;
    change(null, status: RxStatus.success());
  }

  void onTapBuy() {
    if (selected == null) return;
    if (selected!.types.isEmpty) {
      EasyToast.show('暂无可用支付方式');
      return;
    }
    final card = selected!;
    DefaultSelectPayTypeBottomSheet(
      amount: card.price,
      payTypes: card.types,
      onPay: (selectedPayType) async {
        final req = RechargeRequestModel.gold(
          money: card.priceText,
          payType: selectedPayType,
          goldId: card.goldId,
        );

        final future = submitAndJumpPayUrl(req);
        await FutureLoadingDialog(future).show();
      },
    ).show();
  }

  void _fetchGoldCardList() async {
    final resp = await Api.fetchGoldCardList();
    if (resp == null) {
      change(null, status: RxStatus.error());
      return;
    }
    cards.clear();
    cards.addAll(resp);
    if (cards.isNotEmpty) {
      selected = cards.first;
    }
    change(null, status: RxStatus.success());
  }

  @override
  void onInit() {
    _fetchGoldCardList();
    super.onInit();
  }
}
