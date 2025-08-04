import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/model/community/community_video_model.dart';

class CommunityPictureCell extends StatefulWidget {
  const CommunityPictureCell({
    super.key,
    required this.data,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  final CommunityModel data;
  final int width;
  final int height;
  final BorderRadius? borderRadius;

  @override
  State createState() => _CommunityPictureCellState();
}

class _CommunityPictureCellState extends State<CommunityPictureCell> {
  late List<String> images = [];
  late bool hasVideo = false;
  late String playTime = '00:00:00';
  var videoBean = CommunityVideoModel.fromJson({});

  void setPicture() {
    images = widget.data.images ?? [];
    if (widget.data.video != null) {
      videoBean = widget.data.video!;
      String image = videoBean.coverImg ?? '';
      if (!images.contains(image)) {
        images.add(videoBean.coverImg ?? '');
      }
      hasVideo = true;
      playTime = Utils.secondsToTime(videoBean.playTime ?? 0);
    }

    if (images.length > 9) {
      images = images.sublist(0, 9);
    }
  }

  @override
  void initState() {
    super.initState();
    setPicture();
  }

  @override
  Widget build(BuildContext context) {
    return images.isNotEmpty
        ? images.length == 1
            ? Stack(
                children: <Widget>[
                  ImageView(
                    images[0] ?? '',
                    width: widget.data.showType == 1 ? 345.w : 200.w,
                    height: widget.data.showType == 1 ? 194.w : 272.w,
                    borderRadius: widget.borderRadius ?? BorderRadius.zero,
                  ),
                  hasVideo == true
                      ? Positioned(
                          top: 0,
                          left: 0,
                          bottom: 0,
                          right: 0,
                          child: Center(
                            child: Image.asset(
                              AppImagePath.community_video_play,
                              width: 40.w,
                              height: 40.w,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                  hasVideo == true
                      ? Positioned(
                          left: 0,
                          bottom: 0,
                          right: 0,
                          child: Image.asset(
                            AppImagePath.community_shadow,
                          ),
                        )
                      : const SizedBox.shrink(),
                  hasVideo == true
                      ? Positioned(
                          bottom: 0,
                          right: 0,
                          child: Text(
                            playTime,
                            style: TextStyle(
                              fontSize: 12.w,
                              color: COLOR.white,
                            ),
                          ).marginOnly(right: 5.w, bottom: 5.w),
                        )
                      : const SizedBox.shrink(),
                  widget.data.dynamicMark == 2
                      ? Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            height: 20.w,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    AppImagePath.community_gold_shadow),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Row(
                              children: <Widget>[
                                Image.asset(
                                  AppImagePath.community_gold,
                                  width: 12.w,
                                  height: 12.w,
                                ),
                                Text(
                                  '${widget.data.price?.toInt()}',
                                  style: TextStyle(
                                    fontSize: 12.w,
                                    color: COLOR.color_fbe945,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ).marginOnly(left: 3.w),
                              ],
                            ).marginOnly(left: 3.w, right: 5.w),
                          ))
                      : const SizedBox.shrink(),
                ],
              )
            : Wrap(
                spacing: 5.w,
                runSpacing: 5.w,
                children: images.asMap().entries.map((e) {
                  return e.key == images.length - 1
                      ? Stack(
                          children: <Widget>[
                            ImageView(
                              e.value,
                              width: widget.width.w,
                              height: widget.width.w,
                              borderRadius:
                                  widget.borderRadius ?? BorderRadius.zero,
                            ),
                            hasVideo == true
                                ? Positioned(
                                    top: 0,
                                    left: 0,
                                    bottom: 0,
                                    right: 0,
                                    child: Center(
                                      child: Image.asset(
                                        AppImagePath.community_video_play,
                                        width: 40.w,
                                        height: 40.w,
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            hasVideo == true
                                ? Positioned(
                                    left: 0,
                                    bottom: -12,
                                    right: 0,
                                    child: Image.asset(
                                      AppImagePath.community_shadow,
                                      width: double.infinity,
                                      height: 38.w,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            hasVideo == true
                                ? Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Text(
                                      playTime,
                                      style: TextStyle(
                                        fontSize: 12.w,
                                        color: COLOR.white,
                                      ),
                                    ).marginOnly(right: 5.w, bottom: 5.w),
                                  )
                                : const SizedBox.shrink(),
                            widget.data.dynamicMark == 2
                                ? Positioned(
                                    top: 0,
                                    right: 0,
                                    child: Container(
                                      height: 20.w,
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(AppImagePath
                                              .community_gold_shadow),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Row(
                                        children: <Widget>[
                                          Image.asset(
                                            AppImagePath.community_gold,
                                            width: 12.w,
                                            height: 12.w,
                                          ),
                                          Text(
                                            '${widget.data.price?.toInt()}',
                                            style: TextStyle(
                                              fontSize: 12.w,
                                              color: COLOR.color_fbe945,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ).marginOnly(left: 3.w),
                                        ],
                                      ).marginOnly(left: 3.w, right: 5.w),
                                    ))
                                : const SizedBox.shrink(),
                          ],
                        )
                      : ImageView(
                          e.value,
                          width: widget.width.w,
                          height: widget.width.w,
                          borderRadius:
                              widget.borderRadius ?? BorderRadius.zero,
                        );
                }).toList())
        : const SizedBox.shrink();
  }
}
