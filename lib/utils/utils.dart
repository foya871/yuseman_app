/*
 * @Author: wangdazhuang
 * @Date: 2024-08-27 08:59:00
 * @LastEditTime: 2025-06-19 14:25:44
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /yuseman_app/lib/common/utils/utils.dart
 */
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:crypto/crypto.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:chinese_number/chinese_number.dart';

import 'extension.dart';
import 'package:collection/collection.dart';

abstract class Utils {
  static final _random = Random();

  static String secondsToTime(int? duration,
      {String defaultValue = '', bool short = true, bool paddingHour = false}) {
    if (duration == null || duration <= 0) return defaultValue;

    final dInt = duration.floor();
    final h = dInt ~/ 3600;
    final m = (dInt - (h * 3600)) ~/ 60;
    final s = dInt % 60;
    List<int> arr = [h, m, s];
    if (short) {
      arr = arr.trimLeading((e) => e == 0);
    }

    return arr.mapIndexed((i, e) {
      if (i == 0) {
        if (!paddingHour) {
          return '$e';
        }
      }
      return '$e'.padLeft(2, '0');
    }).join(':');
  }

  static List<Widget> widgetsJoinSeperator(
    List<Widget> widgets,
    Widget sep, {
    bool head = false,
    bool tail = false,
  }) {
    List<Widget> result = [];
    if (widgets.isNotEmpty) {
      if (head) result.add(sep);
      for (var i = 0; i < widgets.length - 1; i++) {
        result.add(widgets[i]);
        result.add(sep);
      }
      result.add(widgets[widgets.length - 1]);
      if (tail) {
        result.add(sep);
      }
    }
    return result;
  }

  /// k w化处理
  static String numFmt(int number, {bool upper = false}) {
    var shortForm = "";
    final k = upper ? 'K' : 'k';
    final w = upper ? 'W' : 'w';
    if (number < 1000) {
      shortForm = number.toString();
    } else if (number >= 1000 && number < 10000) {
      shortForm = "${(number / 1000).toStringAsFixed(1)}$k";
    } else {
      shortForm = "${(number / 10000).toStringAsFixed(1)}$w";
    }
    return shortForm;
  }

  static String numFmtCh(int number) {
    var shortForm = '';
    if (number < 10000) {
      shortForm = number.toString();
    } else {
      shortForm = '${(number / 10000).toStringAsFixed(1)}万';
    }
    return shortForm;
  }

  //日期格式化
  static String dateFmt(
    String v, [
    List<String> formats = const ['yyyy', '', 'mm', '.', 'dd'],
    bool toCST = true,
  ]) {
    var result = '';
    const cstOffset = Duration(hours: 8);

    try {
      DateTime date = v.isEmpty ? DateTime.now() : DateTime.parse(v);
      if (toCST && date.timeZoneOffset.compareTo(cstOffset) != 0) {
        // 这里add之后仍然是utc时间
        // !! 如果使用 z Z 时区相关format会有问题
        date = date.toUtc().add(cstOffset);
      }

      result = formatDate(date, formats);
    } on Exception catch (e) {
      logger.d("dateFmt pasrse error:$e");
    }
    return result;
  }

