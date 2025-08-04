import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/model/choice/choice_models.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/routes/routes.dart';
import '../controllers/anime_choice_page_controller.dart';

class AnimeChoicePage extends GetView<AnimeChoicePageController> {
  const AnimeChoicePage({super.key});

  Widget _buildOne(ChoiceBaseModel model) {
    return ImageView(
      model.coverImg,
      width: double.infinity,
      height: 122.w,
      borderRadius: Styles.borderRadius.all(10.w),
    ).onTap(() => Get.toAnimeChoiceDetail(model));
  }

  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        Obx(() {
          return NoDataSliverList.separated(
            itemCount: controller.data.length,
            itemBuilder: (ctx, i) => _buildOne(controller.data[i]),
            separatorBuilder: (ctx, i) => SizedBox(height: 10.w),
            noData: controller.dataInited,
          );
        })
      ],
    ).baseMarginHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: const AppBarView(
        titleText: '专题',
        backgroundColor: COLOR.white,
        leadingIconColor: COLOR.black,
      ),
      body: BaseRefreshSimpleWidget(
        controller,
        child: _buildBody(),
      ),
    );
  }
}
