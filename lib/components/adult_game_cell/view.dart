/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-12 10:20:23
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-28 15:47:05
 * @FilePath: /yuseman_app/lib/common/components/adult_game_cell/view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:yuseman_app/model/game/adult_game_model.dart';
import 'package:yuseman_app/pages/game/game_detail.dart';
import 'package:yuseman_app/theme/color.dart';

import 'package:yuseman_app/components/image_view.dart';

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/utils/extension.dart';

class AdultGameCell extends StatelessWidget {
  const AdultGameCell({
    super.key,
    required this.model,
  });

  final AdultGameModel model;

  Widget buildTitle() {
    return SizedBox(
      width: 245.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 160.w,
            child: Text(
              '${model.gameName}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            children: [
              Text(
                '下载',
                style:
                    TextStyle(fontSize: 13.w, color: COLOR.hexColor('#9f9f9f')),
              ),
              Text(
                '${model.buyNum}',
                style:
                    TextStyle(color: COLOR.hexColor('#36a5e9'), fontSize: 15.w),
              ),
              Text('次',
                  style: TextStyle(
                      fontSize: 13.w, color: COLOR.hexColor('#9f9f9f')))
            ],
          )
        ],
      ),
    );
  }

  String initType() {
    if (model.hostType == 0) return '电脑版/安卓版';
    if (model.hostType == 1) return '安卓版';

    if (model.hostType == 2) return '电脑版';
    return '';
  }

  Widget buildTag() {
    return SizedBox(
        width: 245.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            model.tag != null
                ? Row(
                    children: model.tag!.map((v) {
                      return Container(
                        height: 15.w,
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        margin: EdgeInsets.only(right: 5.w),
                        decoration:
                            BoxDecoration(color: COLOR.hexColor('#ffe6d8')),
                        child: Text(v),
                      );
                    }).toList(),
                  )
                : const SizedBox.shrink(),
            Text(
              initType(),
              style: TextStyle(color: COLOR.hexColor('#333')),
            )
          ],
        ));
  }

  Widget buildDesc() {
    return SizedBox(
      width: 245.w,
      child: Text(
        '${model.gameIntroduction}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: COLOR.hexColor('#9f9f9f')),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.w),
              boxShadow: [
                BoxShadow(
                    color: const Color.fromRGBO(0, 0, 0, 0.1),
                    offset: const Offset(0, 10),
                    blurRadius: 10.w)
              ]),
          child: Column(
            children: [
              ImageView(model.backImg ?? ""),
              Row(
                children: [
                  Container(
                    width: 60.w,
                    height: 60.w,
                    margin: EdgeInsets.only(right: 10.w),
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.w)),
                    child: ImageView(model.coverPicture ?? ""),
                  ),
                  Column(
                    children: [buildTitle(), buildTag(), buildDesc()],
                  )
                ],
              ).padding(EdgeInsets.only(
                  left: 15.w, right: 15.w, top: 12.w, bottom: 16.w))
            ],
          ),
        ),
        model.vipType == 1
            ? Positioned(
                right: 0,
                child: Image.asset(
                  'assets/game/game_free.png',
                  height: 20.w,
                ))
            : const SizedBox.shrink()
      ],
    ).onOpaqueTap(() {
      //游戏详情
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => GameDetail(
                    id: model.gameId!,
                  )));
    });
  }
}
