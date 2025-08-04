import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_widget.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import 'package:yuseman_app/theme/color.dart';
import 'redeem_code_page_controller.dart';

class RedeemCodePage extends GetView<RedeemCodePageController> {
  const RedeemCodePage({super.key});

  AppBar _buildAppBar() => AppBar(
        title: const Text("兑换码"),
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
      body: _buildBodyView(context),
    );
  }

  Widget _buildBodyView(BuildContext context) {
    return BaseRefreshWidget(controller,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
                child: Column(
              children: [
                Container(
                  width: 345.w,
                  decoration: BoxDecoration(
                      color: COLOR.white,
                      borderRadius: BorderRadius.circular(10.w),
                      border:
                          Border.all(color: COLOR.color_FCC99A, width: 1.5)),
                  child: TextField(
                    focusNode: controller.focusNode,
                    controller: controller.textEditingController,
                    keyboardType: TextInputType.multiline,
                    style: TextStyle(
                      color: COLOR.color_333333,
                      fontSize: 15.w,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 10.w, horizontal: 10.w),
                      hintText: '请输入兑换码',
                      counterText: '',
                      hintStyle: TextStyle(
                        color: COLOR.color_9f9f9f,
                        fontSize: 15.w,
                      ),
                      border: InputBorder.none,
                    ),
                    onChanged: (text) {},
                  ),
                ).marginOnly(top: 10.w),
                Container(
                  width: 345.w,
                  height: 47.w,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(bottom: 15.w, top: 15.w),
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image:
                              AssetImage(AppImagePath.mine_redeem_code_btn))),
                  child: Text(
                    "提交",
                    style: TextStyle(fontSize: 15.w, color: COLOR.color_a57345),
                  ),
                ).onTap(_onTap),
                Image.asset(AppImagePath.mine_message_line,
                    width: 375.w, height: 14.7.w),
                Row(
                  children: [
                    Container(
                      width: 92.w,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "兑换码",
                        style: TextStyle(
                            fontSize: 14.w, color: COLOR.color_5c1bc2),
                      ),
                    ),
                    Container(
                      width: 124.w,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "兑换类型",
                        style: TextStyle(
                            fontSize: 14.w, color: COLOR.color_5c1bc2),
                      ),
                    ),
                    Container(
                      width: 128.w,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "兑换时间",
                        style: TextStyle(
                            fontSize: 14.w, color: COLOR.color_5c1bc2),
                      ),
                    ),
                  ],
                ).marginOnly(left: 15.w, right: 15.w)
              ],
            )),
            Obx(() {
              return SliverPadding(
                padding: EdgeInsets.only(top: 15.w, left: 15.w, right: 15.w),
                sliver: SliverList.builder(
                    itemCount: controller.items.length,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          Container(
                            width: 92.w,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "${controller.items[index].reCode}",
                              style: TextStyle(
                                  fontSize: 14.w, color: COLOR.color_333333),
                            ),
                          ),
                          Container(
                            width: 124.w,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "${controller.items[index].cardName}",
                              style: TextStyle(
                                  fontSize: 14.w, color: COLOR.color_333333),
                            ),
                          ),
                          Container(
                            width: 128.w,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "${controller.items[index].usedTime}",
                              style: TextStyle(
                                  fontSize: 14.w, color: COLOR.color_333333),
                            ),
                          ),
                        ],
                      ).marginBottom(15.w);
                    }),
              );
            })
          ],
        ));
  }

  _onTap() async {
    if (controller.textEditingController.text.isEmpty) {
      EasyToast.show("请输入兑换码");
    }
    controller.getVipByRedeemCode();
  }
}
