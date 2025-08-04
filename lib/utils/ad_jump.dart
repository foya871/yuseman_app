/*
 * @Author: wdz
 * @Date: 2025-03-17 10:33:21
 * @LastEditTime: 2025-06-19 14:42:26
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /yuseman_app/lib/common/utils/ad_jump.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' as ddd;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:install_plugin/install_plugin.dart';
import 'package:universal_html/html.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:yuseman_app/components/dialog.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/file_downloader.dart';

import '../../api/api.dart';
import '../../model/advertisements/ad_resp_model.dart';
import '../../model/pay/recharge_request_model.dart';
import '../../pages/webview/webview_page.dart';
import '../../routes/routes.dart';
import '../../services/storage_service.dart';
import '../../services/user_service.dart';
import '../../env/environment_service.dart';
import '../components/diolog/loading/loading_view.dart';
import '../components/easy_toast.dart';
import '../http/api_service.dart';
import 'logger.dart';

const urlPrefix = 'ysm://ysm/';

abstract class JumpProtocolEnum {
  //长视频 "ysm://ysm/video?videoId=123"
  static const video = 'video';

  //活动 "ysm://ysm/activity?url=https://www.baidu.com";
  static const activity = "activity";

  //会员  "ysm://ysm/rech";
  static const rech = 'rech';

  //钱包  "ysm://ysm/wall";
  static const wall = 'wall';

  //分享  "ysm://ysm/share";
  static const share = 'share';

  //加群  "ysm://ysm/group";
  static const group = 'group';

  //博主主页  "ysm://ysm/blogger?bloggerId=123";
  static const blogger = 'blogger';

  //游戏"ysm://ysm/game?gameId=123";
  static const game = 'game';
}

//点击上报
void clickAdReport(params) async {
  await httpInstance.post(url: 'sys/click/upload', body: params);
}

// 跳转外部链接
void jumpExternalAddress(String url, params) async {
  if (params != null) {
    clickAdReport(params);
  }
  if (GetPlatform.isAndroid && url.contains(".apk")) {
    ///站内下载apk包
    var percentage = 0.0.obs;
    final res = await LoadingView.singleton.wrapWidget(
      context: Get.context!,
      background: Colors.black.withOpacity(0.5),
      color: Colors.white,
      child: Obx(
        () => ddd.Text(
          '下载中:${percentage.value.toStringAsFixed(2)}%',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      asyncFunction: () async {
        final res = await _androidInnerAppDownloadApk(url, (p) {
          percentage.value = p;
        });
        return res;
      },
    );
    if (res == FileDownloaderResult.fail) {
      EasyToast.show("下载失败，请重试!");
      return;
    }

    if (res == FileDownloaderResult.success) {
      final filePath = await filedownloader.fileSavePathForNative(url);
      final insRes = await InstallPlugin.install(filePath);
      EasyToast.show(insRes['isSuccess'] == true
          ? '安装成功'
          : '安装失败:${insRes['errorMessage'] ?? ''}');
      return;
    }
    return;
  }
  Uri? path = Uri.tryParse(url);
  if (path == null) {
    logger.d('jumpExternalAddress bad url');
    return;
  }

  if (kIsWeb) {
    window.open(url, '_blank');
    return;
  }
  try {
    if (!await canLaunchUrl(path)) {
      logger.d('jumpExternalAddress can not launch url:$url');
      return;
    }

    if (!await launchUrl(path, mode: LaunchMode.externalApplication)) {
      logger.d('jumpExternalAddress launch fail url:$url');
    }
  } catch (e) {
    logger.d('jumpExternalAddress launch fail url:$url e:$e');
  }
}

//跳转内部
void jumpInternalAddress(String url) {
  final adJumpAddress = url.substring(urlPrefix.length);
  if (adJumpAddress.startsWith(JumpProtocolEnum.video)) {
    final videoId = url.split('=')[1];
    //跳视频播放
    Get.toPlayVideo(videoId: int.parse(videoId));
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.blogger)) {
    final id = url.split('=')[1];
    //跳博主详情
    Get.toBloggerDetail(userId: int.parse(id));
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.activity)) {
    //跳活动
    final storageService = Get.find<StorageService>();
    final token = storageService.token;
    final jumpurl = '${url.split('=')[1]}?token=$token';
    ddd.Navigator.push(
      Get.context!,
      MaterialPageRoute(builder: (BuildContext context) {
        return AppWebViewPage(
          url: jumpurl,
        );
      }),
    );
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.rech)) {
    //跳会员
    Get.toVip();
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.wall)) {
    //跳钱包
    Get.toWallet();
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.share)) {
    //跳分享
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.group)) {
    //跳加群
    return;
  }
}

///在线客服
void kOnLineService({String onLineServiceUrl = ""}) {
  String url = onLineServiceUrl;
  if (url == "" || url.trim().isEmpty) {
    final address = Get.find<StorageService>().onlineAPI ?? '';
    if (address.isEmpty) return;
    url = (Environment.kbaseAPI + address).replaceFirst("api//", "");
  }
  launchUrlString(
    url,
    mode: LaunchMode.externalApplication,
    webViewConfiguration: const WebViewConfiguration(),
    browserConfiguration: const BrowserConfiguration(showTitle: true),
  );
}

void kAdjump(dynamic ad, adId, [type = 1]) {
  final params = adId == 0 ? null : {'adId': adId, 'type': type};
  if (ad == null) return;
  if (ad is String) {
    if (ad.startsWith(urlPrefix)) {
      //跳内部
      jumpInternalAddress(ad);
    } else {
      jumpExternalAddress(ad, params);
    }
  }
  if (ad is AdvertisementInfos && ad.adJump != null) {
    if (ad.adJump!.startsWith(urlPrefix)) {
      //跳内部
      jumpInternalAddress(ad.adJump!);
    } else {
      jumpExternalAddress(ad.adJump!, params);
    }
  }
}

// 返回true 表示获取支付链接成功(如果是金币表示支付成功)
// 返回null，表示获取支付链接失败
Future<bool?> submitAndJumpPayUrl(
  RechargeRequestModel req, {
  bool updateUserIfBalanceSuccess = true,
}) async {
  WindowBase? newWindow;
  if (kIsWeb && req.rechType != 0) {
    newWindow = window.open('', '_blank');
  }
  final resp = await Api.submitRecharge(req);
  if (resp == null) return null;
  if (req.isBalanceRechType) {
    if (updateUserIfBalanceSuccess) {
      Get.find<UserService>().updateAll();
    }
    return true;
  }

  if (kIsWeb && req.rechType != 0) {
    newWindow?.location.href = resp.url;
  } else {
    jumpExternalAddress(resp.url, null);
  }
  return true;
}

Future<FileDownloaderResult> _androidInnerAppDownloadApk(
    String apkURL, ValueCallback? percent) async {
  // SmartDialog.showLoading(msg: "下载中:0%", alignment: Alignment.center);
  final res = await filedownloader.downloadMediaFile(apkURL,
      onProgress: (count, total) {
    final percentage = (count / total) * 100.0.toDouble();
    percent?.call(percentage);
  });
  return res;
}

void jump2Ai() {
  final localStore = Get.find<StorageService>();

  ///跳转AI
  final token = localStore.token ?? '';
  final aiLink = localStore.aiLink ?? '';
  if (aiLink.isEmpty) {
    showToast('ai链接非法!');
    return;
  }

  if (token.isEmpty) {
    showToast('token非法!');
    return;
  }

  //https://16sui.jhai.work
  final url = '$aiLink?token=$token&app=ysm';
  _jumpInnnerWebView(jumUrl: url);
}

void _jumpInnnerWebView({required String jumUrl}) {
  ddd.Navigator.push(
    Get.context!,
    MaterialPageRoute(builder: (BuildContext context) {
      return AppWebViewPage(
        url: jumUrl,
      );
    }),
  );
}
