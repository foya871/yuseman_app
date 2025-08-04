import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/utils/utils.dart';

import '../../../model/axis_cover.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../generate/app_image_path.dart';
import '../../assets/styles.dart';

import '../../utils/enum.dart';
import '../../utils/extension.dart';

import '../image_view.dart';
import 'video_duration_cell.dart';
import 'video_type_banner.dart';

enum _Layout { general, tile }

class VideoBaseCell extends StatelessWidget {
  static final sSmallWidth = 158.w;

  static final smallWidth = 168.w;
  static final smallImageHeight = 95.w;

  static final smallVerticalWidth = 168.w;
  static final smallVerticalImageHeight = 224.w; //瀑布流这里对不齐、把233改成224了

  static final tinyVerticalWidth = 108.w;
  static final tinyVerticalImageHeight = 151.w;

  static const bigWidth = double.infinity;
  static final bigImageHeight = 195.w;

  static const tileWidth = double.infinity;
  static final tileImageWidth = 168.w;
  static final tileImageHeight = 95.w;

  static final smallAutoWidth = 168.w;
  static const double? smallAutoImageHeight = null;

  final VideoBaseModel video;
  final double? titleFontSize;
  final int titleMaxLines;
  final BorderRadius? borderRadius;
  final double imageWidth;
  final double? imageHeight;
  final double? width;
  final CoverImgAxis coverAxis;
  final double shadowRowHeight;
  final ValueCallback<int>? onTap;
  final bool? isBuy; // 传入true将显示右上角未购买锁, 传入false将不显示videoType
  final _Layout _layout;
  final List<VideoBaseModel> Function()? videoListGetter;
  final bool? isBlack;
  final bool showTagCommentRow;
  final int? classifyId; // 如果传入，会影响标签详情的接口

  VideoBaseCell.sSmall(
    this.video, {
    super.key,
    this.onTap,
    this.videoListGetter,
    this.isBlack,
    this.showTagCommentRow = false,
    this.classifyId,
  })  : titleFontSize = Styles.fontSize.s,
        titleMaxLines = 1,
        borderRadius = Styles.borderRaidus.all(5.w),
        width = sSmallWidth,
        imageWidth = sSmallWidth,
        imageHeight = smallImageHeight,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 20.w,
        isBuy = null,
        _layout = _Layout.general;

  VideoBaseCell.small(
    this.video, {
    super.key,
    this.onTap,
    this.videoListGetter,
    this.isBlack,
    this.showTagCommentRow = false,
    this.classifyId,
  })  : titleFontSize = Styles.fontSize.s,
        titleMaxLines = 1,
        borderRadius = Styles.borderRaidus.all(5.w),
        width = smallWidth,
        imageWidth = smallWidth,
        imageHeight = smallImageHeight,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 38.w,
        isBuy = null,
        _layout = _Layout.general;

  VideoBaseCell.smallAuto(
    this.video, {
    super.key,
    this.onTap,
    this.videoListGetter,
    this.isBlack,
    this.showTagCommentRow = false,
    this.classifyId,
  })  : titleFontSize = Styles.fontSize.s,
        titleMaxLines = 1,
        borderRadius = Styles.borderRaidus.all(5.w),
        width = smallAutoWidth,
        imageWidth = smallAutoWidth,
        imageHeight = smallAutoImageHeight,
        coverAxis = CoverImgAxis.verticalFirst,
        shadowRowHeight = 38.w,
        isBuy = null,
        _layout = _Layout.general;

  VideoBaseCell.smallVertical(
    this.video, {
    super.key,
    this.isBuy,
    this.onTap,
    this.videoListGetter,
    this.isBlack,
    this.showTagCommentRow = false,
    this.classifyId,
  })  : titleFontSize = Styles.fontSize.s,
        titleMaxLines = 1,
        borderRadius = Styles.borderRaidus.all(5.w),
        width = smallVerticalWidth,
        imageWidth = smallVerticalWidth,
        imageHeight = smallVerticalImageHeight,
        coverAxis = CoverImgAxis.verticalFirst,
        shadowRowHeight = 38.w,
        _layout = _Layout.general;

  VideoBaseCell.tinyVertical(
    this.video, {
    super.key,
    this.isBuy,
    this.onTap,
    this.videoListGetter,
    this.isBlack,
    this.showTagCommentRow = false,
    this.classifyId,
  })  : titleFontSize = Styles.fontSize.s,
        titleMaxLines = 1,
        borderRadius = Styles.borderRaidus.all(5.w),
        width = tinyVerticalWidth,
        imageWidth = tinyVerticalWidth,
        imageHeight = tinyVerticalImageHeight,
        coverAxis = CoverImgAxis.verticalFirst,
        shadowRowHeight = 38.w,
        _layout = _Layout.general;

  VideoBaseCell.big(
    this.video, {
    super.key,
    this.videoListGetter,
    this.isBlack,
    this.showTagCommentRow = false,
    this.classifyId,
  })  : titleFontSize = 13.w,
        titleMaxLines = 1,
        borderRadius = BorderRadius.zero,
        width = bigWidth,
        imageWidth = bigWidth,
        imageHeight = bigImageHeight,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 38.w,
        onTap = null,
        isBuy = null,
        _layout = _Layout.general;

