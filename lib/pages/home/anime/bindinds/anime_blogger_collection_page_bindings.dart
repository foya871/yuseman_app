import 'package:get/get.dart';

import '../controllers/anime_blogger_collection_page_controller.dart';

class AnimeBloggerCollectionPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AnimeBloggerCollectionPageController());
  }
}
