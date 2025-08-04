import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/m3u8_download/m3u8_download_notify_state.dart';
import 'package:yuseman_app/pages/player/controllers/video_play_controller.dart';

import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/popup/dialog/video_downloaded_dialog.dart';
import 'package:yuseman_app/components/popup/dialog/video_in_waiting_dialog.dart';
import 'package:yuseman_app/model/play/video_detail_model.dart';
import 'package:yuseman_app/utils/m3u8_download/m3u8_download_notify.dart';
import 'package:yuseman_app/utils/m3u8_download/m3u8_downloader_manager.dart';

class VideoProgressDownloadButton extends StatefulWidget {
  final VideoDetail detail;
  final VideoPlayController vc;
  const VideoProgressDownloadButton(
      {super.key, required this.detail, required this.vc});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<VideoProgressDownloadButton> {
  late ValueNotifier<M3u8DownloadNotify> _notifier;

  @override
  void initState() {
    _notifier = M3u8DownloadManager.getNotifierAlways(
      widget.detail.videoId ?? 0,
    );
    super.initState();
  }

  void _onTap() {
    if (widget.vc.currentVideo.canWatch == false) {
      final vc = widget.vc;
      final type = vc.currentVideo.reasonType;
      final ass = Get.find<UserService>().assets.gold ?? 0;
      final videoPrice = vc.currentVideo.price ?? 0;
      if (type == VideoReasonTypeValueEnum.NeedPay) {
        if (ass < videoPrice) {
          permissionToast(Get.context!,
              title: '余额不足!',
              desc: "完整版视频下载需要$videoPrice金币",
              info: "前往充值金币",
              okAction: () => Get.toWallet());
          return;
        }
        vc.buyAction();
        return;
      }
      permissionToast(Get.context!,
          desc: "完整版视频需要成为VIP会员才能下载", info: "前往VIP中心");
      return;
    }
    if (GetPlatform.isWeb) {
      SmartDialog.showToast("仅安卓版本支持,请下载安卓客户端!", alignment: Alignment.center);
      return;
    }
    //原生下载
    if (widget.detail.videoUrl!.isEmpty) return;
    final videoId = widget.detail.videoId!;
    final record = M3u8DownloadManager.getRecord(videoId);
    if (record != null) {
      if (record.isSuccess) {
        VideoDownloadedDialog(onConfirm: () => _registerDownload()).show();
        return;
      } else if (record.isWaiting) {
        VideoInWaitingDialog().show();
        return;
      } else {
        // 之前失败直接下载
      }
    }
    _registerDownload();
  }

  void _registerDownload() {
    final notifier = M3u8DownloadManager.registerByDetail(widget.detail);
    if (notifier != null) {
      setState(() {
        _notifier = notifier;
      });
      EasyToast.show('添加任务成功');
    } else {
      EasyToast.show('添加任务失败');
    }
  }

  Widget _buildDownload(bool isSound) {
    final textStyle = TextStyle(
        fontSize: 14.w,
        color: isSound ? COLOR.hexColor("#9f9f9f") : COLOR.black);
    return ValueListenableBuilder<M3u8DownloadNotify>(
      valueListenable: _notifier,
      builder: (context, _, __) {
        final value = _notifier.value;
        double progress = .0;
        String? text;
        if (value.state.isNone) {
          text = '下载';
        } else if (value.state.isWaiting) {
          text = '等待中';
        } else if (value.state.isDownloading) {
          progress = value.progress ?? 0;
        } else if (value.state.isSuccess) {
          text = '已下载';
        } else {
          text = '下载失败';
        }
        return Text(
          text ?? '${(progress * 100).toStringAsFixed(2)}%',
          style: textStyle,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSound = widget.vc.isSoundVideo;
    final imgName = isSound
        ? AppImagePath.player_download_sound
        : AppImagePath.player_download;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(imgName, width: 18.w, height: 18.w),
        SizedBox(width: 2.w),
        _buildDownload(isSound),
      ],
    ).onTap(_onTap);
  }
}
