import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:get/get.dart';

class CommunityBottomCell extends StatefulWidget {
  const CommunityBottomCell({
    super.key,
    required this.data,
  });

  final CommunityModel data;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  late List<String> topics = [];

  void setTopics() {
    topics = widget.data.topics ?? [];

    if (topics.length > 2) {
      topics = topics.sublist(0, 2);
    }
    for (int i = 0; i < topics.length; i++) {
      // String topic =
      //     topics[i].length > 4 ? topics[i].substring(0, 4) : topics[i];
      String topic = topics[i];
      topics[i] = topic;
    }
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.data.fakeLikes = (widget.data.fakeLikes! - 1);
        } else {
          widget.data.fakeLikes = (widget.data.fakeLikes! + 1);
        }
        widget.data.isLike = !isLike;
      });
    }
  }

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final resp = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    if (resp) {
      setState(() {
        if (isFavorite == true) {
          widget.data.realFavorites = (widget.data.realFavorites! - 1);
        } else {
          widget.data.realFavorites = (widget.data.realFavorites! + 1);
        }
        widget.data.isFavorite = !isFavorite;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    setTopics();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_watch,
                  width: 18.w,
                  height: 15.w,
                ),
                Text(
                  '${widget.data.fakeWatchTimes ?? 0}',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 13.w,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ),
            Row(
              children: <Widget>[
                Image.asset(
                  widget.data.isLike == true
                      ? AppImagePath.community_praise_selected
                      : AppImagePath.community_praise_unselected,
                  width: 15.w,
                  height: 15.w,
                ),
                Text(
                  '${widget.data.fakeLikes ?? 0}',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 13.sp,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ).marginOnly(left: 30.w).onOpaqueTap(() {
              communityPraise(
                  widget.data.dynamicId ?? 0, widget.data.isLike ?? false);
            }),
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_comment,
                  width: 15.w,
                  height: 15.w,
                ),
                Text(
                  '${widget.data.commentNum ?? 0}',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 13.w,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ).marginOnly(left: 30.w),
          ],
        ),
        Wrap(
          spacing: 5.w,
          children: topics.asMap().entries.map((e) {
            return TextView(
              '#${e.value}',
              textColor: COLOR.color_36a5e9,
              textSize: 13.w,
            ).onOpaqueTap(() {
              Get.toTopicDetail(
                name: e.value,
              );
            });
          }).toList(),
        ),
      ],
    );
  }
}
