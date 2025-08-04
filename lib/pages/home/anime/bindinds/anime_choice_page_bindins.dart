import 'package:get/get.dart';

import '../controllers/anime_choice_page_controller.dart';

class AnimeChoicePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AnimeChoicePageController());
  }
}
