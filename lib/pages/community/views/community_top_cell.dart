import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/circle_image.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/community/community_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/utils/utils.dart';

class CommunityTopCell extends StatefulWidget {
  const CommunityTopCell({
    super.key,
    required this.data,
    this.isBlack,
  });

  final CommunityModel data;
  final bool? isBlack;

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final result = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (result) {
      setState(() {
        widget.data.isAttention = !isAttention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String nickName = widget.data.nickName ?? '';
    String displayText =
        nickName.length > 10 ? '${nickName.substring(0, 10)}...' : nickName;
    return Row(
      children: <Widget>[
        Expanded(
          child: Row(
            children: <Widget>[
              CircleImage.network(
                widget.data.logo ?? '',
                size: 40.w,
              ).onOpaqueTap(() {
                Get.toBloggerDetail(userId: widget.data.userId ?? 0);
              }),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          displayText,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: widget.isBlack == true
                                ? COLOR.white
                                : COLOR.black,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      Utils.dateAgo(widget.data.checkAt ?? ''),
                      style: TextStyle(
                        fontSize: 12.w,
                        color: COLOR.color_8e8e93,
                      ),
                    ),
                  ],
                ).marginOnly(left: 6.w),
              ),
            ],
          ),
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
              widget.data.isAttention == true
                  ? AppImagePath.community_attention_selected
                  : AppImagePath.community_attention_default,
              width: 50.w,
              height: 23.w,
            ).marginOnly(left: 15.w).onOpaqueTap(() {
              communityAttention(
                  widget.data.userId ?? 0, widget.data.isAttention ?? false);
            }),
          ],
        ),
      ],
    );
  }
}
