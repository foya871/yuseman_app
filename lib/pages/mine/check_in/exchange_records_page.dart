import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/check_in/exchange_prize_model.dart';
import 'package:yuseman_app/pages/mine/check_in/check_in_page_controller.dart';
import 'package:yuseman_app/pages/mine/check_in/exchange_records_page_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/utils/utils.dart';

import 'package:yuseman_app/components/app_bar/app_bar_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/theme/color.dart';

class ExchangeRecordsPage extends GetView<ExchangeRecordsPageController> {
  const ExchangeRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AppBarView(
        backgroundColor: Colors.white,
        titleWidget: TextView('兑换记录', textColor: Colors.black),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, ExchangePrizeModel>(
        pagingController: controller.pagingController,
        padding: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 15.w),
        builderDelegate: PagedChildBuilderDelegate<ExchangePrizeModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return _buildExchangeItemView(item);
            }),
      ),
    );
  }

  _buildExchangeItemView(ExchangePrizeModel model) {
    return Container(
      margin: EdgeInsets.only(top: 10.w),
      padding: EdgeInsets.all(15.w),
      width: double.infinity,
      height: 50.w,
      decoration: BoxDecoration(
        color: COLOR.color_f5f5f5,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(
            flex: 1,
            child: Row(
              children: [
                Image.asset(
                  getIntegralPrizeTypeIcon(model.type),
                  width: 21.w,
                  height: 21.w,
                ),
                3.horizontalSpace,
                TextView(
                  model.desc ?? "",
                  textColor: Colors.black,
                  textSize: 15.w,
                )
              ],
            ),
          ),
          TextView(
            '${model.integral}积分',
            textColor: COLOR.black,
            textSize: 12.w,
          ),
          20.horizontalSpace,
          TextView(
            Utils.dateFmt(
                model.createdAt ?? '', ['yyyy', '.', 'mm', '.', 'dd']),
            textColor: COLOR.black,
            textSize: 12.w,
          ),
        ],
      ),
    );
  }
}
