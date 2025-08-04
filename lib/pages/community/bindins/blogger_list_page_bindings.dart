import 'package:get/get.dart';
import 'package:yuseman_app/pages/community/controllers/blogger_list_page_controller.dart';

class BloggerListPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BloggerListPageController());
  }
}
