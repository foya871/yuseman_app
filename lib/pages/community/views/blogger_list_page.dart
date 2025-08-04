import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/pages/community/controllers/blogger_list_page_controller.dart';
import 'package:yuseman_app/pages/community/views/blogger_cell.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/utils/extension.dart';

class BloggerListPage extends StatelessWidget {
  BloggerListPage({super.key});

  final controller = Get.put(BloggerListPageController());

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: COLOR.white,
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      title: Text(
        "热门涩友",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 18.w,
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: BaseRefreshWidget(
        controller,
        child: Obx(() {
          return ListView.separated(
            itemBuilder: (_, index) {
              if (controller.bloggers.isNotEmpty) {
                return BloggerCell(
                  data: controller.bloggers[index],
                  controller: controller,
                ).onOpaqueTap(() {
                  Get.toBloggerDetail(
                      userId: controller.bloggers[index].userId ?? 0);
                });
              } else {
                return const NoData().marginOnly(top: 100.w);
              }
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 15.w);
            },
            itemCount:
                controller.bloggers.isNotEmpty ? controller.bloggers.length : 1,
          ).marginOnly(left: 15.w, right: 15.w);
        }),
      ),
    );
  }
}
