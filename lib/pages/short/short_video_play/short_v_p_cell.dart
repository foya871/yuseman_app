/*
 * @Author: wangdazhuang
 * @Date: 2024-07-25 14:25:59
 * @LastEditTime: 2024-12-09 20:09:00
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/app/pages/short/short_video_play/short_v_p_cell.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/easy_button.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/theme/color.dart';
import '../../player/chewie/src/chewie_player.dart';
import '../../player/views/av_change_line_pop.dart';
import '../../player/views/av_comment_list.dart';
import 'short_video_player_controller.dart';

class ShortVPCell extends StatelessWidget {
  final int index;
  final ShortVideoPlayType? tag;
  ShortVPCell({super.key, required this.index, this.tag});

  final _safaAreaBottom = MediaQuery.of(Get.context!).padding.bottom +
      35.w +
      (kIsWeb || GetPlatform.isAndroid ? 25.w : 0);
  _buildRightBtn(String title, String icon, VoidCallback tap) {
    final _ = Get.find<ShortVideoPlayerController>(tag: tag);
    final isHideBtn = title == '显示' || title == '隐藏';
    return Visibility(
      visible: isHideBtn ? true : !_.hideAll,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(icon, width: 25.w, height: 25.w).marginBottom(2.w),
          if (title.isNotEmpty)
            Text(
              title,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
        ],
      ).onTap(tap).marginBottom(15.w),
    );
  }

  _buildPlayer(
    ShortVideoPlayerController _,
    Size size,
  ) {
    return SizedBox(
      width: size.width,
      height: size.height,
      child: AspectRatio(
        aspectRatio: _.chewieController!.aspectRatio!,
        child: Chewie(controller: _.chewieController!),
      ),
    );
  }

  ///权限按钮
  _buildPermissionButton(ShortVideoPlayerController _) {
    if (_.currentVideo!.canWatch == true) return const SizedBox.shrink();
    final video = _.currentVideo!;
    final isVIP = video.videoType == VideoTypeValueEnum.VIP;
    final price = video.priceText;
    final duration = Utils.secondsToTime(video.playTime ?? 0);
    final txt = isVIP ? 'VIP观看完整版 $duration' : '$price金币观看完整版  $duration';
    return EasyButton.child(
      Text(
        txt,
        style: kTextStyle(COLOR.white, fontsize: 13.w, weight: FontWeight.w600),
      ).paddingHorizontal(15.w),
      height: 30.w,
      borderRadius: BorderRadius.circular(15.w),
      backgroundColor: COLOR.hexColor("#ff813e"),
    ).marginBottom(8.w).onTap(_.showPermissionUIToast);
  }

  _buildVideoTitle(ShortVideoPlayerController _) {
    return Text(
      _.currentVideo?.title ?? '',
      textAlign: TextAlign.left,
      style: const TextStyle(
          color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
    ).marginBottom(5.w);
  }

  _buildVideoTags(ShortVideoPlayerController _) {
    if (_.currentVideo!.tagTitles!.isEmpty) return const SizedBox.shrink();
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: _.currentVideo!.tagTitles!
          .map(
            (e) => Text(
              '#$e',
              style: kTextStyle(COLOR.hexColor("#ffe585"),
                  fontsize: 15.w, weight: FontWeight.w500),
            ).marginRight(6.w).onTap(() {
              Get.toVideoTagDetail(
                tagsTitle: e,
                mark: _.currentVideo!.mark!,
                videoMark: _.currentVideo!.videoMark!,
              );
            }),
          )
          .toList(),
    ).marginBottom(10.w);
  }

  _buildLeftArea(ShortVideoPlayerController _) {
    return Positioned(
      bottom: _safaAreaBottom,
      left: 10.w,
      width: 305.w,
      child: Visibility(
        visible: !_.hideAll,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPermissionButton(_),
            _buildVideoTitle(_),
            _buildVideoTags(_),
          ],
        ),
      ),
    );
  }

  ///线路切换
  _chooseLineAction(ShortVideoPlayerController _) {
    Get.bottomSheet(
      AvChangeLinePop(
        items: _.lines,
        current: _.currentVideo!.cdnRes,
        tap: (line) {
          _.changeLine(line);
        },
      ),
    );
  }

  _buildRightArea(ShortVideoPlayerController _) {
    final line = _.currentVideo?.cdnRes?.line ?? '';
    return Positioned(
      right: 0,
      bottom: _safaAreaBottom,
      width: 60.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ///线路切换
          if (_.currentVideo?.cdnRes?.id != null)
            _buildRightBtn(
                line, AppImagePath.short_line, () => _chooseLineAction(_)),

          ///喜欢
          _buildRightBtn(
              Utils.numFmt(_.currentVideo!.fakeLikes ?? 0),
              _.currentVideo!.like!
                  ? AppImagePath.short_like_y
                  : AppImagePath.short_like,
              _.likeAction),

          /// 收藏
          _buildRightBtn(
              "${_.currentVideo!.fakeFavorites!}",
              _.currentVideo!.favorite!
                  ? AppImagePath.short_collect_y
                  : AppImagePath.short_collect,
              _.favoriteAction),

          ///评论
          _buildRightBtn(Utils.numFmt(_.currentVideo!.commentNum ?? 0),
              AppImagePath.short_comment, () {
            Get.bottomSheet(
              Container(
                width: double.infinity,
                height: 500.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15.w),
                    topRight: Radius.circular(15.w),
                  ),
                ),
                child: AvCommentList(
                    type: CommentTypeEnumValue.short,
                    videoId: _.currentVideo!.videoId),
              ),
            );
          }),
          _buildRightBtn("分享", AppImagePath.short_share, Get.toShare),
          _buildRightBtn(
            _.hideAll ? '显示' : '隐藏',
            _.hideAll ? AppImagePath.short_hide : AppImagePath.short_hide_y,
            () => _.updateHideAll(!_.hideAll),
          ),
        ],
      ),
    );
  }

  _buildMainArea(Size size, ShortVideoPlayerController _) {
    return Positioned.fill(
        child: _.currentIndex == index && _.chewieController != null
            ? _buildPlayer(_, size)
            : const SizedBox.shrink());
  }

  @override
  Widget build(BuildContext context) {
    final size = Get.size;
    final _ = Get.find<ShortVideoPlayerController>(tag: tag);
    if (_.currentVideo == null) return const SizedBox.shrink();
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          _buildMainArea(size, _),
          _buildLeftArea(_),
          _buildRightArea(_),
        ],
      ),
    );
  }
}
