/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-06-19 14:14:59
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /yuseman_app/lib/app.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/short/short_video_play/short_video_player_controller.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/utils/consts.dart';
import 'package:yuseman_app/routes/pages.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/pages/main/controllers/main_controller.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const initialRoute = Routes.launch;
    const textDefaultStyle = TextStyle(color: COLOR.black);
    return ScreenUtilInit(
      designSize: const Size(375, 690),
      child: GetMaterialApp(
        theme: ThemeData(
          primaryColor: Colors.black,
          scaffoldBackgroundColor: Styles.color.bgColor,
          textTheme: const TextTheme(
            titleLarge: textDefaultStyle,
            titleMedium: textDefaultStyle,
            titleSmall: textDefaultStyle,
            labelLarge: textDefaultStyle,
            labelMedium: textDefaultStyle,
            labelSmall: textDefaultStyle,
            bodySmall: textDefaultStyle,
            bodyLarge: textDefaultStyle,
            bodyMedium: textDefaultStyle,
          ),
          actionIconTheme: ActionIconThemeData(
            backButtonIconBuilder: (_) =>
                const Icon(Consts.defaultBackButtonIcon),
          ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            // scrolledUnderElevation: 0.0,
            backgroundColor: Styles.color.bgColor,
            titleTextStyle: TextStyle(
              fontSize: 18, // Styles.fontSize.appBarTitle,
              color: Styles.color.primaryText,
              fontWeight: FontWeight.bold,
            ),
            elevation: 0.01,
            shadowColor: Colors.white.withOpacity(0.5),
            iconTheme: IconThemeData(color: COLOR.hexColor('#999999')),
            surfaceTintColor: COLOR.hexColor('#ffffff'),
            actionsIconTheme:
                IconThemeData(color: Styles.color.appBarIconColor),
            toolbarTextStyle: TextStyle(color: Styles.color.primaryText),
          ),
        ),
        initialRoute: initialRoute,
        getPages: Pages.pages,
        navigatorObservers: [CustomNavigatorObserver()],
        builder: (context, child) {
          return FlutterSmartDialog(child: child);
        },
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    final name = previousRoute?.settings.name ?? '';
    final isDialog = route.runtimeType.toString() == 'GetDialogRoute<dynamic>';
    if (name.startsWith(Routes.douyinmain) && !isDialog) {
      const rcTag = ShortVideoPlayTypeValue.recommend;
      if (Get.isPrepared<ShortVideoPlayerController>(tag: rcTag) ||
          Get.isRegistered<ShortVideoPlayerController>(tag: rcTag)) {
        final vc = Get.find<ShortVideoPlayerController>(tag: rcTag);
        vc.playerController?.pause();
      }
    }

    if (name.startsWith(Routes.shortvideoplayer) && !isDialog) {
      const commonTag = ShortVideoPlayTypeValue.common;
      if (Get.isPrepared<ShortVideoPlayerController>(tag: commonTag) ||
          Get.isRegistered<ShortVideoPlayerController>(tag: commonTag)) {
        final vc = Get.find<ShortVideoPlayerController>(tag: commonTag);
        vc.playerController?.pause();
      }
    }

    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }
    final index = mainvc?.currentIndex.value;
    if (index == MainController.mineIndex &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith("/home/")) {
      Get.find<UserService>().updateAll();
    }
    super.didPop(route, previousRoute);
  }
}