  // 一行一个 横版
  VideoBaseCell.tile(
    this.video, {
    super.key,
    this.isBuy,
    this.videoListGetter,
    this.isBlack,
    this.showTagCommentRow = false,
    this.classifyId,
  })  : titleFontSize = 15.w,
        titleMaxLines = 3,
        borderRadius = BorderRadius.zero,
        width = tileWidth,
        imageWidth = tileImageWidth,
        imageHeight = tileImageHeight,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 38.w,
        onTap = null,
        _layout = _Layout.tile;

  Widget _buildNotBuyLock() {
    return Image.asset(
      AppImagePath.blogger_collection_lock,
      width: 24.w,
      height: 21.w,
    );
  }

  Widget _buildVideoType() => VideoTypeBanner(
        videoType: video.videoType!,
        price: video.price,
      );

  Widget _buildDuration() => VideoDurationCell(playTime: video.playTime);

  Widget _buildCover() => ImageView(
        video.coverByAxis(coverAxis),
        width: imageWidth,
        height: imageHeight,
        fit: BoxFit.cover,
        borderRadius: borderRadius,
        axis: coverAxis,
      );

  Widget _buildTitle() {
    return SizedBox(
      width: width,
      child: Text(
        video.title ?? '',
        maxLines: titleMaxLines,
        style: TextStyle(
          fontSize: 13.w,
          overflow: TextOverflow.ellipsis,
          fontWeight: FontWeight.w400,
          color: isBlack == true ? COLOR.white : COLOR.black,
        ).copyWith(fontSize: titleFontSize),
      ),
    );
  }

  Widget _buildBottomRow() {
    return Container(
      decoration: BoxDecoration(
        image: Styles.gradient.gradientImage,
        borderRadius: Styles.borderRadius.bottom(5.w),
      ),
      height: shadowRowHeight,
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.w),
      alignment: Alignment.bottomCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Image.asset(
                AppImagePath.icon_play_count,
                width: 13.w,
                height: 12.5,
              ),
              SizedBox(width: 3.w),
              Text(
                Utils.numFmt(video.fakeWatchNum ?? 0),
                style: TextStyle(color: COLOR.white, fontSize: 12.w),
              )
            ],
          ),
          _buildDuration(),
        ],
      ),
    );
  }

  ////加了个自定义点击事件
  _tapAction() {
    if (onTap != null) {
      onTap!(video.videoId!);
      return;
    }
    if (video.isShort && videoListGetter != null) {
      final list = videoListGetter!.call();
      final shortList =
          list.where((e) => e.isShort).map((e) => e.videoId ?? 0).toList();
      final idx = shortList.indexWhere((e) => e == (video.videoId ?? 0));
      Get.toShortVideoPlay(
        shortList,
        idx: idx < 0 ? 0 : idx,
      );
    } else {
      Get.toPlayVideo(videoId: video.videoId!);
    }
  }

  Widget _buildTagAndCommentRow() {
    final tag = video.tagTitles?.firstOrNull;
    final tagWidget = tag?.isNotEmpty == true
        ? Container(
            decoration: BoxDecoration(
              color: COLOR.color_5c1bc2.withValues(alpha: 0.1),
              borderRadius: Styles.borderRadius.all(5.w),
            ),
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.w),
            alignment: Alignment.center,
            child: Text(
              tag!,
              style: TextStyle(color: COLOR.color_5c1bc2, fontSize: 12.w),
            ),
          ).onTap(
            () => Get.toVideoTagDetail(
              tagsTitle: tag,
              mark: ClassifyMarkEnum.shiPin,
              classifyId: classifyId,
            ),
          )
        : const SizedBox.shrink();
    final commentWidget = Row(
      spacing: 5.w,
      children: [
        Image.asset(
          AppImagePath.shi_pin_comment,
          width: 13.w,
          height: 13.w,
        ),
        Text(
          Utils.numFmt(video.commentNum ?? 0),
          style: TextStyle(color: COLOR.color_8e8e93, fontSize: 13.w),
        )
      ],
    );
    return Row(
      spacing: 10.w,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        tagWidget,
        commentWidget,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    //  右上角
    if (isBuy != null) {
      if (isBuy == false) {
        stack.add(Positioned(
          right: 0,
          top: 0,
          child: _buildNotBuyLock(),
        ));
      }
    } else {
      stack.add(Positioned(
        right: 0,
        top: 0,
        child: _buildVideoType(),
      ));
    }

    stack.add(Positioned.fill(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: _buildBottomRow(),
      ),
    ));

    if (_layout == _Layout.tile) {
      return SizedBox(
        width: width,
        height: imageHeight,
        child: Row(
          children: [
            Stack(children: stack).onTap(_tapAction),
            SizedBox(width: 10.w),
            Expanded(child: _buildTitle())
          ],
        ),
      );
    } else {
      return Container(
        width: width,
        decoration: BoxDecoration(borderRadius: borderRadius),
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(children: stack).onTap(_tapAction),
            SizedBox(height: 8.w),
            _buildTitle(),
            if (showTagCommentRow) _buildTagAndCommentRow().marginTop(3.w)
          ],
        ),
      );
    }
  }
}
