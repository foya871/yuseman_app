/*
 * @Author: wangdazhuang
 * @Date: 2024-11-05 21:37:17
 * @LastEditTime: 2024-11-08 14:40:00
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/mine/download_records/download_records_page_controller.dart
 */
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:yuseman_app/utils/m3u8_download/m3u8_download_record.dart';
import 'package:yuseman_app/utils/m3u8_download/m3u8_downloader_manager.dart';

class DownloadRecordsPageController extends GetxController {
  final PagingController<int, M3u8DownloadRecord> pagingVideoController =
      PagingController(firstPageKey: 1);
  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  void initDatas() async {
    final records = M3u8DownloadManager.allRecordsByCreatedAtDesc.toList();
    pagingVideoController.appendLastPage(records);
  }
}
