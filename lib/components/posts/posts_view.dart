import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

import '../image_view.dart';
import '../text_view.dart';

class PostsView extends StatelessWidget {
  final CommunityModel model;
  final int index;
  final int? type;
  const PostsView(
      {super.key, required this.model, required this.index, this.type = 1});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  ImageView(
                    "https://img2.baidu.com/it/u=3029837478,1144772205&fm=253&app=120&size=w931&n=0&f=JPEG&fmt=auto?sec=1731862800&t=a82c956c5d1b9ded3bcd9ffe204802f5",
                    width: 40.w,
                    height: 40.w,
                    borderRadius: BorderRadius.circular(40.w),
                  ).marginOnly(right: 8.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Publisher",
                        style: TextStyle(fontSize: 15.w, color: COLOR.black),
                      ),
                      Text(
                        "16小时前",
                        style: TextStyle(
                            fontSize: 12.w, color: COLOR.color_8e8e93),
                      )
                    ],
                  )
                ],
              ),
              Row(
                children: <Widget>[
                  Image.asset(
                    AppImagePath.community_share,
                    width: 44.w,
                    height: 18.w,
                  ).onOpaqueTap(() {
                    Get.toShare();
                  }),
                  Image.asset(
                    AppImagePath.community_attention_selected,
                    // // widget.data.isAttention == true
                    //     ? AppImagePath.community_attention_selected
                    //     : AppImagePath.community_attention_default,
                    width: 50.w,
                    height: 23.w,
                  ).marginOnly(left: 15.w),
                ],
              ),
            ],
          ),
          Text(
            "什么呀轻轻地推开窗，黎明的第一缕曙光",
            style: TextStyle(fontSize: 15.w, color: COLOR.black),
          ).marginOnly(top: 5.w, bottom: 5.w),
          // CommunityPictureCell(
          //   data: model,
          //   width: 109,
          //   height: 109,
          // ).marginOnly(top: 16.w),
          Stack(
            children: [
              Container(
                  width: 345.w,
                  height: 194.w,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
                  child: ImageView(
                    "https://img2.baidu.com/it/u=3029837478,1144772205&fm=253&app=120&size=w931&n=0&f=JPEG&fmt=auto?sec=1731862800&t=a82c956c5d1b9ded3bcd9ffe204802f5",
                    width: 345.w,
                    height: 194.w,
                    borderRadius: BorderRadius.circular(5.w),
                  )),
              Positioned(
                  right: 0,
                  child: Row(
                    children: [
                      Container(
                        height: 20.w,
                        padding: EdgeInsets.only(left: 4.w, right: 4.w),
                        decoration: BoxDecoration(
                            color: COLOR.color_1a1d29_80,
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(5.w),
                                topRight: Radius.circular(5.w))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ImageView(
                              AppImagePath.icon_gold,
                              width: 12.w,
                              height: 12.w,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              "30",
                              style: TextStyle(
                                  fontSize: 12.w, color: COLOR.color_fbe945),
                            )
                          ],
                        ),
                      ),
                    ],
                  ))
            ],
          ),
          Text(
            "什么呀轻轻地推开窗，黎明的第一缕曙光，和着一阵清凉清，而，湿漉漉的微风，舒舒缓缓地吹进来。吹到面颊上。",
            style: TextStyle(fontSize: 13.w, color: COLOR.black),
          ).marginOnly(top: 5.w, bottom: 5.w),
          _buildBottomCell(),

          if (type == 2)
            Container(
              width: 345.w,
              margin: EdgeInsets.only(top: 12.w),
              padding: EdgeInsets.all(15.w),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.w),
                  color: COLOR.color_F5F5F5),
              child: Text(
                "审核失败原因：存在血腥暴力、未成年。",
                style: TextStyle(
                    fontSize: 14.w,
                    color: COLOR.color_1a1d29,
                    fontWeight: FontWeight.w600,
                    height: 1.5),
              ),
            )
        ],
      ),
    );
  }

  _buildBottomCell() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_watch,
                  width: 18.w,
                  height: 15.w,
                ),
                Text(
                  '0',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 13.w,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ),
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_praise_selected,
                  // widget.data.isLike == true
                  //     ? AppImagePath.community_praise_selected
                  //     : AppImagePath.community_praise_unselected,
                  width: 17.w,
                  height: 16.w,
                ),
                Text(
                  '0',
                  style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400),
                ).marginOnly(left: 5.w),
              ],
            ).marginOnly(left: 30.w).onOpaqueTap(() {
              // communityPraise(widget.data.dynamicId ?? 0, widget.data.isLike!);
            }),
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_comment,
                  width: 15.w,
                  height: 15.w,
                ),
                Text(
                  '0',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 13.w,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ).marginOnly(left: 30.w),
          ],
        ),
        TextView(
          '#标签标签',
          textColor: COLOR.color_36a5e9,
          textSize: 13.w,
        ).onOpaqueTap(() {
          Get.toTopicDetail(
            name: "标签标签",
          );
        })

        // widget.data.topic != null
        //     ? TextView(
        //         '#标签标签',
        //         textColor: COLOR.color_36a5e9,
        //         textSize: 13.w,
        //       ).onOpaqueTap(() {
        //         Get.toTopicDetail(
        //           name: widget.data.topic?.name ?? '',
        //           topicId: widget.data.topic?.id ?? '',
        //         );
        //       })
        //     : const SizedBox.shrink(),
      ],
    );
  }
}
