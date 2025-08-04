import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/utils/logger.dart';

import '../../../../api/api.dart';
import '../../../../model/comment/comment_model.dart';

class NovelCommentPageController extends GetxController {
  TextEditingController commentEditingController = TextEditingController();
  final refreshNovelController = EasyRefreshController();
  final PagingController<int, CommentModel> pagingController =
      PagingController(firstPageKey: 1);

  var isHaveValue = false.obs;
  int fictionId = 1;
  int lastPageIndex = 0;
  var commentHint = "".obs;
  int currentParentId = 0;
  int currentTopId = 0;

  @override
  void onInit() {
    super.onInit();
    commentHint.value = "请输入...";
    commentEditingController.addListener(() {
      if (commentEditingController.text.isNotEmpty) {
        isHaveValue.value = true;
      } else {
        isHaveValue.value = false;
      }
    });
  }

  initData(int fictionId) {
    this.fictionId = fictionId;
    lastPageIndex = 0;
    pagingController.refresh();
    pagingController.addPageRequestListener((pageKey) {
      if (lastPageIndex == pageKey) {
        lastPageIndex++;
      } else {
        lastPageIndex = pageKey;
      }
      getNovelCommentData(lastPageIndex);
    });
  }

  ///获取评论列表
  getNovelCommentData(int pageIndex) async {
    try {
      final response =
          await Api.getNovelCommentList(fictionId: fictionId, page: pageIndex);
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
      } else {
        pagingController.appendLastPage([]);
      }
    } catch (e) {
      logger.e(e);
    }
  }

  Future<List<CommentModel>> getNovelCommentParent(int parentId) async {
    try {
      final response = await Api.getNovelCommentList(
        fictionId: fictionId,
        page: 1,
        parentId: parentId,
        pageSize: 100,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///提交评论
  startComment() async {
    if (commentEditingController.text.isEmpty) {
      showToast("评论内容不能为空");
      return;
    }
    try {
      SmartDialog.showLoading(msg: "评论中...");
      final response = await Api.postNovelComment(
        fictionId: fictionId,
        content: commentEditingController.text,
        parentId: currentParentId,
        topId: currentTopId,
      );
      if (response != null) {
        showToast("评论成功");
        commentEditingController.text = "";
      }
    } catch (e) {
      logger.e(e);
    } finally {
      SmartDialog.dismiss();
    }
  }

  // 更新提示文本为"回复xxx"
  updateCommentInfo(String nickName, int parentId, topId) {
    commentHint.value = "回复：$nickName";
    currentParentId = parentId;
    currentTopId = topId;
  }

  // 恢复默认的提示文本
  resetCommentInfo() {
    commentHint.value = "请输入...";
    currentParentId = 0;
    currentTopId = 0;
  }
}
