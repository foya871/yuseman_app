import 'package:flutter/widgets.dart';
import '../../assets/styles.dart';
import '../../utils/utils.dart';
import '../../../generate/app_image_path.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoPlayCountCell extends StatelessWidget {
  final int playCount;

  const VideoPlayCountCell({super.key, required this.playCount});

  @override
  Widget build(BuildContext context) {
    final text = Utils.numFmtCh(playCount);
    final textStyle = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.s,
    );
    return Row(
      children: [
        Image.asset(
          AppImagePath.icon_play_count,
          width: 13.w,
          height: 12.5.w,
        ),
        Text(text, style: textStyle),
      ],
    );
  }
}
