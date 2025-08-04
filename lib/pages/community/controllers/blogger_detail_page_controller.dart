import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/user/user_info_model.dart';

class BloggerDetailPageController extends GetxController
    with BaseRefreshPageCounter {
  bool _requesting = false;
  var userId = 0.obs;
  var userInfo = UserInfo.fromJson({}).obs;

  final _pageSize = 20;
  var communityList = <CommunityModel>[].obs;
  var shouldShowDialog = false.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      userId.value = int.tryParse(Get.parameters['userId'] ?? '') ?? 0;
      getUserInfo(userId.value);
      onRefresh();
    }
    super.onInit();
  }

  Future getUserInfo(int userId) async {
    final result = await Api.getUserInfo(
      userId: userId,
    );

    if (result != null) {
      userInfo.value = result;
    }
  }

  Future attention() async {
    if (_requesting) {
      return;
    }
    _requesting = true;

    final result = await Api.toogleAttentionUser(userInfo.value.userId!,
        attention: userInfo.value.attentionHe!);
    _requesting = false;
    if (result) {
      bool attentionHe = userInfo.value.attentionHe!;
      userInfo.update((user) {
        user?.attentionHe = !attentionHe;
      });
      userInfo.refresh();
    }
  }

  Future<IndicatorResult> onRefresh() async {
    if (communityList.isEmpty) {
      shouldShowDialog.value = true;
    }
    resetPage();
    final result = await Api.getPersonDynamicList(
      userId: userId.value,
      page: page,
      pageSize: _pageSize,
    );

    if (result == null) {
      shouldShowDialog.value = false;
      return IndicatorResult.fail;
    }
    incPage();
    _setList(result);
    shouldShowDialog.value = false;
    return IndicatorResult.success;
  }

  Future<IndicatorResult> onLoad() async {
    final result = await Api.getPersonDynamicList(
      userId: userId.value,
      page: page,
      pageSize: _pageSize,
    );

    if (result == null) {
      return IndicatorResult.fail;
    }
    _addList(result);
    if (result.length < _pageSize) {
      return IndicatorResult.noMore;
    }
    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<CommunityModel>? list) {
    communityList.clear();
    _addList(list);
  }

  void _addList(List<CommunityModel>? list) {
    if (null != list && list.isNotEmpty) {
      communityList.addAll(list);
    }
  }
}
