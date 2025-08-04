import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import '../../../../model/choice/choice_models.dart';
import '../../../../theme/color.dart';
import '../../image_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/utils/extension.dart';

class VideoChoiceCell extends StatelessWidget {
  final ChoiceBaseModel model;

  Widget _buildCover() {
    return ImageView(
      model.coverImg,
      height: 195.w,
      width: double.infinity,
      borderRadius: Styles.borderRadius.m,
    );
  }

  Widget _buildDesc() {
    return Text(
      model.desc,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: COLOR.white,
        fontSize: 15.w,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  const VideoChoiceCell(this.model, {super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildCover(),
        // 半透明梦版
        // Positioned.fill(
        //   child: Container(
        //     decoration: BoxDecoration(
        //       borderRadius: Styles.borderRadius.m,
        //       color: COLOR.black.withOpacity(0.6),
        //     ),
        //   ),
        // ),
        // 底部说明
        Positioned(bottom: 10.w, left: 10.w, child: _buildDesc()),
        // 左上白色
        Positioned(
          left: 0,
          top: 0,
          child: Image.asset(
            AppImagePath.shi_pin_choice_bg_2,
            width: 135.5.w,
            height: 41.w,
            fit: BoxFit.cover,
          ),
        ),
        // 左上黑色框
        Positioned(
          left: 0,
          top: 0,
          child: Container(
            width: 124.w,
            height: 32.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.shi_pin_choice_bg_1),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              model.choiceTitle,
              style: TextStyle(
                fontSize: 15.w,
                fontWeight: FontWeight.bold,
                color: COLOR.white,
              ),
            ),
          ),
        ),
      ],
    ).onTap(() => Get.toVideoChoiceDetail(model));
  }
}
