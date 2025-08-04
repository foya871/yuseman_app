import 'package:get/get.dart';

import '../controllers/video_tag_detail_page_controller.dart';

class VideoTagDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoTagDetailPageController());
  }
}
