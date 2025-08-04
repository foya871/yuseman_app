/*
 * @Author: wangdazhuang
 * @Date: 2024-11-26 17:49:01
 * @LastEditTime: 2025-03-12 20:06:13
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /yuseman_app/lib/common/components/comic_station_cell_header/view.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';

import '../../../theme/color.dart';

class ComicStationCellHeader extends StatelessWidget {
  const ComicStationCellHeader(
      {super.key,
      required this.stationName,
      required this.stationSubTile,
      required this.stationId});

  final String stationName;
  final String stationSubTile;
  final int stationId;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 18.w,
                width: 5.w,
                decoration: BoxDecoration(
                    color: COLOR.themeBtnBgColor,
                    borderRadius: BorderRadius.circular(3.w)),
              ),
              SizedBox(width: 5.w),
              Text(
                stationName,
                style: TextStyle(fontSize: 15.w, color: Colors.black),
              ),
              SizedBox(width: 5.w),
              Text(
                stationSubTile,
                style:
                    TextStyle(fontSize: 11.w, color: const Color(0xff9f9f9f)),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            Get.toComicListByStation(
                stationId: stationId, stationName: stationName);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '更多',
                style:
                    TextStyle(fontSize: 11.w, color: const Color(0xff9f9f9f)),
              ),
              SizedBox(width: 2.w),
              Icon(Icons.arrow_forward_ios,
                  size: 11.w, color: const Color(0xff9f9f9f)),
            ],
          ),
        ),
      ],
    );
  }
}
