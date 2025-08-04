import 'dart:async';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:yuseman_app/pages/player/views/av_player_loading.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/play/cdn_model.dart';
import 'package:yuseman_app/model/play/video_detail_model.dart';
import 'package:yuseman_app/services/user_service.dart';
import '../../player/chewie/src/chewie_player.dart';
import 'short_v_p_controls.dart';

typedef ShortVideoPlayType = String;

abstract class ShortVideoPlayTypeValue {
  ///推荐
  static const ShortVideoPlayType recommend = 'recommend';

  ///普通
  static const ShortVideoPlayType common = 'common';
}

class ShortVideoPlayerController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final ShortVideoPlayType type;
  int _mark = 1;

  void setMark(int v) {
    _mark = v;
    onRefresh();
  }

  /// 默认普通模式
  ShortVideoPlayerController(this.type);

  final _pageSize = 50;
  List<int> videoIdList = <int>[];
  int currentIndex = 0;
  bool videoPaused = false;
  ChewieController? chewieController;
  VideoPlayerController? playerController;
  VideoDetail? currentVideo;
  List<CdnRsp> lines = [];

  ///web一开始静音以自动播放
  bool webMuted = true;
// 控制显示和隐藏的
  bool hideAll = false;

  PageController? pageController;

  bool _requesting = false;

  static double _videoRatio(VideoDetail v) {
    // 默认 16  / 9.0
    final w = v.width! == 0 ? Get.width : v.width!;
    final h = v.height! == 0 ? Get.height : v.height!;
    final asp = w / h;
    return asp;
  }

  ///更新
  void updateController() => update([type]);
  //播放或者暂停
  void playToggele() {
    if (chewieController == null || playerController == null) return;
    final player = playerController;
    final video = playerController!.value;
    if (video.isBuffering) return;
    if (video.isPlaying) {
      player!.pause();
      updateVideoPaused(true);
    } else {
      player!.play();
      updateVideoPaused(false);
    }
  }

  // // 取消静音
  // void unWebMuted() {
  //   if (playerController == null) return;
  //   if (!playerController!.value.isInitialized) return;
  //   final volume = playerController!.value.volume;
  //   if (volume != 1) {
  //     webMuted = false;
  //     playerController?.setVolume(1);
  //     updateController();
  //   }
  // }

  void _videoBuffering() {
    SmartDialog.showLoading(
        msg: '',
        animationBuilder: (_, __, ___) => const AvPlayerLoading(),
        alignment: Alignment.center,
        maskColor: Styles.color.transparent,
        onMask: _videoBufferDismiss);
  }

  void _videoBufferDismiss() {
    SmartDialog.dismiss();
  }

  Future changeIndex(int index) async {
    currentIndex = index;
    updateVideoPaused(false);
    updateHideAll(false);
    _pausePlayer();
    final resp =
        await Api.fetchShortVideoDetail(videoId: videoIdList[currentIndex]);
    if (resp != null) {
      currentVideo = resp;
      _videoBuffering();
      if (chewieController == null && chewieController == null) {
        _initPlayer(resp);
      } else {
        final oldChewie = chewieController;
        final oldPlayer = playerController;
        await oldChewie?.pause();
        await oldPlayer?.pause();
        oldPlayer?.removeListener(_playerAddListenerAction);
        chewieController = null;
        playerController = null;
        _initPlayer(resp);
      }
      updateController();
    }
  }

  void _pausePlayer() {
    chewieController?.pause();
    playerController?.pause();
    playerController?.removeListener(_playerAddListenerAction);
  }

  ///web播放器静音处理,否则不会自动播放
  void _initializedPlayerAndPlay() async {
    playerController?.initialize().then(
      (_) {
        _videoBufferDismiss();
        //web mute and play
        if (kIsWeb) {
          playerController?.setVolume(0);
          webMuted = true;
          updateController();
        }
        playerController?.play();
        playerController?.addListener(_playerAddListenerAction);
      },
    );
  }

  ///更新暂停操作
  void updateVideoPaused(bool v) {
    if (playerController == null) return;
    final video = playerController!.value;
    if (video.isInitialized && !video.isBuffering) {
      videoPaused = v;
      updateController();
    }
  }

  ///添加监听器
  void _playerAddListenerAction() {
    if (playerController == null) return;
    final video = playerController!.value;
    final current = video.position.inSeconds;
    final duration = video.duration.inSeconds;
    final end = duration - 1;
    if (duration > 0 && current > 0 && end > 0 && end == current) {
      if (currentVideo!.canWatch == false) {
        showPermissionUIToast();
        Timer(const Duration(milliseconds: 1500), () {
          playerController!.seekTo(const Duration(seconds: 0));
          playerController!.play();
        });
      }
    }
    // /// web上自动播放暂停 首次交互以取消静音
    // if (duration > 0 && current == 1 && kIsWeb && webMuted) {
    //   playerController?.pause();
    //   webMuted = false;
    // }
  }

  /// 缓冲组件
  static Widget Function(BuildContext)? bufferingBuilder =
      (_) => const AvPlayerLoading();

  ///错误组件
  static Widget Function(BuildContext, String)? errorBuilder = (_, msg) {
    SmartDialog.dismiss();
    return Center(
      child: Text(
        msg,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
    );
  };
  //// 占位图
  static Widget placeholderCover(VideoDetail sourceData) {
    return Center(
      child: Container(
        color: COLOR.black,
      ),
    );
  }

  /// 初始化播放器
  void _initPlayer(VideoDetail sourceData) {
    logger.d('播放地址>>>>>${sourceData.authPlayUrl.toString()}');
    playerController = VideoPlayerController.networkUrl(sourceData.authPlayUrl,
        formatHint: VideoFormat.hls);
    chewieController = ChewieController(
      videoPlayerController: playerController!,
      autoInitialize: false,
      controlsSafeAreaMinimum: EdgeInsets.fromLTRB(0, 0, 0, 20.w),
      autoPlay: false,
      showOptions: false,
      showControls: true,
      looping: true,
      allowFullScreen: false,
      allowPlaybackSpeedChanging: false,
      showControlsOnInitialize: false,
      playbackSpeeds: [],
      bufferingBuilder: ShortVideoPlayerController.bufferingBuilder,
      aspectRatio: _videoRatio(sourceData),
      placeholder: ShortVideoPlayerController.placeholderCover(sourceData),
      customControls: SpControls(tap: playToggele),
      errorBuilder: ShortVideoPlayerController.errorBuilder,
    );
    _initializedPlayerAndPlay();
    updateController();
  }

  void showPermissionUIToast() {
    final video = currentVideo!;
    final isVIP = video.videoType == VideoTypeValueEnum.VIP;
    final price = video.priceText;
    final txt = isVIP ? 'VIP观看完整版  ' : '$price金币观看完整版';
    final confirmTxt = isVIP ? '确定' : '购买';
    final desc = isVIP ? '请前往开通VIP' : '请购买';
    permissionToast(Get.context!,
        title: '温馨提示',
        info: txt,
        desc: desc,
        oktitle: confirmTxt,
        okAction: isVIP ? Get.toVip : buyAction);
  }

//显示与隐藏
  void updateHideAll(bool value) {
    hideAll = value;
    updateController();
  }

  /// 获取全部的线路
  Future getAllLines() async {
    final rsp = await Api.fetchCdnLines();
    if (rsp != null) {
      lines = rsp;
    }
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    if (resp.id == currentVideo?.cdnRes?.id) return;
    EasyToast.show('切换成功!');
    currentVideo!.cdnRes = resp;
    _initPlayer(currentVideo!);
    update([type]);
  }

  @override
  void onInit() {
    getAllLines();
    final _ = Get.arguments;
    if (_ != null && _ is List<int>) {
      videoIdList = _;
      final listIndex = Get.parameters['idx'];
      if (listIndex != null) {
        final currentIndex = int.parse(listIndex);
        pageController = PageController(initialPage: currentIndex);
        changeIndex(currentIndex);
      }
    } else {
      ///不是跳进来的
      pageController = PageController(initialPage: 0);
    }
    super.onInit();
  }

  @override
  void onClose() {
    destroy();
    super.onClose();
  }

  ///销毁 释放内存
  void destroy() {
    logger.d("destroy called,release memory!");
    playerController?.removeListener(_playerAddListenerAction);
    playerController?.pause();

    chewieController?.pause();

    playerController?.dispose();
    chewieController?.dispose();

    pageController?.dispose();
    chewieController = null;
    playerController = null;
  }

  /// 业务代码

  //喜欢
  Future likeAction() async {
    if (_requesting) return;
    _requesting = true;
    final isLike = currentVideo!.like ?? false;
    try {
      httpInstance.post(
        url: isLike ? 'video/cancelVideoLike' : 'video/likeVideo',
        body: {"videoId": currentVideo!.videoId!},
      );
      currentVideo!.like = !currentVideo!.like!;
      if (!isLike) {
        currentVideo!.fakeLikes = currentVideo!.fakeLikes! + 1;
      } else {
        currentVideo!.fakeLikes = currentVideo!.fakeLikes! - 1;
      }
      currentVideo!.like = !isLike;
      _requesting = false;
      updateController();
    } catch (_) {
      _requesting = false;
    }
  }

  //收藏
  Future favoriteAction() async {
    if (_requesting) return;
    _requesting = true;
    final isFavorite = currentVideo!.favorite ?? false;
    try {
      httpInstance.post(
        url: isFavorite ? 'video/cancelVideoFavorite' : 'video/favoriteVideo',
        body: {"videoId": currentVideo!.videoId!},
      );
      currentVideo!.favorite = !currentVideo!.favorite!;
      if (!isFavorite) {
        currentVideo!.fakeFavorites = currentVideo!.fakeFavorites! + 1;
      } else {
        currentVideo!.fakeFavorites = currentVideo!.fakeFavorites! - 1;
      }
      currentVideo!.favorite = !isFavorite;
      _requesting = false;
      updateController();
    } catch (_) {
      _requesting = false;
    }
  }

  ///金币余额不足
  void _balanceShort() {
    permissionToast(Get.context!,
        desc: '金币余额不足',
        info: '请前往充值',
        oktitle: '确定',
        okAction: () => Get.toWallet());
  }

  // 购买
  Future buyAction() async {
    final ass = Get.find<UserService>().assets.gold ?? 0;
    if (ass == 0) {
      _balanceShort();
      return;
    }
    final p = currentVideo!.price!;
    if (ass < p) {
      _balanceShort();
      return;
    }
    if (_requesting) return;
    _requesting = true;
    SmartDialog.showLoading(msg: "购买中...");
    final r = await Api.buyVideoAction(videoId: currentVideo!.videoId!);
    _requesting = false;
    SmartDialog.dismiss();
    if (r != null && r) {
      SmartDialog.showToast("购买成功!", alignment: Alignment.center);
      changeIndex(currentIndex);
      Get.find<UserService>().updateAPIAssetsInfo();
    }
  }

  Future<List<int>?> fetchRcommendVideoList(
      {required int page, required int pageSize, required int mark}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getRecommendVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          "mark": mark,
        },
      );
      if (resp is Map == false) {
        return null;
      }
      return List<int>.from(resp["data"]);
    } catch (e) {
      return null;
    }
  }

/////////////////////////////
  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final arr = await fetchRcommendVideoList(
      pageSize: _pageSize,
      page: page,
      mark: _mark,
    );
    if (arr == null || arr.isEmpty) {
      return IndicatorResult.none;
    }
    _setList(arr);
    incPage();
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final result = await fetchRcommendVideoList(
      pageSize: _pageSize,
      page: page,
      mark: _mark,
    );
    if (result == null) {
      return IndicatorResult.fail;
    }

    _addList(result);
    if (result.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  _setList(List<int> temp) {
    if (temp.isNotEmpty) {
      videoIdList.clear();
      videoIdList.addAll(temp);
      changeIndex(0);
    }
  }

  void _addList(List<int>? list) {
    if (null != list && list.isNotEmpty) {
      videoIdList.addAll(list);
      updateController();
    }
  }
}
