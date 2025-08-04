import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:yuseman_app/components/no_more/no_data_sliver_list.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'common/sound_anime_collection_cell.dart';
import 'sound_anime_page_controller.dart';

class SoundAnimePage extends GetView<SoundAnimePageController> {
  const SoundAnimePage({super.key});

  Widget _buildBody() => CustomScrollView(
        slivers: [
          Obx(
            () => NoDataSliverList.separated(
              itemCount: controller.data.length,
              itemBuilder: (ctx, i) => SoundAnimeCollectionCell(
                controller.data[i],
                backSlash: i % 2 == 0,
              ),
              noData: controller.dataInited,
              // test
              separatorBuilder: (context, index) => Container(
                height: 0,
                color: Colors.amber,
              ),
            ),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: BaseRefreshSimpleWidget(
          controller,
          child: _buildBody().marginTop(10.w),
        ),
      );
}
