/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 14:36:38
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-09 09:13:21
 * @FilePath: /yuseman_app/lib/src/components/no_more/no_data.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/theme/color.dart';

///无数据时，可下拉刷新
class NoDataScrollView extends StatelessWidget {
  final String tips;

  const NoDataScrollView({super.key, this.tips = '空空如也~'});

  const NoDataScrollView.empty({super.key}) : tips = '空空如也~';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        double currentHeight = constraints.maxHeight;
        return SingleChildScrollView(
          child: Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: currentHeight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/search/ic_none.png',
                    width: 80.w,
                  ),
                  Text(
                    tips,
                    style: TextStyle(
                        color: COLOR.hexColor('#666666'), fontSize: 14.w),
                  )
                ],
              )),
        );
      },
    );
  }
}
