import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_comment_cell_model/model.dart';

class ComicDetailCommentController extends GetxController {
  late int comicId;

  final commentController = TextEditingController();

  final reply = Rxn<ComicCommendCellModel>();

  bool get isSendEnable => commentController.text.isNotEmpty;

  final content = ''.obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.parameters.isNotEmpty && Get.parameters['comicId'] != null) {
      comicId = int.parse(Get.parameters['comicId'] ?? '0');
    }

    commentController.addListener(setContent);
  }

  @override
  void onClose() {
    super.onClose();
    commentController.dispose();
  }

  void setReply(ComicCommendCellModel value) {
    reply.value = value;
    debugPrint('reply.commentId controller: ${reply.value?.commentId}');
  }

  void setContent() {
    content.value = commentController.text;
  }

  void sendComment() async {
    if (isLoading.value) {
      return;
    }

    if (content.value.isEmpty) {
      SmartDialog.showToast('请输入评论内容');
      return;
    }

    try {
      isLoading.value = true;
      // int comicsId, String content, int? parentId, int? topId
      final body = {
        'comicsId': comicId,
        'content': content.value,
      };

      if (reply.value != null) {
        body['parentId'] = reply.value!.commentId!;
        if (reply.value!.parentId != null) {
          body['topId'] = reply.value!.parentId!;
        }
      }

      await Api.sendComicComment(body);
      SmartDialog.showToast('评论成功');
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
    }
  }
}
