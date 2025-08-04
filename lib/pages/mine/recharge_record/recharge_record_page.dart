import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/components/text_view.dart';

import '../../../model/pay/user_recharge_historys_model.dart';
import 'recharge_record_page_controller.dart';

class RechargeRecordPage extends GetView<RechargeRecordPageController> {
  const RechargeRecordPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: const AppBarView(
        backgroundColor: COLOR.white,
        titleText: "充值记录",
        iconTheme: IconThemeData(
          color: COLOR.black,
        ),
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, UserRechargeHistorysModel>(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        builderDelegate: PagedChildBuilderDelegate<UserRechargeHistorysModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return _buildItemRecordView(value);
          },
        ),
      ),
    );
  }

  _buildItemRecordView(UserRechargeHistorysModel value) {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_F5F5F5,
        borderRadius: BorderRadius.circular(10.w),
      ),
      margin: EdgeInsets.only(bottom: 10.w),
      padding: EdgeInsets.all(10.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextView(
                  value.updatedAt
                      .toString()
                      .substring(0, 19)
                      .replaceAll("T", " "),
                  textSize: 10.w,
                  textColor: COLOR.black,
                  textAlign: TextAlign.left,
                ),
              ),
              TextView(
                value.status == 0 ? "购买成功" : "购买失败",
                textSize: 10.w,
                textColor: COLOR.color_8e8e93,
              ),
            ],
          ),
          SizedBox(height: 10.w),
          Row(
            children: [
              ImageView(
                controller.getPayTypeImage(value.payType ?? 0),
                width: 35.w,
                height: 35.w,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      value.title ?? "",
                      textSize: 14.w,
                      textColor: COLOR.black,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: TextView(
                            "订单编号：${value.tradeNo}",
                            textSize: 10.w,
                            textColor: COLOR.color_8e8e93,
                            textAlign: TextAlign.left,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextView(
                              "实付款:",
                              textSize: 10.w,
                              textColor: COLOR.color_aeafb5,
                            ),
                            TextView(
                              "¥${value.amount ?? 0}",
                              textSize: 15.w,
                              textColor: COLOR.black,
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
