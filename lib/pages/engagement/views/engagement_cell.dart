import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/engagement/engagement_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/extension.dart';

class EngagementCell extends StatelessWidget {
  const EngagementCell({super.key, required this.data});

  final EngagementModel data;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        ImageView(
          data.logo ?? '',
          width: 124.w,
          height: 173.w,
          borderRadius: BorderRadius.circular(10),
        ),
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: COLOR.color_f5f5f5,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  data.nickName ?? '',
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: COLOR.color_1b1b1b,
                      fontSize: 15.w,
                      fontWeight: FontWeight.w500),
                ).marginOnly(top: 7.w),
                RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '服务地区：',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_a0a0a0,
                        ),
                      ),
                      TextSpan(
                        text: data.cityName ?? '',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.black,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(top: 5.w),
                RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '小姐年龄：',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_a0a0a0,
                        ),
                      ),
                      TextSpan(
                        text: data.age,
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.black,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(top: 5.w),
                RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '消费形式：',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_a0a0a0,
                        ),
                      ),
                      TextSpan(
                        text: data.useModel!.isNotEmpty ? data.useModel : '上门',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.black,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(top: 5.w),
                RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '服务价格：',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_a0a0a0,
                        ),
                      ),
                      TextSpan(
                        text: data.priceDel,
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_5c1bc2,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(top: 5.w),
                RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '服务项目：',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_a0a0a0,
                        ),
                      ),
                      TextSpan(
                        text: '${data.serviceTags?.join(',')}',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.black,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(top: 5.w),
                RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '环境设备：',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.color_a0a0a0,
                        ),
                      ),
                      TextSpan(
                        text: '公寓环境',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: COLOR.black,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  softWrap: true,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(top: 5.w, bottom: 7.w),
              ],
            ).marginOnly(left: 10.w),
          ),
        ),
      ],
    ).marginOnly(left: 15.w, right: 15.w, bottom: 10.w).onOpaqueTap(() {
      Get.toEngagementDetail(meetUserId: data.meetUserId ?? 0);
    });
  }
}
