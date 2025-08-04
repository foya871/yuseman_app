import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:yuseman_app/model/comic_comment_cell_model/model.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/utils/utils.dart';

import 'controller.dart';

class ComicCommentCell extends StatelessWidget {
  const ComicCommentCell({super.key, required this.model});

  final ComicCommendCellModel model;

  Widget _buildUserInfoByAvatar() {
    return ClipRRect(
        borderRadius: BorderRadius.circular(17.5.w),
        child: GestureDetector(
          onTap: () {},
          child: ImageView(model.logo ?? '', width: 35.w, height: 35.w),
        ));
  }

  Widget _buildUserInfoByNickName() {
    return Text(
      model.nickName ?? '',
      style: TextStyle(
        fontSize: 12.w,
        fontWeight: FontWeight.w600,
        color: const Color(0xff8e8e8e),
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildUserInfoByCreatedAt() {
    return Text(
      Utils.dateAgo(model.createdAt ?? ''),
      style: TextStyle(
        fontSize: 11.w,
        color: const Color(0xffb7b7b7),
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildUserInfo() {
    return SizedBox(
      height: 35.w,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildUserInfoByAvatar(),
          SizedBox(width: 5.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildUserInfoByNickName(),
                _buildUserInfoByCreatedAt()
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildUserInfo(),
        SizedBox(
          height: 2.w,
        ),
        Padding(
            padding: EdgeInsets.only(left: 40.w),
            child:
                GetBuilder<ComicDetailCommentController>(builder: (controller) {
              return GestureDetector(
                onTap: () {
                  if (model.commentId != null) {
                    controller.setReply(model);
                  }
                },
                child: Text(
                  model.content ?? '',
                  style: TextStyle(
                    fontSize: 12.w,
                    color: const Color(0xff000000),
                  ),
                ),
              );
            }))
      ],
    );
  }
}
