import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comment/comment_send_model.dart';
import 'package:yuseman_app/model/community/community_info_model.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForbiddenCommunityDetailPageController extends GetxController {
  var dynamicId = 0.obs;
  var community = CommunityModel.fromJson({}).obs;
  var communityInfoList = <CommunityInfoModel>[].obs;
  var pictures = <String>[].obs;
  var image01 = ''.obs;
  var image02 = ''.obs;
  var hasVideo = false.obs;
  var reasonText = ''.obs;
  var topics = <String>[].obs;
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;
  final us = Get.find<UserService>().user;
  var shouldShowDialog = 0.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      dynamicId.value = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;
      getDynamicInfo(dynamicId.value);
    }
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onClose() {
    focusNode.dispose();
    super.onClose();
  }

  Future getDynamicInfo(int dynamicId) async {
    final result = await Api.getDynamicInfo(
      dynamicId: dynamicId,
    );

    if (result != null) {
      community.value = result;

      if (community.value.canWatch != true) {
        if (community.value.reasonType == 1) {
          reasonText.value = '升级会员';
          shouldShowDialog.value = 1;
        } else if (community.value.reasonType == 2) {
          reasonText.value = '${community.value.price}金币看详情';
          shouldShowDialog.value = 2;
        }
      }

      topics.value = community.value.topics ?? [];

      if (topics.length > 2) {
        topics.value = topics.sublist(0, 2);
      }
      for (int i = 0; i < topics.length; i++) {
        String topic =
            topics[i].length > 4 ? topics[i].substring(0, 4) : topics[i];
        topics[i] = topic;
      }

      if (community.value.images != null) {
        if (community.value.images!.isNotEmpty) {
          for (int i = 0; i < community.value.images!.length; i++) {
            communityInfoList.add(CommunityInfoModel.addImage(
                1, community.value.images![i] ?? ''));

            if (i == 0) {
              image02.value = community.value.images![i];
            }
          }
          pictures.value = community.value.images!;
        }
      }

      if (community.value.video != null) {
        communityInfoList
            .add(CommunityInfoModel.addVideo(2, community.value.video!));
        image02.value = community.value.video!.coverImg ?? '';
        hasVideo.value = true;
      }
    }
  }

  Future handleComment() async {
    params.value.content = commTextController.text;
    if (params.value.content!.isEmpty && params.value.img == null) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: '/gossip/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      EasyToast.show('评论成功');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  Future communityAttention(int toUserId, bool isAttention) async {
    final result = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (result) {
      bool isAttention = community.value.isAttention!;
      community.update((data) {
        data?.isAttention = !isAttention;
      });
      community.refresh();
    }
  }

  Future communityPraise(int dynamicId, bool like) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: like,
    );
    if (result) {
      int fakeLikes;
      if (like == true) {
        fakeLikes = community.value.fakeLikes! - 1;
      } else {
        fakeLikes = community.value.fakeLikes! + 1;
      }
      bool isLike = community.value.isLike!;
      community.update((data) {
        data?.fakeLikes = fakeLikes;
        data?.isLike = !isLike;
      });
      community.refresh();
    }
  }

  Future communityFavorite(int dynamicId, bool favorite) async {
    final result = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: favorite,
    );
    if (result) {
      int fakeFavorites;
      if (favorite == true) {
        fakeFavorites = community.value.fakeFavorites! - 1;
      } else {
        fakeFavorites = community.value.fakeFavorites! + 1;
      }
      bool isFavorite = community.value.isFavorite!;
      community.update((data) {
        data?.fakeFavorites = fakeFavorites;
        data?.isFavorite = !isFavorite;
      });
      community.refresh();
    }
  }

  Future<bool> buyCommunity(int dynamicId) async {
    final result = await Api.buyCommunity(
      dynamicId: dynamicId,
    );

    return result;
  }

  Future buyVip() async {
    if (us.vipType! > 0) {
      community.update((data) {
        data?.canWatch = true;
        data?.reasonType = 0;
      });
      community.refresh();
    }
  }

  Future buyGold() async {
    community.update((data) {
      data?.canWatch = true;
      data?.reasonType = 0;
    });
    community.refresh();
  }
}
