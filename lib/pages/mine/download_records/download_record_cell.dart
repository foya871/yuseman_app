/*
 * @Author: wangdazhuang
 * @Date: 2024-11-08 20:45:48
 * @LastEditTime: 2024-11-28 09:31:36
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/mine/download_records/download_record_cell.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/m3u8_download/m3u8_download_notify_state.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/logger.dart';
import 'package:yuseman_app/utils/m3u8_download/local_server.dart';
import 'package:yuseman_app/utils/m3u8_download/m3u8_download_record.dart';
import 'package:yuseman_app/utils/m3u8_download/m3u8_downloader_manager.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/theme/color.dart';

class DownloadRecordCell extends StatelessWidget {
  final M3u8DownloadRecord record;
  final double? height;

  DownloadRecordCell({super.key, required this.record, double? height})
      : height = 105.w;

  Widget _buildCover() => Positioned.fill(
        child: ImageView(
          record.cover,
          width: 188.w,
          height: height,
          fit: BoxFit.fill,
        ),
      );

  TextStyle _smallTxtStyle() =>
      TextStyle(color: COLOR.hexColor("#343636"), fontSize: 11.w);

  Widget _buildPlayTime() => Text(
        Utils.secondsToTime(record.playTime ?? 0),
        style: _smallTxtStyle(),
      );

  Widget _buildWatchTime() => Text(
        '${Utils.numFmtCh(record.playTime ?? 0)}人看过',
        style: _smallTxtStyle(),
      );

  Widget _buildLeading() => SizedBox(
        height: height,
        width: 188.w,
        child: Stack(
          children: [
            _buildCover(),
            _buildMask(),
          ],
        ),
      );

  _buildDownloadStatus() {
    if (record.isError) {
      return '下载失败';
    }
    if (record.isSuccess) {
      return '下载成功';
    }
    if (record.isCancel) {
      return '已取消';
    }
    return '下载中';
  }

  Widget _buildMask() {
    return Positioned.fill(
        child: Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.black.withOpacity(0.5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            AppImagePath.mine_downloading,
            width: 30.w,
            height: 30.w,
          ),
          SizedBox(height: 5.w),
          Text(_buildDownloadStatus(),
              style: kTextStyle(COLOR.white, fontsize: 12.w)),
          SizedBox(height: 5.w),
          _buildProgress(),
        ],
      ),
    ));
  }

  Widget _buildTitle() => Text(
        record.title ?? '',
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 15.w,
          fontWeight: FontWeight.bold,
        ),
      );

  Widget _buildProgressIndicator(double? value, {String? tips}) {
    String progress = '';
    if (value != null) {
      progress = '${(value * 100).toStringAsFixed(2)}%';
    }
    return SizedBox(
      width: 120.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6.w),
        child: Stack(
          children: [
            LinearProgressIndicator(
              backgroundColor: Colors.white.withOpacity(0.5),
              color: COLOR.hexColor("#f75159"),
              minHeight: 12.w,
              value: value,
            ),
            Positioned.fill(
                child: Center(
              child: Text(
                tips ?? progress,
                style: TextStyle(
                  color: Styles.color.whiteText,
                  fontSize: Styles.fontSize.xxs,
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget _buildProgressSuccess() => _buildProgressIndicator(1.0);
  Widget _buildProgressWaiting() => _buildProgressIndicator(0.0, tips: '等待中');
  Widget _buildProgressFail() => _buildProgressIndicator(0.0, tips: '下载失败');

  Widget _buildProgress() {
    if (record.isError) {
      return _buildProgressFail();
    } else if (record.isSuccess) {
      return _buildProgressSuccess();
    }
    final notifier = M3u8DownloadManager.getNotifier(record.videoId);
    if (notifier == null) {
      logger.d('video download not registered');
      return const SizedBox.shrink();
    }
    return ValueListenableBuilder(
        valueListenable: notifier,
        builder: (context, value, _) {
          if (value.state.isNone) {
            // 不会到这里
            assert(false, 'state none in download page');
            return const SizedBox.shrink();
          } else if (value.state.isWaiting) {
            return _buildProgressWaiting();
          } else if (value.state.isDownloading) {
            return _buildProgressIndicator(value.progress);
          } else if (value.state.isSuccess) {
            return _buildProgressSuccess();
          } else {
            return _buildProgressFail();
          }
        });
  }

  Widget _buildTrailing() => Expanded(
        child: SizedBox(
          height: height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitle(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: [
                  _buildPlayTime(),
                  _buildWatchTime(),
                ],
              )
            ],
          ).paddingVertical(7.w),
        ).marginLeft(8.w),
      );

  void _tap() {
    if (record.isSuccess) {
      final url = LocalServer.remoteM3u82Local(videoId: record.videoId);
      Get.toComonVideoPlay(
        url: url,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _buildLeading(),
          _buildTrailing(),
        ],
      ).onOpaqueTap(_tap),
    );
  }
}
