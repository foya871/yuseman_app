import 'package:get/get.dart';

import 'sound_anime_page_controller.dart';

class SoundAnimePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SoundAnimePageController());
  }
}
