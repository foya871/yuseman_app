import 'package:get/get.dart';

import '../controllers/station_detail_page_controller.dart';

class StationDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StationDetailPageController());
  }
}
