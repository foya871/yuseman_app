/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-03-17 17:08:51
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/video_play_page.dart
 */
import 'dart:async';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:yuseman_app/pages/player/views/av_pause_ad.dart';
import 'package:yuseman_app/pages/player/views/av_permission_box.dart';
import 'package:yuseman_app/pages/player/views/av_player_loading.dart';
import 'package:yuseman_app/pages/player/views/av_tabs.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/media_kit_custom_controls.dart' as custom;

class VideoPlayPage extends StatelessWidget {
  const VideoPlayPage({super.key});

  void _autoPlay(VideoPlayController _, BuildContext context) {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        _.player?.play();
        timer.cancel();
      },
    );
  }

  _buildPlayer(VideoPlayController _, BuildContext context) {
    final videoH = VideoPlayController.videoH;
    if (!_.playerInitialized) {
      return SizedBox(height: videoH, child: const AvPlayerLoading());
    }

    const themeData =
        MaterialVideoControlsThemeData(seekBarAlignment: Alignment.center);
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        pageContent: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );
    final key = Key('${_.currentVideo.videoId ?? 0}');
    return Container(
      width: Get.width,
      height: videoH,
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(color: COLOR.black),
      child: Stack(
        children: [
          if (!_.playerInitialized) const AvPlayerLoading(),
          Video(
            key: key,
            controller: _.playerVC!,
            controls: (__) => controls,
            onEnterFullscreen: () async {
              _autoPlay(_, context);
            },
            onExitFullscreen: () async {
              _autoPlay(_, context);
            },
          ),
          AvPauseAd(vc: _),
          AvPermissionBox(vc: _),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<VideoPlayController>();
    return SafeArea(
      bottom: false,
      child: VisibilityDetector(
        key: const Key('video-player'),
        onVisibilityChanged: (info) {
          if (info.visibleFraction == 0.0) {
            /// push了或者销毁了
            final isLive = Get.isRegistered<VideoPlayController>() ||
                Get.isPrepared<VideoPlayController>();
            if (isLive) {
              ///暂停
              Get.find<VideoPlayController>().player?.pause();
            }
          }
        },
        child: Scaffold(
          backgroundColor: Colors.black,
          body: GetBuilder<VideoPlayController>(
            init: _,
            id: VideoPlayController.playerControllerIdentifier,
            builder: (__) {
              final isFull = isFullscreen(context);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// 播放
                  _buildPlayer(_, context),

                  /// AvTabs
                  isFull
                      ? const SizedBox.shrink()
                      : Expanded(child: AvTabs(vc: _)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
