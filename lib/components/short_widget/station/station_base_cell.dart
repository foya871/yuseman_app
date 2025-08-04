import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../model/station_model.dart';
import '../../../../routes/routes.dart';
import '../../../../theme/color.dart';
import '../../../../generate/app_image_path.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../video_base_cell.dart';

class StationBaseCell extends StatelessWidget {
  const StationBaseCell(
    this.station, {
    super.key,
    this.padding = EdgeInsets.zero,
    this.isBlack,
  });

  final StationModel station;
  final EdgeInsets padding;
  final bool? isBlack;

  Widget _buildTitle() {
    return Row(
      children: [
        Text(
          station.stationName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.left,
          style: TextStyle(
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
            color: isBlack == true ? COLOR.white : COLOR.black,
          ),
        ),
        SizedBox(width: 5.w),
        Text(
          station.subTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.left,
          style: TextStyle(fontSize: 11.w, color: COLOR.color_9f9f9f),
        )
      ],
    );
  }

  Widget _buildTitleRow() {
    return Row(
      children: [
        Container(
          height: 18.w,
          width: 5.w,
          decoration: BoxDecoration(
              color: COLOR.themeBtnBgColor,
              borderRadius: BorderRadius.circular(3.w)),
        ),
        SizedBox(width: 5.w),
        Expanded(child: _buildTitle()),
        Row(
          children: [
            Text(
              '更多',
              style: TextStyle(fontSize: 11.w, color: COLOR.color_9f9f9f),
            ),
            Image.asset(
              AppImagePath.icons_right_arrow,
              width: 10.w,
              height: 10.w,
            )
          ],
        )
      ],
    ).onOpaqueTap(() => Get.toStationDetail(station));
  }

  Widget _buildVideoList() {
    final children = <Widget>[];
    final stationType = station.type;

    final videos = [...station.videoList]; // 有的要删除，这里复制一份
    if (stationType == StationTypeEnum.h6 ||
        stationType == StationTypeEnum.h4 ||
        stationType == StationTypeEnum.h4WithHead) {
      if (stationType == StationTypeEnum.h4WithHead) {
        final first = videos.firstOrNull;
        if (first != null) {
          children.add(VideoBaseCell.big(
            first,
            videoListGetter: () => station.videoList,
          ));
          videos.removeAt(0);
        }
      }
      final slices = videos.slices(2).toList();
      for (final slice in slices) {
        children.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: slice
                .map((e) => VideoBaseCell.small(
                      e,
                      isBlack: isBlack,
                      videoListGetter: () => station.videoList,
                    ))
                .toList(),
          ),
        );
      }
    } else if (stationType == StationTypeEnum.v6) {
      final slices = videos.slices(2).toList();
      for (final slice in slices) {
        children.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: slice
                .map(
                  (e) => VideoBaseCell.smallVertical(
                    e,
                    videoListGetter: () => station.videoList,
                  ),
                )
                .toList(),
          ),
        );
      }
    } else if (stationType == StationTypeEnum.v6Tiny) {
      final slices = videos.slices(3).toList();
      for (final slice in slices) {
        children.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: slice
                .map(
                  (e) => VideoBaseCell.tinyVertical(
                    e,
                    videoListGetter: () => station.videoList,
                  ),
                )
                .toList()
                .joinWidth(10.5.w),
          ),
        );
      }
    }

    return Column(children: children.joinHeight(10.w));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      child: Column(
        children: [
          _buildTitleRow(),
          SizedBox(height: 10.w),
          _buildVideoList().marginOnly(bottom: 20.w),
        ],
      ),
    );
  }
}
