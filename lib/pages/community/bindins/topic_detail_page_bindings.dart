import 'package:get/get.dart';
import 'package:yuseman_app/pages/community/controllers/topic_detail_page_controller.dart';

class TopicDetailPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.create<TopicDetailPageController>(() => TopicDetailPageController());
  }
}
