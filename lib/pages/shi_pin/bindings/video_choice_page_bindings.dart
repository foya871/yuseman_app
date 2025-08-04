import 'package:get/get.dart';
import 'package:yuseman_app/pages/shi_pin/controllers/video_choice_page_controller.dart';

class VideoChoicePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoChoicePageController());
  }
}
