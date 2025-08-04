import 'package:get/get.dart';
import 'package:yuseman_app/pages/shi_pin/controllers/rank_page_controller.dart';

class RankPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RankPageController());
  }
}