  // 1分钟前, 1小时前,1天前,1个月前,1年前
  static String dateAgo(String v) {
    const hoursPerDay = 24;
    const daysPerMonth = 30;
    const hoursPerMonth = 24 * daysPerMonth;
    const daysPerYear = 365;
    const monthsPerYear = 12;
    const hoursPerYear = hoursPerMonth * monthsPerYear;
    final date = DateTime.tryParse(v);
    if (date == null) return '';
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff < const Duration(minutes: 1)) {
      return '刚刚';
    } else if (diff < const Duration(hours: 1)) {
      return '${diff.inMinutes}分钟前';
    } else if (diff < const Duration(days: 1)) {
      return '${diff.inHours}小时前';
    } else if (diff < const Duration(days: daysPerMonth)) {
      return '${diff.inHours ~/ hoursPerDay}天前';
    } else if (diff < const Duration(days: daysPerYear)) {
      return '${diff.inHours ~/ hoursPerMonth}个月前';
    } else {
      return '${diff.inHours ~/ hoursPerYear}年前';
    }
  }

  // 今日，一天前, 一周前, 一月前，一年前
  static String dateAgoCh(String v) {
    const daysPerWeek = 7;
    const daysPerMonth = 30;
    const daysPerYear = 365;
    final date = DateTime.tryParse(v);
    if (date == null) return '';
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff < const Duration(days: 1)) {
      return '今日';
    } else if (diff < const Duration(days: 7)) {
      return '${diff.inDays.toSimplifiedChineseNumber()}天前';
    } else if (diff < const Duration(days: 30)) {
      return '${(diff.inDays ~/ daysPerWeek).toSimplifiedChineseNumber()}周前';
    } else if (diff < const Duration(days: 365)) {
      return '${(diff.inDays ~/ daysPerMonth).toSimplifiedChineseNumber()}月前';
    } else {
      return '${(diff.inDays ~/ daysPerYear).toSimplifiedChineseNumber()}年前';
    }
  }

  static TextPainter _textPainter(
    String text, {
    required double maxWidth,
    TextStyle? style,
    TextDirection textDirection = TextDirection.ltr,
  }) {
    final span = TextSpan(text: text, style: style);
    final painter = TextPainter(text: span, textDirection: textDirection);
    painter.layout(maxWidth: maxWidth);
    return painter;
  }

  static Size sizeOfText(String text,
      {required double maxWidth, TextStyle? style}) {
    final painter = _textPainter(text, maxWidth: maxWidth);
    return Size(painter.width, painter.height);
  }

  // 行数
  static int linesOfText(String text,
      {required double maxWidth, TextStyle? style}) {
    final painter = _textPainter(text, maxWidth: maxWidth);
    return painter.computeLineMetrics().length;
  }

  static String md5Bytes(Uint8List bytes) => md5.convert(bytes).toString();

  static String md5String(String s) => md5.convert(utf8.encode(s)).toString();

  // [0, max)
  static int randInt(int max) => _random.nextInt(max);

  static T? asType<T>(dynamic value, {T? defaultValue}) {
    if (value == null) return null;
    return value is T ? value : defaultValue;
  }

  static List<String> get alphabetUpper =>
      List.generate(26, (i) => String.fromCharCode(i + 65));

  ///根据秒计算时长
  static String convertSeconds(int totalSeconds) {
    int hours = totalSeconds ~/ 3600; // 计算小时
    int minutes = (totalSeconds % 3600) ~/ 60; // 计算分钟
    int seconds = totalSeconds % 60; // 计算秒数

    // 格式化分钟和秒数，确保为两位数
    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = seconds.toString().padLeft(2, '0');

    // 根据小时是否为 0 来构建结果字符串
    if (hours > 0) {
      return '$hours:$formattedMinutes:$formattedSeconds';
    } else {
      return '$formattedMinutes:$formattedSeconds';
    }
  }

  static String formatDuration(int milliseconds, {bool isShowUnit = false}) {
    // 每单位时间的毫秒数
    const int dayInMillis = 86400000; // 1天 = 24 * 60 * 60 * 1000
    const int hourInMillis = 3600000; // 1小时 = 60 * 60 * 1000
    const int minuteInMillis = 60000; // 1分钟 = 60 * 1000
    const int secondInMillis = 1000; // 1秒 = 1000毫秒

    // 计算天数、小时、分钟、秒
    int days = milliseconds ~/ dayInMillis;
    milliseconds %= dayInMillis;
    int hours = milliseconds ~/ hourInMillis;
    milliseconds %= hourInMillis;
    int minutes = milliseconds ~/ minuteInMillis;
    milliseconds %= minuteInMillis;
    int seconds = milliseconds ~/ secondInMillis;
// 格式化时间，确保分钟和秒是两位数
    String formatMinutes = minutes.toString().padLeft(2, '0');
    String formatSeconds = seconds.toString().padLeft(2, '0');
    // 构建返回的时间字符串
    if (isShowUnit) {
      if (days > 0) {
        return '$days 天 $hours 小时 $formatMinutes 分 $formatSeconds 秒';
      } else if (hours > 0) {
        return '$hours 小时 $formatMinutes 分 $formatSeconds 秒';
      } else if (minutes > 0) {
        return '$formatMinutes 分 $formatSeconds 秒';
      } else {
        return '$formatSeconds 秒';
      }
    } else {
      if (days > 0) {
        return '$days天 $hours:$formatMinutes:$formatSeconds';
      } else if (hours > 0) {
        return '$hours:$formatMinutes:$formatSeconds';
      } else if (minutes > 0) {
        return '$formatMinutes:$formatSeconds';
      } else {
        return '$formatSeconds';
      }
    }
  }

  static Future<bool> checkNetworkStatus() async {
    try {
      final List<ConnectivityResult> connectivityResult =
          await (Connectivity().checkConnectivity());
      if (!connectivityResult.contains(ConnectivityResult.none)) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
