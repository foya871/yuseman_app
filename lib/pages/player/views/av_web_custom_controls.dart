/*
 * @Author: wangdazhuang
 * @Date: 2024-11-30 12:01:40
 * @LastEditTime: 2024-12-04 14:37:29
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/player/views/av_web_custom_controls.dart
 */
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:yuseman_app/utils/extension.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/theme/color.dart';
import '../chewie/chewie.dart';
import '../chewie/src/center_play_button.dart';
import '../chewie/src/center_seek_button.dart';
import '../chewie/src/helpers/utils.dart';
import '../chewie/src/notifiers/index.dart';
import '../controllers/video_play_controller.dart';
import 'av_player_loading.dart';
import 'av_web_progress_bar.dart';

class AvWebCustomControls extends StatefulWidget {
  final double? backButtomTopH;
  final VideoPlayController? vc;
  const AvWebCustomControls({
    this.showPlayButton = true,
    this.backButtomTopH = 20,
    this.vc,
    super.key,
  });

  final bool showPlayButton;

  @override
  State<StatefulWidget> createState() {
    return _AvWebCustomControlsState();
  }
}

class _AvWebCustomControlsState extends State<AvWebCustomControls>
    with SingleTickerProviderStateMixin {
  late PlayerNotifier notifier;
  late VideoPlayerValue _latestValue;
  double? _latestVolume;
  Timer? _hideTimer;
  Timer? _initTimer;
  Timer? _showAfterExpandCollapseTimer;
  Timer? _webAutoPlayTimer;

  bool _dragging = false;
  bool _displayTapped = false;
  bool _displayBufferingIndicator = false;
  final barHeight = 20 * 1.5;
  final gapLeftRight = 8.0;

  ///显示拖动的时间节点
  Duration currentDragingDuration = const Duration(seconds: 0);

  late VideoPlayerController controller;
  ChewieController? _chewieController;

  ChewieController get chewieController => _chewieController!;

  @override
  void initState() {
    super.initState();
    notifier = Provider.of<PlayerNotifier>(context, listen: false);
  }

  _buildBackButton(BuildContext context) {
    final isFull = chewieController.isFullScreen || Get.width > Get.width;
    final double topH = isFull
        ? MediaQuery.of(context).padding.top
        : widget.backButtomTopH ?? 20;
    return Positioned(
      left: 15,
      top: topH,
      child: const Icon(
        Icons.arrow_back,
        size: 25,
        color: COLOR.white,
      ).onTap(() {
        if (chewieController.isFullScreen) {
          chewieController.exitFullScreen();
          return;
        }
        Get.back();
      }),
    );
  }

  ///加载loading
  Widget _buildBufferingLoading(BuildContext context) {
    if (chewieController.bufferingBuilder != null) {
      return chewieController.bufferingBuilder!.call(context);
    }
    return const AvPlayerLoading();
  }

  @override
  Widget build(BuildContext context) {
    if (_latestValue.hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '播放出错,请点击重试按钮重重新加载!',
              style: kTextStyle(
                Colors.white,
              ),
            ),
            SizedBox(height: 15.w),
            EasyButton(
              '重试',
              backgroundColor: Colors.red,
              width: 112.w,
              height: 30.w,
              borderRadius: BorderRadius.circular(15.w),
              textStyle: kTextStyle(COLOR.white, fontsize: 15.w),
              onTap: () {
                final isFull = chewieController.isFullScreen;
                if (isFull) {
                  chewieController.exitFullScreen();
                  return;
                }
                final vc = Get.find<VideoPlayController>();
                vc.fetchVideoDetailById(vc.currentVideo.videoId ?? 0);
              },
            )
          ],
        ),
      );
      // return chewieController.errorBuilder?.call(
      //       context,
      //       chewieController.videoPlayerController.value.errorDescription!,
      //     ) ??
    }

    return MouseRegion(
      onHover: (_) {
        _cancelAndRestartTimer();
      },
      child: GestureDetector(
        onTap: () => _cancelAndRestartTimer(),
        child: AbsorbPointer(
          absorbing: notifier.hideStuff,
          child: Stack(
            children: [
              if (_displayBufferingIndicator)
                _buildBufferingLoading(context)
              else
                _buildHitArea(),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  SizedBox(
                    height: 18,
                    child: Visibility(
                      visible: _dragging,
                      child: Text(
                        formatDuration(currentDragingDuration),
                        style: kTextStyle(Colors.white, fontsize: 15),
                      ),
                    ),
                  ),
                  SizedBox(height: _chewieController!.isFullScreen ? 30 : 20),
                  _buildBottomBar(context),
                ],
              ),
              _buildBackButton(context),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _dispose();
    super.dispose();
  }

  void _dispose() {
    controller.removeListener(_updateState);
    _hideTimer?.cancel();
    _initTimer?.cancel();
    _showAfterExpandCollapseTimer?.cancel();
    _webAutoPlayTimer?.cancel();
  }

  @override
  void didChangeDependencies() {
    final oldController = _chewieController;
    _chewieController = ChewieController.of(context);
    controller = chewieController.videoPlayerController;

    if (oldController != chewieController) {
      _dispose();
      _initialize();
    }

    super.didChangeDependencies();
  }

  AnimatedOpacity _buildBottomBar(
    BuildContext context,
  ) {
    final iconColor = Theme.of(context).textTheme.labelLarge!.color;

    return AnimatedOpacity(
      opacity: notifier.hideStuff ? 0.0 : 1.0,
      duration: const Duration(milliseconds: 1500),
      child: SizedBox(
        height: barHeight,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  if (chewieController.allowMuting)
                    _buildMuteButton(controller),
                  if (chewieController.allowMuting)
                    SizedBox(width: gapLeftRight),
                  _buildCurrentPostion(iconColor),
                  SizedBox(width: gapLeftRight),
                  _buildProgressBar(),
                  SizedBox(width: gapLeftRight),
                  _buildDuration(iconColor),
                  SizedBox(width: gapLeftRight),
                  if (chewieController.allowFullScreen) _buildFullSreenButton(),
                ],
              ),
            ),
          ],
        ),
      )
          .paddingHorizontal(15)
          .paddingBottom(chewieController.isFullScreen ? 30 : 10),
    );
  }

  GestureDetector _buildMuteButton(
    VideoPlayerController controller,
  ) {
    return GestureDetector(
      onTap: () {
        _cancelAndRestartTimer();

        if (_latestValue.volume == 0) {
          controller.setVolume(_latestVolume ?? 0.5);
        } else {
          _latestVolume = controller.value.volume;
          controller.setVolume(0.0);
        }
      },
      child: AnimatedOpacity(
        opacity: notifier.hideStuff ? 0.0 : 1.0,
        duration: const Duration(milliseconds: 1500),
        child: ClipRect(
          child: Container(
            height: barHeight,
            padding: const EdgeInsets.only(
              left: 6.0,
            ),
            child: Icon(
              _latestValue.volume > 0 ? Icons.volume_up : Icons.volume_off,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  GestureDetector _buildFullSreenButton() {
    return GestureDetector(
      onTap: _tapFullScreenAction,
      child: AnimatedOpacity(
        opacity: notifier.hideStuff ? 0.0 : 1.0,
        duration: const Duration(milliseconds: 1500),
        child: SizedBox(
          height: 22,
          child: Center(
            child: Icon(
              chewieController.isFullScreen
                  ? Icons.fullscreen_exit
                  : Icons.fullscreen,
              color: Colors.white,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHitArea() {
    final bool isFinished = (_latestValue.position >= _latestValue.duration) &&
        _latestValue.duration.inSeconds > 0;
    final bool showPlayButton =
        widget.showPlayButton && !_dragging && !notifier.hideStuff;

    return GestureDetector(
      onTap: () {
        if (_latestValue.isPlaying) {
          if (_displayTapped) {
            setState(() {
              notifier.hideStuff = true;
            });
          } else {
            _cancelAndRestartTimer();
          }
        } else {
          _playPause();

          setState(() {
            notifier.hideStuff = true;
          });
        }
      },
      child: Container(
        alignment: Alignment.center,
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!isFinished && !chewieController.isLive)
              CenterSeekButton(
                iconData: Icons.replay_10_sharp,
                backgroundColor: Colors.black54,
                iconColor: Colors.white,
                show: showPlayButton,
                fadeDuration: chewieController.materialSeekButtonFadeDuration,
                iconSize: 32,
                onPressed: _seekBackward,
              ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              child: CenterPlayButton(
                backgroundColor: Colors.black54,
                iconColor: Colors.white,
                isFinished: isFinished,
                isPlaying: controller.value.isPlaying,
                show: showPlayButton,
                onPressed: _playPause,
              ),
            ),
            if (!isFinished && !chewieController.isLive)
              CenterSeekButton(
                iconData: Icons.forward_10_sharp,
                backgroundColor: Colors.black54,
                iconColor: Colors.white,
                show: showPlayButton,
                fadeDuration: chewieController.materialSeekButtonFadeDuration,
                iconSize: 32,
                onPressed: _seekForward,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentPostion(Color? iconColor) {
    final position = _latestValue.position;
    return Text(
      '${formatDuration(_dragging ? currentDragingDuration : position)} ',
      style: const TextStyle(
        fontSize: 14.0,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildDuration(Color? iconColor) {
    final duration = _latestValue.duration;
    return Text(
      '${formatDuration(duration)} ',
      style: const TextStyle(
        fontSize: 14.0,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  void _cancelAndRestartTimer() {
    _hideTimer?.cancel();
    _startHideTimer();

    setState(() {
      notifier.hideStuff = false;
      _displayTapped = true;
    });
  }

  Future<void> _initialize() async {
    controller.addListener(_updateState);

    _updateState();

    if (controller.value.isPlaying || chewieController.autoPlay) {
      _startHideTimer();
    }

    if (chewieController.showControlsOnInitialize) {
      _initTimer = Timer(const Duration(milliseconds: 200), () {
        setState(() {
          notifier.hideStuff = false;
        });
      });
    }
  }

  void _tapFullScreenAction() {
    setState(() {
      notifier.hideStuff = true;
      chewieController.toggleFullScreen();
      _showAfterExpandCollapseTimer =
          Timer(const Duration(milliseconds: 300), () {
        setState(() {
          _cancelAndRestartTimer();
        });
      });
    });

    if (chewieController.isFullScreen && kIsWeb) {
      SmartDialog.show(
          builder: (context) => const AvPlayerLoading(),
          alignment: Alignment.center);
      Timer(const Duration(milliseconds: 3000), () {
        SmartDialog.dismiss();
        chewieController.videoPlayerController.play();
      });
    }
  }

  void _playPause() {
    final bool isFinished = (_latestValue.position >= _latestValue.duration) &&
        _latestValue.duration.inSeconds > 0;

    setState(() {
      if (controller.value.isPlaying) {
        notifier.hideStuff = false;
        _hideTimer?.cancel();
        controller.pause();
      } else {
        _cancelAndRestartTimer();

        if (!controller.value.isInitialized) {
          controller.initialize().then((_) {
            controller.play();
          });
        } else {
          if (isFinished) {
            controller.seekTo(Duration.zero);
          }
          controller.play();
        }
      }
    });
  }

  void _seekRelative(Duration relativeSeek) {
    _cancelAndRestartTimer();
    final position = _latestValue.position + relativeSeek;
    final duration = _latestValue.duration;

    if (position < Duration.zero) {
      controller.seekTo(Duration.zero);
    } else if (position > duration) {
      controller.seekTo(duration);
    } else {
      controller.seekTo(position);
    }
  }

  void _seekBackward() {
    _seekRelative(
      const Duration(
        seconds: -10,
      ),
    );
  }

  void _seekForward() {
    _seekRelative(
      const Duration(
        seconds: 10,
      ),
    );
  }

  void _startHideTimer() {
    final hideControlsTimer = chewieController.hideControlsTimer.isNegative
        ? ChewieController.defaultHideControlsTimer
        : chewieController.hideControlsTimer;
    _hideTimer = Timer(hideControlsTimer, () {
      setState(() {
        notifier.hideStuff = true;
      });
    });
  }

  void _updateState() {
    if (!mounted) return;
    _displayBufferingIndicator = controller.value.isBuffering || _dragging;
    setState(() {
      _latestValue = controller.value;
    });
  }

  Widget _buildProgressBar() {
    return Expanded(
      child: AvWebProgressBar(
        controller,
        height: 3,
        handleHeight: 6,
        barHeight: 3,
        onDragStart: () {
          setState(() {
            _dragging = true;
          });

          _hideTimer?.cancel();
        },
        onDragUpdate: (duration) {
          logger.d('current postion >>>>$duration');
          setState(() {
            currentDragingDuration = duration;
          });
          _hideTimer?.cancel();
        },
        onDragEnd: () {
          setState(() {
            _dragging = false;
          });

          _startHideTimer();
        },
        colors: chewieController.materialProgressColors ??
            ChewieProgressColors(
              playedColor: COLOR.hexColor("#F40302"),
              handleColor: COLOR.hexColor("#F40302"),
              bufferedColor: Colors.white38,
              backgroundColor: Colors.white24,
            ),
        draggableProgressBar: chewieController.draggableProgressBar,
      ),
    );
  }
}
