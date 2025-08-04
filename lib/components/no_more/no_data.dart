import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../theme/color.dart';
import '../../utils/extension.dart';

class NoData extends StatelessWidget {
  final String tips;
  final VoidCallback? onTap;

  const NoData({super.key, this.tips = '空空如也~'}) : onTap = null;

  const NoData.reload({super.key, this.onTap}) : tips = '空空如也~\n请点击重新加载';

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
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
            textAlign: TextAlign.center,
            style: TextStyle(color: COLOR.hexColor('#666666'), fontSize: 14.w),
          )
        ],
      ),
    ).onTap(onTap);
  }
}
