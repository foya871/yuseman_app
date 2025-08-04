import 'package:flutter/services.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_release_model.dart';
import 'package:yuseman_app/model/community/community_video_model.dart';
import 'package:yuseman_app/model/community/topic_model.dart';
import 'package:yuseman_app/model/image_upload_resp_model.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/image_picker/easy_image_picker.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../player/chewie/src/chewie_player.dart';

class CommunityReleasePageController extends GetxController {
  TextEditingController textEditingController = TextEditingController();
  TextEditingController contentEditingController = TextEditingController();
  TextEditingController priceEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();
  FocusNode contentFocusNode = FocusNode();
  FocusNode priceFocusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  final int maxLength = 50;
  var communityRelease = CommunityReleaseModel.fromJson({}).obs;
  var video = CommunityVideoModel.fromJson({}).obs;

  var topicList = <String>[].obs;
  var topics = <TopicModel>[].obs;
  var items = <TopicModel>[].obs;
  var moneyInputFormatter =
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'));

  @override
  void onInit() {
    getTopicList();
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
    textEditingController.dispose();
    contentEditingController.dispose();
    priceEditingController.dispose();
    focusNode.dispose();
    contentFocusNode.dispose();
    priceFocusNode.dispose();
    super.onClose();
  }

  Future getTopicList() async {
    final result = await Api.getTopicList();

    if (result != null) {
      topics.value = result;
    }
  }

  Future addTopic(TopicModel item) async {
    if (items.length >= 2) {
      EasyToast.show('最多选择2个');
    } else {
      for (int i = 0; i < topics.length; i++) {
        if (topics[i].id == item.id) {
          items.add(item);
          topics[i].selected = true;
          break;
        }
      }
      topics.refresh();
    }
  }

  Future deleteTopic(TopicModel item) async {
    for (int i = 0; i < topics.length; i++) {
      if (topics[i].id == item.id) {
        items.remove(item);
        topics[i].selected = false;
        break;
      }
    }
    topics.refresh();
  }

  Future addImages(List<String> images) async {
    communityRelease.value.images = images;
  }

