import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTabView extends StatelessWidget {
  const CustomTabView({
    super.key,
    required this.text,
    required this.isSelected,
  });

  final String text;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    const selectedColor = COLOR.color_1a1d29;
    var unselectedColor = COLOR.color_d3d3d3;
    return Container(
      width: 55.w,
      height: 30.w,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(isSelected
              ? AppImagePath.community_tab_selected
              : AppImagePath.community_transparent),
          fit: BoxFit.fill,
        ),
      ),
      alignment: Alignment.center,
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? selectedColor : unselectedColor,
            fontSize: 15.w,
          ),
        ).marginOnly(bottom: 2.w),
      ),
    );
  }
}
