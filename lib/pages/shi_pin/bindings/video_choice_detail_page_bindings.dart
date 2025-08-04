import 'package:get/get.dart';
import 'package:yuseman_app/pages/shi_pin/controllers/video_choice_detail_page_controller.dart';

class VideoChoiceDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoChoiceDetailPageController());
  }
}
