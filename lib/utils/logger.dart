/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:13
 * @LastEditTime: 2024-10-24 21:25:18
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/src/utils/logger.dart
 */
import 'package:logger/web.dart';

final logger = Logger(
  level: Level.debug,
  // printer: SimplePrinter(colors: false, printTime: false),
  printer: PrettyPrinter(
    colors: false,
    printEmojis: false,
    levelEmojis: null,
    methodCount: 0,
    lineLength: 300,
  ),
);
