import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../theme/color.dart';
import '../../utils/utils.dart';

class VideoDurationCell extends StatelessWidget {
  final int? playTime;

  const VideoDurationCell({super.key, required this.playTime});
  @override
  Widget build(BuildContext context) {
    final text = Utils.secondsToTime(playTime, short: false);
    final textStyle = TextStyle(fontSize: 12.w, color: COLOR.white);
    return Text(text, style: textStyle);
  }
}
