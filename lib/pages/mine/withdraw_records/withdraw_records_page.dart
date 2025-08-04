import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/text_view.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/model/mine/withdraw_record_model.dart';
import 'withdraw_records_page_controller.dart';

class WithdrawRecordsPage extends GetView<WithdrawRecordsPageController> {
  const WithdrawRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: const AppBarView(
        backgroundColor: COLOR.white,
        titleText: "提现记录",
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, WithdrawRecordModel>(
        pagingController: controller.pagingController,
        padding: EdgeInsets.all(15.w),
        builderDelegate: PagedChildBuilderDelegate<WithdrawRecordModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return _buildItemView(value);
            }),
      ),
    );
  }

  _buildItemView(WithdrawRecordModel model) {
    return Container(
      height: 70.w,
      decoration: BoxDecoration(
        color: COLOR.color_f5f5f5,
        borderRadius: BorderRadius.circular(10.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            model.completeTime.toString().substring(0, 19).replaceAll("T", ""),
            textSize: 10.w,
            textColor: COLOR.black,
            textAlign: TextAlign.left,
          ),
          SizedBox(height: 5.w),
          Row(
            children: [
              Expanded(
                child: TextView(
                  "提现${model.money ?? 0}元",
                  textSize: 14.w,
                  textColor: COLOR.black,
                  textAlign: TextAlign.left,
                ),
              ),
              TextView(
                "实际到账:",
                textSize: 10.w,
                textColor: COLOR.color_aeafb5,
              ),
              TextView(
                "¥${model.realityMoney ?? 0}",
                textSize: 14.w,
                textColor: COLOR.black,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
