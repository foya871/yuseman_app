/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 19:08:07
 * @LastEditTime: 2025-03-13 09:23:47
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/common_player_page.dart
 */
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../theme/color.dart';
import 'controllers/common_video_play_controller.dart';
import 'views/av_player_loading.dart';
import 'views/media_kit_custom_controls.dart' as custom;

class CommonPlayerPage extends StatelessWidget {
  const CommonPlayerPage({super.key});

  ///web上推出全屏后的自动播放
  void _autoPlay(CommonVideoPlayerController _, BuildContext context) {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        _.player?.play();
        timer.cancel();
      },
    );
  }

  _buildPlayer(CommonVideoPlayerController _) {
    if (!_.playerInitialized || _.player == null) {
      return const AvPlayerLoading();
    }
    final context = Get.context!;
    final videoH = Get.height;
    const themeData =
        MaterialVideoControlsThemeData(seekBarAlignment: Alignment.center);
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );
    return Video(
      key: const Key('c-video-player'),
      controller: _.playerVC!,
      controls: (__) => Stack(
        children: [controls],
      ),
      onEnterFullscreen: () async {
        _autoPlay(_, context);
      },
      onExitFullscreen: () async {
        _autoPlay(_, context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      top: false,
      child: Scaffold(
        backgroundColor: COLOR.black,
        body: GetBuilder<CommonVideoPlayerController>(
          builder: (vc) {
            if (!vc.playerInitialized) return const AvPlayerLoading();
            return Center(
              child: SizedBox(
                height: Get.height,
                child: _buildPlayer(vc),
              ),
            );
          },
        ),
      ),
    );
  }
}
