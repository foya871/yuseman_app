import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/comics/comics_base.dart';
import 'package:yuseman_app/model/novel/novel_model.dart';
import 'package:yuseman_app/model/rank/sys_rank_model.dart';
import 'package:yuseman_app/pages/shi_pin/common/base/rank_comics_view.dart';
import 'package:yuseman_app/pages/shi_pin/common/base/rank_novel_view.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class RankListItemView extends StatelessWidget {
  const RankListItemView(
      {super.key, required this.type, required this.rankModel});

  final int type;

  final SysRankModel rankModel;

  @override
  Widget build(BuildContext context) {
    return type == 1 || type == 2
        ? _buildVideoView()
        : type == 3
            ? _buildComicsView()
            : _buildNovelView();
  }

  Widget _buildComicsView() {
    return ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: rankModel.comicsList?.length ?? 0,
        itemBuilder: (context, index) {
          ComicsBaseModel? model = rankModel.comicsList?[index];
          return model != null
              ? GestureDetector(
                  onTap: () {
                    // Get.toComicPlay(comicsId: model.comicsId ?? 0);
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding:
                        EdgeInsets.only(left: 15.w, right: 15.w, bottom: 10.w),
                    child: Stack(
                      children: [
                        RankComicsView(
                          model: model,
                        ),
                        Visibility(
                          visible: index < 3,
                          child: Positioned(
                              left: 0,
                              top: 0,
                              child: Image.asset(
                                index == 0
                                    ? AppImagePath.icon_popular_1
                                    : index == 1
                                        ? AppImagePath.icon_popular_2
                                        : AppImagePath.icon_popular_3,
                                width: 28.w,
                                height: 28.w,
                              )),
                        )
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink();
        });
  }

  Widget _buildNovelView() {
    return ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: rankModel.fictionList?.length ?? 0,
        itemBuilder: (context, index) {
          NovelModel? model = rankModel.fictionList?[index];
          return model != null
              ? GestureDetector(
                  onTap: () {
                    Get.toNovelDetails(fictionId: model.fictionId ?? 0);
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding:
                        EdgeInsets.only(left: 15.w, right: 15.w, bottom: 10.w),
                    child: Stack(
                      children: [
                        RankNovelView(
                          model: model,
                        ),
                        Visibility(
                          visible: index < 3,
                          child: Positioned(
                              left: 0,
                              top: 0,
                              child: Image.asset(
                                index == 0
                                    ? AppImagePath.icon_popular_1
                                    : index == 1
                                        ? AppImagePath.icon_popular_2
                                        : AppImagePath.icon_popular_3,
                                width: 28.w,
                                height: 28.w,
                              )),
                        )
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink();
        });
  }

  Widget _buildVideoView() {
    return ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: rankModel.videoList?.length ?? 0,
        itemBuilder: (context, index) {
          var video = rankModel.videoList?[index];
          return video != null
              ? Container(
                  padding:
                      EdgeInsets.only(left: 15.w, right: 15.w, bottom: 10.w),
                  child: Stack(
                    children: [
                      VideoBaseCell.tile(
                        video,
                        videoListGetter: () => rankModel.videoList ?? [],
                      ),
                      Visibility(
                        visible: index < 3,
                        child: Positioned(
                            left: 0,
                            top: 0,
                            child: Image.asset(
                              index == 0
                                  ? AppImagePath.icon_popular_1
                                  : index == 1
                                      ? AppImagePath.icon_popular_2
                                      : AppImagePath.icon_popular_3,
                              width: 28.w,
                              height: 28.w,
                            )),
                      )
                    ],
                  ),
                )
              : const SizedBox.shrink();
        });
  }
}
