import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:screenshot/screenshot.dart';

import '../easy_toast.dart';
import 'permission_request.dart';
import 'package:universal_html/html.dart' as html;

class SaveScreen {
  static Future<void> captureAndSaveScreenshot(Uint8List capturedImage,
      {bool isBack = true}) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/screeshoot_${DateTime.now().millisecondsSinceEpoch}.png');
      final buffer = file.openWrite();
      buffer
          .addStream(Stream.fromIterable([Uint8List.fromList(capturedImage)]));

      final result = await ImageGallerySaver.saveFile(file.path);
      EasyToast.show(result["isSuccess"] ? '保存成功' : '保存失败');
      buffer.flush();
      await buffer.close();
      print(result);
      if (isBack) {
        Get.back();
      }
    } catch (e) {
      print(e);
    }
  }

  static Future<bool> permissionCheckAndRequest(
      BuildContext context, Permission permission, String permissionTypeStr,
      {bool isRequiredPermission = false}) async {
    if (!await permission.status.isGranted) {
      await Navigator.of(context).push(PageRouteBuilder(
          opaque: false,
          pageBuilder: ((context, animation, secondaryAnimation) {
            return PermissionRequestPage(permission, permissionTypeStr,
                isRequiredPermission: isRequiredPermission);
          })));
      return false;
    }
    return true;
    // return await permission.status.isGranted;
  }

  static Future<void> onCaptureClick(
      BuildContext context, ScreenshotController screenshotController,
      {bool isBack = true}) async {
    if (kIsWeb) {
      screenshotController
          .capture(delay: const Duration(milliseconds: 10))
          .then((capturedImage) async {
        final blob = html.Blob([capturedImage]);
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement()
          ..href = url
          ..download = '账号凭证.png';
        anchor.click();
        html.Url.revokeObjectUrl(url);
      }).catchError((onError) {
        EasyToast.show('保存失败');
      });
      return;
    }
    bool result = await SaveScreen.permissionCheckAndRequest(
        context, Permission.storage, "存储");
    if (result) {
      screenshotController
          .capture(delay: const Duration(milliseconds: 50))
          .then((capturedImage) async {
        SaveScreen.captureAndSaveScreenshot(capturedImage!, isBack: isBack);
      });
    } else {
      EasyToast.show('如已授权请重新点击保存，否则请授权');
    }
  }
}
