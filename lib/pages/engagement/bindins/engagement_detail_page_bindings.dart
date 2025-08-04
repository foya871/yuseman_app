import 'package:get/get.dart';
import 'package:yuseman_app/pages/engagement/controllers/engagement_detail_page_controller.dart';

class EngagementDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EngagementDetailPageController());
    // Get.put(EngagementDetailPageController());
  }
}
