import 'package:get/get.dart';

import '../../../api/api.dart';
import '../../../model/classify/classify_models.dart';
import '../../shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';

class ShiPinTabController extends GetxController
    with GetSingleTickerProviderStateMixin, StateMixin {
  List<ClassifyModel> classifyList = [];

  void fetchClassify() async {
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchShiPinClasifyList();
    if (resp == null) {
      change(null, status: RxStatus.error());
    } else if (resp.isEmpty) {
      change(null, status: RxStatus.empty());
    } else {
      classifyList = resp;
      for (final classify in classifyList) {
        ShiPinTabFactory.bind(classify);
      }
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    fetchClassify();
    super.onInit();
  }
}
