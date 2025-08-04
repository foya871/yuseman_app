import 'package:flutter/services.dart';
import 'package:yuseman_app/pages/community/views/community_release_image_view.dart';
import 'package:yuseman_app/pages/community/views/community_release_video_view.dart';
import 'package:yuseman_app/pages/community/views/topic_label_cell.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/pages/community/controllers/community_release_page_controller.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityReleasePage extends StatefulWidget {
  const CommunityReleasePage({super.key, required this.dataType});

  final int dataType;

  @override
  State createState() => _CommunityReleasePageState();
}

class _CommunityReleasePageState extends State<CommunityReleasePage> {
  final controller = Get.put(CommunityReleasePageController());

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: COLOR.white,
      title: Text(
        widget.dataType == 1 ? '图文帖' : '视频帖',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.black,
          fontSize: 18.w,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '帖子标题',
          style: TextStyle(
            color: COLOR.color_1b1b1b,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: COLOR.color_f5f5f5,
            borderRadius: BorderRadius.circular(5),
          ),
          child: TextField(
            focusNode: controller.focusNode,
            controller: controller.textEditingController,
            minLines: 1,
            maxLines: null,
            maxLength: controller.maxLength,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
              hintText: '请输入标题',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_a0a0a0,
                fontSize: 14.w,
              ),
              border: InputBorder.none,
            ),
            onChanged: (text) {
              controller.communityRelease.value.title = text;
            },
          ),
        ).marginOnly(top: 5.w),
        // const CommunityReleaseView(),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '内容说明',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '选填',
              style: TextStyle(
                color: COLOR.color_7b808e,
                fontSize: 11.w,
              ),
            ).marginOnly(left: 5.w),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: COLOR.color_f5f5f5,
            borderRadius: BorderRadius.circular(5),
          ),
          child: TextField(
            focusNode: controller.contentFocusNode,
            controller: controller.contentEditingController,
            minLines: 1,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
              hintText: '请输入帖子内容详细说明',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_a0a0a0,
                fontSize: 14.w,
              ),
              border: InputBorder.none,
            ),
            onChanged: (text) {
              controller.communityRelease.value.contentText = text;
            },
          ),
        ).marginOnly(top: 5.w),
        // const CommunityReleaseView(),
      ],
    ).marginOnly(top: 20.w);
  }

  Widget _buildPrice() {
    return widget.dataType == 2
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '设置价格',
                style: TextStyle(
                  color: COLOR.color_1b1b1b,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: COLOR.color_f5f5f5,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: TextField(
                  focusNode: controller.priceFocusNode,
                  controller: controller.priceEditingController,
                  minLines: 1,
                  maxLines: 1,
                  maxLength: controller.maxLength,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    controller.moneyInputFormatter,
                    LengthLimitingTextInputFormatter(1),
                  ],
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
                    hintText: '建议1-5金币，不设置则免费',
                    counterText: '',
                    hintStyle: TextStyle(
                      color: COLOR.color_a0a0a0,
                      fontSize: 14.w,
                    ),
                    border: InputBorder.none,
                    prefixText: '¥',
                  ),
                  onChanged: (text) {
                    if (text.isNotEmpty) {
                      controller.communityRelease.value.price =
                          double.tryParse(text) ?? 0.0;
                    }
                  },
                ),
              ).marginOnly(top: 5.w),
              // const CommunityReleaseView(),
            ],
          ).marginOnly(top: 20.w)
        : const SizedBox.shrink();
  }

  Widget _buildTopic() {
    return Obx(() {
      return SliverPadding(
        padding: EdgeInsets.only(top: 5.w),
        sliver: SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 5.w,
            mainAxisSpacing: 10.w,
            childAspectRatio: 82.w / 40.w,
          ),
          itemBuilder: (context, index) {
            return TopicLabelCell(
              data: controller.topics[index],
              controller: controller,
            ).onOpaqueTap(() {
              controller.addTopic(controller.topics[index]);
            });
          },
          itemCount: controller.topics.length,
        ),
      );
    });
  }

  @override
  void dispose() {
    Get.delete<CommunityReleasePageController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    controller.communityRelease.value.dynamicType = widget.dataType;
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
          child: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: <Widget>[
                _buildTitle().sliver,
                _buildContent().sliver,
                _buildPrice().sliver,
                Row(
                  children: <Widget>[
                    Text(
                      '社区话题',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '最多选择2个',
                      style: TextStyle(
                        color: COLOR.color_7b808e,
                        fontSize: 11.w,
                      ),
                    ).marginOnly(left: 5.w),
                  ],
                ).marginOnly(top: 20.w).sliver,
                _buildTopic(),
                CommunityReleaseImageView(
                  controller: controller,
                ).sliver,
                widget.dataType == 2
                    ? Row(
                        children: <Widget>[
                          Text(
                            '上传视频',
                            style: TextStyle(
                              color: COLOR.black,
                              fontSize: 15.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '最大100M',
                            style: TextStyle(
                              color: COLOR.color_7b808e,
                              fontSize: 11.w,
                            ),
                          ).marginOnly(left: 5.w),
                        ],
                      ).marginOnly(top: 20.w).sliver
                    : const SizedBox.shrink().sliver,
                widget.dataType == 2
                    ? CommunityReleaseVideoView(
                        controller: controller,
                      ).sliver
                    : const SizedBox.shrink().sliver,
                SizedBox(height: 200.w).sliver,
              ],
            ).marginOnly(left: 16.w, right: 16.w),
          ),
          Image.asset(
            AppImagePath.community_release_big,
            width: double.infinity,
            height: 46.w,
          )
              .marginOnly(left: 15.w, bottom: 45.w, right: 15.w)
              .onOpaqueTap(() async {
            await controller.release();
          }),
        ],
      )).onOpaqueTap(() {
        FocusManager.instance.primaryFocus?.unfocus();
      }),
    );
  }
}
