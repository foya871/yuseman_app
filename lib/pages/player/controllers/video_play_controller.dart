/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditTime: 2025-07-29 11:43:10
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /yuseman_app/lib/pages/player/controllers/video_play_controller.dart
 */

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:yuseman_app/pages/mine/membership_center/membership_center_page.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/components/announcement/announcement.dart';
import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/env/environment_service.dart';
import 'package:yuseman_app/model/advertisements/ad_resp_model.dart';
import 'package:yuseman_app/model/play/cdn_model.dart';
import 'package:yuseman_app/model/play/video_detail_model.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/diolog/loading/loading_view.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/initAdvertisementInfo.dart';
import 'package:yuseman_app/pages/mine/membership_center/membership_center_page_controller.dart';

class VideoPlayController extends GetxController
    with GetSingleTickerProviderStateMixin, StateMixin {
  static bool get isFull => Get.width > Get.height;
  static double get aspRatio => isFull ? Get.width / Get.height : 375 / 240.0;
  static double get videoH => isFull ? Get.height : Get.width / aspRatio;
  static const double permissionH = 0;
  static const playerControllerIdentifier = 'VideoPlayController';

  void _updateController() =>
      update([VideoPlayController.playerControllerIdentifier]);

  TabController? tabController;

  /// 是否是有声漫
  bool isSoundVideo = false;
  bool playerInitialized = false;
  bool showPauseAd = false;

  VideoDetail currentVideo = VideoDetail.fromJson({});
  List<VideoBaseModel> guessLikeItems = [];
  List<AdvertisementInfos> ads = [];
  List<CdnRsp> lines = [];
  final localUser = Get.find<UserService>();
  AdvertisementInfos? pauseAd;
  bool showPermissionUI = false;

  VideoController? playerVC;
  Player? player;

  Duration _currentPos = Duration.zero;
  StreamSubscription<Duration>? _currentPosSubs;
  StreamSubscription<bool>? _completePosSubs;
  StreamSubscription<bool>? _playingSubs;

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    showAllEntranceAds(
      justBullet: true,
      dismissAction: () {
        final videoId = int.tryParse(Get.parameters['id'] ?? '') ?? 0;
        assert(videoId != 0, 'video id cannot be null or zero value');
        ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.DETAILS_PAGE);
        localUser.updateAPIAssetsInfo();
        fetchVideoDetailById(videoId, initStatus: true);
        _fetchAllLines();
      },
    );
    super.onInit();
  }

  //切换播放源
  fetchVideoDetailById(int videoId, {bool? initStatus = false}) async {
    VideoDetail? resp;
    change(null, status: RxStatus.loading());
    if (initStatus == true) {
      resp = await Api.fetchVideoById(videoId: videoId);
    } else {
      resp = await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            final video = await Api.fetchVideoById(videoId: videoId);
            return video;
          });
    }
    if (resp == null) {
      EasyToast.show('视频信息未找到，请返回重试!');
      change(null, status: RxStatus.error());
      return;
    }
    change(null, status: RxStatus.success());
    isSoundVideo = resp.mark == 3;
    currentVideo = resp;
    changePlayPath(currentVideo.authPlayUrl.toString());
    _fetchGuessLikeList(videoId, mark: resp.mark ?? 1);
  }

  _resetPlayerbeforeStart() {
    showPauseAd = false;
    _startPlay = false;
    updateshowPermissionUI(false);
    _currentPos = Duration.zero;
    playerInitialized = false;
  }

  void _playerReady() {
    playerInitialized = true;
    _updateController();
  }

  ///更换播放源
  Future<void> changePlayPath(String videoURL) async {
    _resetPlayerbeforeStart();
    if (player == null) {
      _initPlayerController(videoURL);
    } else {
      await _reporthistory();
      await player?.pause();
      await player?.stop();
      await player?.open(Media(videoURL));
      _playerReady();
    }
  }

  ///初始化播放器
  _initPlayerController(String videoURL) {
    logger.d("playPath:>>>>$videoURL");
    pauseAd = initWeightAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () => _playerReady(),
    );
    player = Player(configuration: config);
    playerVC = VideoController(player!,
        configuration: VideoControllerConfiguration(
          enableHardwareAcceleration: !GetPlatform.isAndroid,
        ));
    player!.open(Media(videoURL));
    _addVideoListeners();
  }

  var _startPlay = false;

  ///添加监听器
  void _addVideoListeners() {
    ///当前进度信息
    _currentPosSubs = player!.stream.position.listen((event) {
      _currentPos = event;
      if (!kIsWeb && !_startPlay && event.inMilliseconds > 500) {
        _startPlay = true;
        player?.seek(Duration.zero).then((_) {
          player?.play();
        });
      }
    });

    ///是否正在播放
    _playingSubs = player!.stream.playing.listen((event) {
      if (_currentPos != Duration.zero) {
        if (event) {
          ///正在播放
          if (showPauseAd) {
            showPauseAd = false;
            _updateController();
          }
        } else {
          ///暂停了
          if (!showPauseAd) {
            showPauseAd = true;
            _updateController();
          }
        }
      }
    });

    ///播放完成
    _completePosSubs = player!.stream.completed.listen((event) {
      if (event) {
        player!.seek(Duration.zero).then((_) {
          player!.play();
        });
        if (currentVideo.canWatch == false) {
          ///弹权限弹框
          final isPay =
              currentVideo.reasonType == VideoReasonTypeValueEnum.NeedPay;
          if (isPay) {
            ///购买权限
            updateshowPermissionUI(true);
          } else {
            ///VIP或者无次数权限
            if (Get.isBottomSheetOpen == false) {
              // Get.lazyPut(() => MembershipCenterPageController());
              Get.put(MembershipCenterPageController());
              Get.bottomSheet(
                SizedBox(
                  width: Get.width,
                  height: Get.height - 150.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                          height: 22.w,
                          alignment: Alignment.topRight,
                          color: Colors.transparent,
                          child: Image.asset(
                                  AppImagePath.home_wish_dialog_close,
                                  width: 22.w,
                                  height: 22.w)
                              .onTap(() => Get.back())),
                      10.verticalSpaceFromWidth,
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15.w)),
                          child: Column(
                            children: [
                              15.verticalSpaceFromWidth,
                              SizedBox(
                                width: 250.w,
                                child: Text('完整版视频需成为VIP会员才能观看！请选择会员类型',
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    style: kTextStyle(Colors.black,
                                        fontsize: 15.w,
                                        weight: FontWeight.bold)),
                              ),
                              15.verticalSpaceFromWidth,
                              const Expanded(
                                  child:
                                      MembershipCenterPage(hideAppBar: false))
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
              );
            }
          }
        }
      }
    });
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    currentVideo.cdnRes = resp;
    changePlayPath(Environment.buildAuthPlayUrlString(
        videoUrl: currentVideo.videoUrl,
        authKey: currentVideo.authKey,
        id: resp.id));
  }

  ///隐藏暂停按钮
  void hidePausedAd() {
    showPauseAd = false;
    _updateController();
  }

  ///是否显示权限view
  void updateshowPermissionUI(bool value) {
    showPermissionUI = value;
    _updateController();
  }

  ///卸载监听器
  void _unloadSubscriptions() {
    _currentPosSubs?.cancel();
    _playingSubs?.cancel();
    _completePosSubs?.cancel();
  }

  @override
  void onClose() {
    _unloadSubscriptions();
    _reporthistory();
    player?.dispose();
    tabController?.dispose();
    super.onClose();
  }

  ///猜你喜欢
  ///标识：1-视频 2-动漫 3-有声漫
  Future _fetchGuessLikeList(int videoId, {required int mark}) async {
    final items =
        await Api.fetchGuessLikeVideoList(videoId: videoId, mark: mark);
    if (items != null) {
      guessLikeItems = items;
      _updateController();
    }
  }

  //收藏合集
  likeCollection() async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = await Api.likeCollection(
              collectionId: currentVideo.collectionId!,
              isLike: !currentVideo.favoriteCollection);
          return result;
        });
    if (result) {
      currentVideo.favoriteCollection = !currentVideo.favoriteCollection;
      _updateController();
    }
  }

  ///收藏视频
  collectAction() async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = await Api.favoriteVideoAction(
              videoId: currentVideo.videoId!, isLike: !currentVideo.favorite!);
          return result;
        });
    if (result) {
      currentVideo.favorite = !currentVideo.favorite!;
      _updateController();
    }
  }

  /// 购买
  buyAction() async {
    if (localUser.assets.gold! < currentVideo.price!) {
      permissionToast(Get.context!,
          desc: '金币余额不足',
          info: '请前往充值',
          oktitle: '确定',
          okAction: () => Get.toWallet());
      return;
    }
    final sucess = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = await Api.buyVideo(videoId: currentVideo.videoId!);
          return result;
        });

    if (sucess) {
      currentVideo.canWatch = true;
      SmartDialog.showToast("购买成功!", alignment: Alignment.center);
      updateshowPermissionUI(false);
      fetchVideoDetailById(currentVideo.videoId!);
      localUser.updateAPIAssetsInfo();
    }
  }

  /// 获取全部的线路
  _fetchAllLines() async {
    final rsp = await Api.fetchCdnLines();
    if (rsp != null) {
      lines = rsp;
    }
  }

  ///观影劵购买
  buyVideoWithCoupon() async {
    final videoId = currentVideo.videoId!;
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final result = await Api.buyVideoWithGoldNumber(videoId: videoId);
          return result;
        });

    if (resp != null) {
      final correct = resp.canWatch == true &&
          resp.authKey!.isNotEmpty &&
          resp.videoUrl!.isNotEmpty;
      if (correct) {
        EasyToast.show("购买成功！");
        currentVideo.authKey = resp.authKey!;
        currentVideo.canWatch = true;
        currentVideo.videoUrl = resp.videoUrl;
        updateshowPermissionUI(false);

        /// 重新播放
        changePlayPath(currentVideo.authPlayUrl.toString());
      }
    }
  }

  ///上报观影记录
  _reporthistory() async {
    if (player == null) return;
    if (!playerInitialized) return;
    if (currentVideo.canWatch == false) return;
    final currentSeconds = _currentPos.inSeconds;
    if (currentSeconds > 5) {
      //上报
      await Api.uploadWatchRc(
          duration: currentVideo.playTime ?? 0,
          lookType: _lookType(),
          videoId: currentVideo.videoId ?? 0,
          progress: currentSeconds);
    }
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = currentVideo.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }
}
