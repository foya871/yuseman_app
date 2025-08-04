/*
 * @Author: wangdazhuang
 * @Date: 2024-11-25 09:12:44
 * @LastEditTime: 2024-12-04 09:40:36
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/common/components/app_bar/extend_transparent_app_bar.dart
 */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/consts.dart';

class ExtendTransparentAppBar extends AppBar {
  final bool showBack;
  final Color? backColor;

  ExtendTransparentAppBar({
    this.showBack = true,
    this.backColor,
    super.key,
    super.title,
    super.centerTitle,
    super.leadingWidth,
    super.actionsIconTheme,
    super.actions,
  }) : super(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: showBack,
          forceMaterialTransparency: true,
          elevation: 0,
          leading: backColor != null
              ? IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Consts.defaultBackButtonIcon,
                    color: backColor,
                  ),
                )
              : null,
        );
}
