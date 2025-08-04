import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/engagement/engagement_model.dart';
import 'package:yuseman_app/components/easy_toast.dart';

class EngagementDetailPageController extends GetxController {
  var meetUserId = 0.obs;
  var engagement = EngagementModel.fromJson({}).obs;
  final PageController pageController = PageController();
  var currentIndex = 0.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      meetUserId.value = int.parse(Get.parameters['meetUserId'] ?? '0');
      getEngagementInfo(meetUserId.value);
    }
    super.onInit();
    pageController.addListener(() {
      currentIndex.value = pageController.page?.round() ?? 0;
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  Future getEngagementInfo(int meetUserId) async {
    final result = await Api.getEngagementInfo(meetUserId: meetUserId);

    if (result != null) {
      engagement.value = result;
    }
  }

  Future engagementAttention(int meetUserId, bool isAttention) async {
    final result = await Api.engagementAttention(
      meetUserId: meetUserId,
      isAttention: isAttention,
    );
    if (result) {
      engagement.value.isAttention = !isAttention;
      if (isAttention) {
        engagement.value.bu = engagement.value.bu ?? 0 - 1;
      } else {
        engagement.value.bu = engagement.value.bu ?? 0 + 1;
      }

      int bu = engagement.value.bu ?? 0;
      engagement.update((e) {
        if (isAttention) {
          e?.bu = bu - 1;
        } else {
          e?.bu = bu + 1;
        }
        e?.isAttention = !isAttention;
      });
      engagement.refresh();
    }
  }

  Future unlock(int meetUserId) async {
    final result = await Api.unlock(
      meetUserId: meetUserId,
    );
    if (result) {
      bool isUnlock = engagement.value.isUnlock ?? false;
      engagement.update((e) {
        e?.isUnlock = !isUnlock;
      });
      engagement.refresh();
      EasyToast.show('解锁成功');
    }
  }

  Future copyTextToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    EasyToast.show('复制成功');
  }
}
