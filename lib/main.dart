/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-06-19 14:11:56
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /yuseman_app/lib/main.dart
 */

import 'package:media_kit/media_kit.dart';
import 'package:yuseman_app/app.dart';
import 'package:yuseman_app/app_prepare.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  await AppPrepare.init();
  runApp(const MainApp());
}
