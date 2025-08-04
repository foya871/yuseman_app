import 'package:get/get.dart';
import 'package:yuseman_app/pages/community/controllers/blogger_detail_page_controller.dart';

class BloggerDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BloggerDetailPageController());
  }
}
