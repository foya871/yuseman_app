import 'package:yuseman_app/pages/search/search_controller.dart';

import 'package:get/get.dart';

class SearchPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchPageController>(() => SearchPageController());
  }
}
