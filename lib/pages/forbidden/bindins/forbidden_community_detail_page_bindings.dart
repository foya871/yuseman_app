import 'package:get/get.dart';
import 'package:yuseman_app/pages/forbidden/controllers/forbidden_community_detail_page_controller.dart';

class ForbiddenCommunityDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForbiddenCommunityDetailPageController());
  }
}
