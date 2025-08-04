/*
 * @Author: wangdazhuang
 * @Date: 2024-08-01 17:22:04
 * @LastEditTime: 2025-07-05 16:59:15
 * @LastEditors: wdz
 * @FilePath: /yuseman_app/lib/env/environment_service.dart
 */

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

abstract class Environment {
  static get enableM3u8DownloadLog => false;

  static get _useDevApi => kDebugMode;

  ///选线成功 web平台默认true
  static bool get apiLinesOk => GetPlatform.isWeb || androidiOSAPI.isNotEmpty;

  static List<String> get _proLines => [
        "https://jhfkdnov21vfd.nbuwpnwjlw.work",
        "https://jhfkdnov21vfd.mypufrwtfd.work",
        "https://jhfkdnov21vfd.wjqlpojcyl.work:51999",
        getRandomFanDomain(),
        // "https://abcxyz.jgjlklvkqr.work",
      ];
  static List<String> get _testLines => ["http://118.107.45.22:9219"];

  static List<String> get apiList {
    if (_useDevApi) {
      return [
        ..._proLines,
        // ..._testLines,
      ];
    } else {
      return _proLines;
    }
  }

  ///*. 随意的字符串
  static String get fanDomain => "*.jgjlklvkqr.work";

  static List<String> get backupApisJsonURL {
    if (_useDevApi) {
      return [];
    } else {
      return [
        "https://d1r1vv8zvbqvut.cloudfront.net/ysm.json",
        'https://d1ptif2kk1ezxg.cloudfront.net/ysm.json',
      ];
    }
  }

  static String get backupOfficialEmail => 'chuixueximen551551@gmail.com';

  static String get backupOfficialAddressJson =>
      "https://d1r1vv8zvbqvut.cloudfront.net/ysm_ldy.json";

  static String getRandomFanDomain() {
    String domain = fanDomain;
    // 随机生成 3 到 5 位的小写字母
    final Random random = Random();
    final int length = random.nextInt(3) + 3;
    const String chars = 'abcdefghijklmnopqrstuvwxyz';
    // 生成随机小写字母字符串
    String randomString = List.generate(length, (index) {
      return chars[random.nextInt(chars.length)];
    }).join();

    // 将随机生成的字母字符串拼接到域名后
    String newDomain = "https://$randomString.${domain.substring(2)}";

    return newDomain;
  }

  static String androidiOSAPI = '';
  static bool get isChooseSuccess =>
      GetPlatform.isWeb || androidiOSAPI.isNotEmpty;

  static String get kbaseAPI {
    String address = '';
    if (kIsWeb) {
      if (kDebugMode) {
        address = 'http://192.168.1.183:5281';
        // address = "http://192.168.1.120:5271";
        const addressEnv = String.fromEnvironment('__WEB_PROXY_ADDRESS__');
        if (addressEnv.isNotEmpty && addressEnv.startsWith('http://192.')) {
          address = addressEnv;
        }
      }
    }
    return kIsWeb ? '$address/api/' : androidiOSAPI;
  }

  static String buildAuthPlayUrlString(
          {String? videoUrl, String? authKey, String? id}) =>
      '${kbaseAPI}m3u8/decode/authPath?path=${videoUrl ?? ''}&auth_key=${authKey ?? ''}${id == null ? '' : '&id='}${id ?? ''}';

  static Uri? tryBuildAuthPlayUrl(
          {String? videoUrl, String? authKey, String? id}) =>
      Uri.tryParse(
          buildAuthPlayUrlString(videoUrl: videoUrl, authKey: authKey, id: id));

  static Uri buildAuthPlayUrl(
          {String? videoUrl, String? authKey, String? id}) =>
      Uri.parse(
          buildAuthPlayUrlString(videoUrl: videoUrl, authKey: authKey, id: id));
}
