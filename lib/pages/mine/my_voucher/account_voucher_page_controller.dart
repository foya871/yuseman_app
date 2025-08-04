import 'package:flutter/foundation.dart';
import 'dart:ui' as dartui;
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:screenshot/screenshot.dart';
import 'package:yuseman_app/services/storage_service.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/dialog.dart';
import 'package:device_info_plus/device_info_plus.dart';

class AccountVoucherPageController extends GetxController {
  final storageService = Get.find<StorageService>();
  final userInfo = Get.find<UserService>();
  ScreenshotController screenshotController = ScreenshotController();

  /// 保存二维码
  Future<void> imageSaver(GlobalKey key) async {
    if (GetPlatform.isIOS) {
      PermissionStatus status = await Permission.photos.request();
      if (status.isGranted) {
        imageSaverAction(key);
      } else {
        showToast("相册功能未同意,请到系统设置中打开");
      }
    } else {
      final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
      AndroidDeviceInfo deviceInfo = await deviceInfoPlugin.androidInfo;
      int? sdkInt = deviceInfo.version.sdkInt;

      Permission permission =
          sdkInt >= 33 ? Permission.photos : Permission.storage;

      final permissionStatus = await permission.status;
      if (permissionStatus.isGranted) {
        imageSaverAction(key);
      } else {
        showToast("相册功能未同意,请到系统设置中打开");
      }
    }
  }

  /// 保存图片
  Future<void> imageSaverAction(GlobalKey key) async {
    RenderObject? renderObject = key.currentContext?.findRenderObject();

    if (renderObject != null) {
      RenderRepaintBoundary repaintBoundary =
          renderObject as RenderRepaintBoundary;
      var image = await repaintBoundary.toImage(pixelRatio: 1.0);
      ByteData? byteData =
          await image.toByteData(format: dartui.ImageByteFormat.png);
      if (byteData != null) {
        Uint8List pngBytes = byteData.buffer.asUint8List();
        final result = await ImageGallerySaver.saveImage(
            Uint8List.fromList(pngBytes),
            quality: 100,
            isReturnImagePathOfIOS: true);
        if (result != null && result['isSuccess'] == true) {
          showToast("保存成功");
        } else {
          showToast("保存失败!");
        }
      }
    }
  }
}
