/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 21:02:31
 * @LastEditTime: 2024-11-28 09:15:53
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/services/app_service.dart
 */
import 'dart:async';
// import 'package:device_uuid/device_uuid.dart';
import 'package:get/get.dart';

import '../api/api.dart';
// import '../api/login.dart';
import '../model/ai/ai_models.dart';
// import 'package:yuseman_app/utils/logger.dart';
// import 'package:yuseman_app/utils/uuid.dart';
// import 'storage_service.dart';

class AppService extends GetxService {
  // 暂时没有提供obs, 手动update, 有需要再改
  AiEntranceConfigModel aiEntrance = AiEntranceConfigModel.empty();

  // <error>
  Completer<Object?> networkInitCompleter = Completer();

  Future<Object?> sendNetworkInitReq() {
    Future.wait([
      Api.fetchAILink(),
    ]).then((_) {
      networkInitCompleter.complete(null);
    }).onError((err, stack) {
      networkInitCompleter.complete(err ?? '初始化失败');
    });
    return networkInitCompleter.future;
  }

  // Future<void> _initDeviceId() async {
  //   /// 从Get中查找注册过的 StorageService 工具类实例
  //   final storageService = Get.find<StorageService>();

  //   /// 查找设备ID
  //   /// 如果没有,则进行生成
  //   if (storageService.deviceId == null) {
  //     String deviceId;
  //     if (GetPlatform.isWeb) {
  //       deviceId = UUID.generate();
  //     } else {
  //       deviceId = (await DeviceUuid().getUUID() ?? '').trim();
  //     }

  //     /// 存储新创建的UUID(设备ID)
  //     await storageService.setDeviceId(deviceId);
  //     await login(deviceId);
  //   } else {
  //     await login(storageService.deviceId!);
  //   }
  //   logger.d('deviceId: ${storageService.deviceId}');
  // }
}
