import 'package:get/get.dart';

import '../controllers/blogger_collection_detail_2_page_controller.dart';

class BloggerCollectionDetail2PageBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(BloggerCollectionDetail2PageController());
  }
}
