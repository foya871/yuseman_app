import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_detail_model/comic_detail_model.dart';
import 'package:yuseman_app/http/api_service.dart';

class ComicDetailController extends GetxController {
  late int comicId;

  final comicDetail = Rxn<ComicDetailModel>();
  final loading = true.obs;
  @override
  void onInit() {
    super.onInit();
    if (Get.parameters.isNotEmpty && Get.parameters['comicId'] != null) {
      comicId = int.parse(Get.parameters['comicId'] ?? '0');
      getComicDetail();
    }
  }

  void getComicDetail() async {
    final result = await Api.getComicDetail(comicId);
    if (result != null) {
      comicDetail.value = result;
    }
    loading.value = false;
  }

  void onAboutLike() async {
    await httpInstance.post(url: "comics/like/submit", body: {
      'comicsId': comicId,
      'isLike': comicDetail.value?.isLike == false ? true : false,
    });

    getComicDetail();
  }
}