  Future addVideo(Map map) async {
    video.value.id = map["id"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
    communityRelease.value.video = video.value;
  }

  Future release() async {
    if (communityRelease.value.title!.isEmpty) {
      EasyToast.show('请输入标题');
      return;
    }

    if (items.isNotEmpty) {
      topicList.clear();
      for (int i = 0; i < items.length; i++) {
        topicList.add(items[i].name ?? '');
      }
      communityRelease.value.topics = topicList;
    }

    if (communityRelease.value.topics == null) {
      EasyToast.show('话题不能为空');
      return;
    }

    final result = await Api.communityRelease(bean: communityRelease.value);

    if (result) {
      EasyToast.show('发布成功');
      Get.back();
    }
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  var localFilePath = '';
  var seconds = 0;
  var nnn = 0;
  var count = 0;
  var taskId = '';
  var id = '';
  var videoUri = '';
  List<List<Uint8List>> segments = List<List<Uint8List>>.of([]);
  List<CancelToken> tokenList = List<CancelToken>.of([]);
  var segmentNum = 0;
  static const PERM = 1.5;
  static const PERSIZE = 1.5 * 1024 * 1024;
  static const MAXASYNCNUM = 5;
  ChewieController? chewieController;

  Future pickSingleVideo() async {
    updateLocalVideo('');
    final video = await EasyImagePicker.pickSingleVideoGrant();
    final bytes = await video?.bytes;
    if (bytes != null && video != null) {
      //选择到了视频
      updateLocalVideo(video.path);
      resizeVideoData(bytes, textEditingController.text, videoName: video.name);
    }
  }

  //更新本地视路径
  void updateLocalVideo(String filepath) {
    localFilePath = filepath;
    seconds = 0;
    if (filepath.isNotEmpty) {
      chewieController = ChewieController(
        videoPlayerController: VideoPlayerController.asset(filepath),
        autoInitialize: false,
        autoPlay: false,
        showOptions: false,
        showControls: false,
        looping: false,
        aspectRatio: 1,
        allowFullScreen: false,
        allowPlaybackSpeedChanging: false,
        showControlsOnInitialize: false,
        playbackSpeeds: [],
        placeholder: Container(
          color: Colors.black,
        ),
      );
      chewieController!.videoPlayerController.addListener(() {
        final playtime =
            chewieController!.videoPlayerController.value.duration.inSeconds;
        seconds = playtime;
      });
    }
    update();
  }

  void resizeVideoData(Uint8List bytes, String title, {String? videoName}) {
    nnn = 0;
    final m = bytes.length / 1024 / 1024;
    logger.d('file size:${m}MB');
    const M = PERM;
    final ccc = m % M == 0;
    if (ccc) {
      nnn = (m / M).toInt();
    } else {
      nnn = (m / M).toInt() + 1;
    }
    List<Uint8List> bytesList = [];
// ignore: non_constant_identifier_names
    final BYTESPER = PERSIZE.toInt();
    for (int i = 0; i < nnn; i++) {
      final start = i * BYTESPER;
      final end = i < nnn - 1
          ? (i + 1) * BYTESPER
          : ccc
              ? (i + 1) * BYTESPER
              : bytes.length;
      final item = bytes.sublist(start, end);
      bytesList.add(item);
    }
    count = bytesList.length;
    String name = videoName?.split(".").first ?? '';
    taskId = Utils.md5String(name);

    /// 分片上传
    upload2ServerAction(bytesList, title, videoName: videoName);
  }

  void upload2ServerAction(List<Uint8List> bytesList, String title,
      {String? videoName}) async {
    const N = MAXASYNCNUM;
    final arr = bytesList.slices(N).toList();
    segments = arr;
    segmentNum = arr.length;
    uploadVideoData(title: title);
  }

  ///每N个开一条线程去上传
  Future uploadVideoData({required String title}) async {
    final current = segments.length - segmentNum;
    final total = segments.length;
    final percent = ((current / total) * 100).toDouble().toStringAsFixed(2);
    SmartDialog.showLoading(msg: "$percent%", alignment: Alignment.center);
    if (segmentNum >= 1) {
      final index = segments.length - segmentNum;
      final bytesList = segments[index];

      final tasks = bytesList.map(
        (e) {
          final token = CancelToken();
          tokenList.add(token);
          final iii = bytesList.indexOf(e);
          final pos = index * MAXASYNCNUM + iii;
          return task(bytes: e, token: token, pos: pos, taskId: taskId);
        },
      ).toList();
      final resp = await compute(_uploadSegmentsAction, tasks);
      if (resp != true) {
        uploadFailure();
        return;
      }
      if (segmentNum == 1) {
        videoOk(title: title);
        return;
      }
      segmentNum--;
      uploadVideoData(title: title);
    } else {
      videoOk(title: title);
    }
  }

  /// 构建任务
  Future task(
      {required Uint8List bytes,
      required CancelToken token,
      required int pos,
      required String taskId}) {
    return httpInstance.multiPartFormPost(
      url: "upload/video",
      isVideo: true,
      token: token,
      file: bytes,
      body: {
        "pos": pos,
        "taskId": taskId,
      },
    );
  }

  ///每N个开条线程处理一次
  Future<bool?> _uploadSegmentsAction(List<Future<dynamic>> tasks) async {
    try {
      final resp = await Future.wait(tasks);
      if (resp.isEmpty) {
        return false;
      }
      if (id.isEmpty) {
        _setUriAndId(resp[0]);
      }
      final success = resp.every((e) {
        final s =
            e != null && e is Map && e.keys.contains("id") && e["id"] != null;
        return s;
      });

      if (success == false) {
        uploadFailure();
      }
      return success;
    } catch (_) {
      uploadFailure();
      return false;
    }
  }

  void uploadFailure() {
    SmartDialog.dismiss();
    SmartDialog.showToast("失败，请重试!", alignment: Alignment.center);
  }

  ///合成视频
  Future videoOk({required String title}) async {
    assert(id.isNotEmpty && title.isNotEmpty && taskId.isNotEmpty,
        "videoOk required paramters not found");
    try {
      await httpInstance.post(url: "upload/videoOk", isFile: true, body: {
        "checkSum": taskId,
        "id": id,
        "title": title,
        "type": 1,
      });
      SmartDialog.dismiss();
      SmartDialog.showToast("上传成功!", alignment: Alignment.center);
    } catch (_) {
      uploadFailure();
    }
  }

  void _setUriAndId(dynamic resp) {
    if (resp is Map && resp["id"] != null) {
      id = resp["id"];
      videoUri = resp["videoUri"];
    }
  }

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  var cover = ''.obs;

  Future pickImage(int index) async {
    final imageFile = index == 2
        ? await EasyImagePicker.pickSingleImageGrantCamera()
        : await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      uploadCover(bytes);
    }
  }

  Future uploadCover(Uint8List bytes) async {
    SmartDialog.showLoading(msg: "正在上传中...", alignment: Alignment.center);
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      SmartDialog.dismiss();
      if (resp != null) {
        cover.value = resp.fileName ?? '';
        video.value.coverImg = cover.value;
      }
      SmartDialog.showToast("上传成功", alignment: Alignment.center);
    } catch (_) {
      SmartDialog.showToast("上传失败", alignment: Alignment.center);
    }
  }
}
