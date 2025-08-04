import 'package:get/get.dart';
import 'package:yuseman_app/model/mine/official_community_model.dart';

import '../../../api/api.dart';

class OfficialGroupPageController extends GetxController {
  RxList<OfficialCommunityModel> items = <OfficialCommunityModel>[].obs;
  RxList<OfficialCommunityModel> businessItems = <OfficialCommunityModel>[].obs;
  @override
  void onInit() {
    getOfficialCommunity();
    super.onInit();
  }

  ///随机获取官方一个Telegram群信息(加入官方群)
  Future<void> joinGroup(int groupType) async {
    final OfficialCommunityModel? resp = await Api.joinGroup(groupType);
    if (resp != null) {
    } else {}
  }

  Future<void> getOfficialCommunity() async {
    items.clear();
    businessItems.clear();
    final response = await Api.getOfficialCommunity();
    if (response.isNotEmpty) {
      items.assignAll(response.where((e) => e.type == 1).toList());
      businessItems.assignAll(response.where((e) => e.type == 2).toList());
    }
  }
}
