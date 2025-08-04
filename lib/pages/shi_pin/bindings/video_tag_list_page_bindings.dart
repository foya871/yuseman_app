import 'package:get/get.dart';
import 'package:yuseman_app/pages/shi_pin/controllers/video_tag_list_page_controller.dart';

class VideoTagListPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoTagListPageController());
  }
}
