import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/mine/sys_notice_model.dart';
import 'package:yuseman_app/assets/styles.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/theme/color.dart';
import 'message_center_sys_page_controller.dart';

class MessageCenterSysPage extends GetView<MessageCenterSysPageController> {
  const MessageCenterSysPage({super.key});

  AppBar _buildAppBar() => AppBar(
        title: Text(controller.title),
        backgroundColor: COLOR.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: COLOR.black),
        centerTitle: true,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: _buildBodyView(),
    );
  }

  Widget _buildBodyView() {
    return BaseRefreshWidget(controller,
        child: PagedListView<int, SysNoticeModelResp>(
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<SysNoticeModelResp>(
                firstPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                newPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                noItemsFoundIndicatorBuilder: (context) => const NoData(),
                itemBuilder: (context, value, index) {
                  return Container(
                    margin:
                        EdgeInsets.only(left: 15.w, right: 15.w, bottom: 15.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(AppImagePath.mine_message_system,
                            width: 35.w, height: 35.w),
                        Container(
                          width: 300.w,
                          margin: EdgeInsets.only(left: 10.w),
                          padding: EdgeInsets.only(
                              left: 15.w, right: 15.w, top: 12.w, bottom: 15.w),
                          decoration: BoxDecoration(
                              color: COLOR.color_F5F5F5,
                              borderRadius: BorderRadius.circular(8.w)),
                          child: Text(
                            "${value.content}",
                            style: TextStyle(
                                fontSize: Styles.fontSize.sm,
                                color: value.status == true
                                    ? COLOR.black
                                    : COLOR.color_9f9f9f),
                          ),
                        )
                      ],
                    ),
                  );
                })));
  }
}
