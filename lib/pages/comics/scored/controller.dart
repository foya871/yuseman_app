import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_detail_model/comic_detail_model.dart';
// import 'package:yuseman_app/components/easy_toast.dart';

class ComicsScoredController extends GetxController {
  final comicDetail = Rxn<ComicDetailModel>();
  late int comicId;

  final starRating = Rxn<int>(5);

  final commentController = TextEditingController();

  final isLoading = RxBool(false);

  @override
  void onInit() {
    super.onInit();
    if (Get.parameters.isNotEmpty && Get.parameters['comicId'] != null) {
      comicId = int.parse(Get.parameters['comicId'] ?? '0');
      getComicDetail();
    }
  }

  @override
  void onClose() {
    super.onClose();
    commentController.dispose();
  }

  void getComicDetail() async {
    final result = await Api.getComicDetail(comicId);
    if (result != null) {
      comicDetail.value = result;
    }
  }

  void setStarRating(int value) {
    starRating.value = value;
  }

  void submitComment() async {
    if (isLoading.value) {
      return;
    }
    if (commentController.text.isEmpty) {
      SmartDialog.showToast('请输入评论内容', displayTime: const Duration(seconds: 4));
      return;
    }
    SmartDialog.showToast(
      '提交评论...',
      alignment: Alignment.center,
      clickMaskDismiss: false,
    );

    try {
      isLoading.value = true;
      await Api.submitComment(
          comicId, starRating.value ?? 0, commentController.text);
      SmartDialog.dismiss();
      SmartDialog.showToast('评论成功');
      isLoading.value = false;
      commentController.clear();
    } catch (e) {
      isLoading.value = false;
    }
  }
}
