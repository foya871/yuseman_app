import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/mine/redeem_model.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';

import 'package:yuseman_app/http/api_code.dart';

class RedeemCodePageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  TextEditingController textEditingController = TextEditingController();

  FocusNode focusNode = FocusNode();

  final items = <RedeemModel>[].obs;

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.getUserRedeemList(
      page: page,
    );
    incPage();
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final resp = await Api.getUserRedeemList(
      page: page,
    );

    _addList(resp);
    if (resp.length < 20) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<RedeemModel>? list) {
    items.clear();
    _addList(list);
  }

  void _addList(List<RedeemModel>? list) {
    if (null != list && list.isNotEmpty) {
      items.addAll(list);
    }
  }

  void getVipByRedeemCode() async {
    try {
      SmartDialog.showLoading(msg: "兑换中");
      final resp = await Api.getVipByRedeemCode(textEditingController.text);
      ApiCode.handle(resp, successToast: '兑换成功');
    } catch (e) {
      SmartDialog.dismiss();
    } finally {
      SmartDialog.dismiss();
    }
  }
}
