import 'package:get/get.dart';

import '../controllers/video_blogger_collection_page_controller.dart';

class VideoBloggerCollectionPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoBloggerCollectionPageController());
  }
}
