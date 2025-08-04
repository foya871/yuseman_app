import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/novel/novel_chapter.dart';
import 'package:yuseman_app/model/novel/novel_chapters_details_model.dart';
import 'package:yuseman_app/model/novel/novel_details_model.dart';
import 'package:yuseman_app/utils/logger.dart';

class NovelContentPageController extends GetxController {
  final getArguments = Get.arguments;
  var fictionId = 0.obs;
  final ScrollController novelContentScrollController = ScrollController();
  Rx<NovelDetailsModel> novelDetails = NovelDetailsModel().obs;
  RxList<NovelChapter> chapters = <NovelChapter>[].obs;
  var novelChaptersDetailsModel = NovelChaptersDetailsModel().obs;

  var currentChapter = 0.obs;
  RxList<String> novelContents = <String>[].obs;

  @override
  void onInit() {
    fictionId.value = getArguments['fictionId'] ?? 0;
    currentChapter.value = getArguments['chapterIndex'] ?? 0;
    super.onInit();
    initData();
  }

  initData() async {
    SmartDialog.showLoading(msg: '加载中...');
    await getNovelDetails();
    getNovelChapterDetails();
  }

  /// 小说详情
  getNovelDetails() async {
    try {
      final response = await Api.getNovelDetails(fictionId: fictionId.value);
      if (response != null) {
        novelDetails.value = response;
        chapters.value = novelDetails.value.chapters ?? [];
      }
    } catch (e) {
      logger.e(e);
      SmartDialog.dismiss();
    }
  }

  /// 小说章节详情
  getNovelChapterDetails() async {
    novelContentScrollController.jumpTo(0);
    final chapter = chapters[currentChapter.value];
    try {
      final response = await Api.getNovelChapterDetails(
        fictionId: fictionId.value,
        chapterId: chapter.chapterId,
        chapterNum: chapter.chapterNum,
      );
      if (response != null) {
        novelChaptersDetailsModel.value = response;
        await getNoveContent(novelChaptersDetailsModel.value.playPath ?? "");
      }
    } catch (e) {
      Get.back();
    } finally {
      SmartDialog.dismiss();
    }
  }

  /// 根据小说章节获取小说内容
  getNoveContent(String fictionUrl) async {
    const firstLength = 100;
    const String keyyyy = 'a';
    final key = utf8.encode(keyyyy);

    try {
      final response = await Dio()
          .get(fictionUrl, options: Options(responseType: ResponseType.bytes));
      if (response.statusCode == 200) {
        Uint8List novelContent = response.data;
        for (int i = 0; i < firstLength; i++) {
          novelContent[i] ^= key[i % key.length];
        }
        String str = const Utf8Decoder().convert(novelContent);
        novelContents.value = _splitText(str, 200);
      }
    } catch (e) {
      logger.d(e);
    } finally {
      SmartDialog.dismiss();
    }
  }

  List<String> _splitText(String text, int chunkSize) {
    List<String> chunks = [];

    // 如果文本包含换行符，则按换行符分割
    if (text.contains('\n')) {
      chunks = text.split('\n');
    } else {
      // 否则，按指定字数分割
      for (int i = 0; i < text.length; i += chunkSize) {
        int end = (i + chunkSize < text.length) ? i + chunkSize : text.length;
        chunks.add(text.substring(i, end));
      }
    }

    // 重新计算每个段落，确保它们不超过指定字数
    List<String> finalChunks = [];
    for (String chunk in chunks) {
      if (chunk.length > chunkSize) {
        // 如果分割后的段落超过指定字数，再次按字数分割
        for (int i = 0; i < chunk.length; i += chunkSize) {
          int end =
              (i + chunkSize < chunk.length) ? i + chunkSize : chunk.length;
          finalChunks.add(chunk.substring(i, end));
        }
      } else {
        finalChunks.add(chunk);
      }
    }

    return finalChunks;
  }
}
