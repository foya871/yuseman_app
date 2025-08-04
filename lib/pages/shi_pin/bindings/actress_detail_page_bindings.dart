import 'package:get/get.dart';
import 'package:yuseman_app/pages/shi_pin/controllers/actress_detail_page_controller.dart';

class ActressDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ActressDetailPageController());
  }
}
