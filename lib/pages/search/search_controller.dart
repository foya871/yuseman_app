import 'package:yuseman_app/services/storage_service.dart';
import 'package:get/get.dart';

class SearchPageController extends GetxController {
  final service = Get.find<StorageService>();
  var history = [].obs;
  var keyWord = ''.obs;

  void addHistory(String v) {
    keyWord.value = v;
    if (!history.contains(v)) {
      history.insert(0, v);
      service.setHistory(v);
    }
  }

  @override
  void onInit() {
    history.value = service.history;
    super.onInit();
  }

  void clearHistory() {
    history.value = [];
    service.deleteHistory();
  }

  void clearHistoryOne(String v) {
    history.remove(v);
    history.value = [...history];
  }
}
