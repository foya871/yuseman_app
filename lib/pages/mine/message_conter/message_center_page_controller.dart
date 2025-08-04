import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/mine/message_conter_model.dart';
import 'package:yuseman_app/model/mine/message_num_model.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';

import 'package:yuseman_app/components/easy_toast.dart';

const _pageSize = 20;

class MessageCenterPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  String title = '消息中心';

  RxInt informationType = 1.obs;
  final items = <MessageConterModel>[].obs;
  final messageNumModel = MessageNumModel().obs;

  @override
  Future<IndicatorResult> onRefresh() async {
    await getMsgNoticeNum();
    resetPage();
    final result = await Api.getMessagess(
      informationType: 4,
      page: page,
    );
    incPage();
    _setList(result.items);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final result = await Api.getMessagess(
      informationType: 4,
      page: page,
    );

    _addList(result.items);
    if (result.items!.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<MessageConterModel>? list) {
    items.clear();
    _addList(list);
  }

  void _addList(List<MessageConterModel>? list) {
    if (null != list && list.isNotEmpty) {
      items.addAll(list);
    }
  }

  Future<void> cleanNoticeNum() async {
    final result = await Api.cleanNoticeNum();
    if (result) {
      EasyToast.show('设置成功');
      onRefresh();
    }
  }

  Future<void> getMsgNoticeNum() async {
    final result = await Api.getMsgNoticeNum();
    if (result != null) {
      messageNumModel.value = result;
    }
  }
}
