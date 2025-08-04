import 'package:get/get.dart';
import 'package:yuseman_app/pages/home/sound_anime/sound_anime_page_controller.dart';

import '../../comics/home/controller.dart';
import '../../home/anime/controllers/anime_home_page_controller.dart';
import '../../home/novel/controller/novel_page_controller.dart';
import '../../home/novel/controller/novel_tab_list_page_controller.dart';
import '../../mine/mine_page_controller.dart';
import '../controllers/main_controller.dart';
import '../controllers/shi_pin_tab_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<ShiPinTabController>(() => ShiPinTabController());
    Get.lazyPut<AnimeHomePageController>(() => AnimeHomePageController());
    Get.lazyPut<SoundAnimePageController>(() => SoundAnimePageController());
    Get.lazyPut<NovelPageController>(() => NovelPageController());
    Get.lazyPut<NovelTabListPageController>(() => NovelTabListPageController());
    Get.lazyPut<MinePageController>(() => MinePageController());
    Get.lazyPut<ComicsHomeController>(() => ComicsHomeController());
  }
}
