/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-06 11:37:45
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-06 20:46:42
 * @FilePath: /51yuseman_app/lib/common/components/image_viewer/image_viewer_sheet.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:yuseman_app/services/storage_service.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

void imageViewerSheet(String src) {
  String domain = Get.find<StorageService>().imgDomain ?? '';

  SmartDialog.show(
    builder: (context) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: PhotoView(
          basePosition: Alignment.center,
          backgroundDecoration:
              const BoxDecoration(color: Color.fromRGBO(0, 0, 0, 0.5)),
          imageProvider: ImageViewProvider(domain + src),
        ),
      ).onOpaqueTap(() {
        SmartDialog.dismiss();
      });
    },
  );
}
