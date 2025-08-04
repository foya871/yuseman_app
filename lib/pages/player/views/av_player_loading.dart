/*
 * @Author: wangdazhuang
 * @Date: 2024-12-02 09:08:13
 * @LastEditTime: 2024-12-02 09:08:30
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_player_loading.dart
 */
import 'package:flutter/material.dart';

import '../../../generate/app_image_path.dart';

class AvPlayerLoading extends StatelessWidget {
  const AvPlayerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppImagePath.player_loading,
        width: 80,
        height: 80,
      ),
    );
  }
}
