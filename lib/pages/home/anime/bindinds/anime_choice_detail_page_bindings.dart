import 'package:get/get.dart';

import '../controllers/anime_choice_detail_page_controller.dart';

class AnimeChoiceDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AnimeChoiceDetailPageController());
  }
}
