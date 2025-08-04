/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 19:48:43
 * @LastEditTime: 2024-12-02 19:29:35
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_web_progress_bar.dart
 */
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'package:yuseman_app/utils/enum.dart';
import '../chewie/chewie.dart';
import 'av_custom_video_progress_bar.dart';

class AvWebProgressBar extends StatelessWidget {
  AvWebProgressBar(
    this.controller, {
    this.height = kToolbarHeight,
    this.barHeight = 10,
    this.handleHeight = 6,
    ChewieProgressColors? colors,
    this.onDragEnd,
    this.onDragStart,
    this.onDragUpdate,
    super.key,
    this.draggableProgressBar = true,
  }) : colors = colors ?? ChewieProgressColors();

  final double height;
  final double barHeight;
  final double handleHeight;
  final VideoPlayerController controller;
  final ChewieProgressColors colors;
  final Function()? onDragStart;
  final Function()? onDragEnd;
  final ValueCallback<Duration>? onDragUpdate;
  final bool draggableProgressBar;

  @override
  Widget build(BuildContext context) {
    return AvCustomVideoProgressBar(
      controller,
      barHeight: barHeight,
      handleHeight: handleHeight,
      drawShadow: true,
      colors: colors,
      onDragEnd: onDragEnd,
      onDragStart: onDragStart,
      onDragUpdate: onDragUpdate,
      draggableProgressBar: draggableProgressBar,
    );
  }
}
