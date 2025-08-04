import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/generate/app_image_path.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/components/text_view.dart';
import 'package:yuseman_app/utils/enum.dart';
import 'package:yuseman_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum VideoAccessLevel { free, vip, paid }

///个人中心用上的视频Itme
///我的喜欢、我的购买、下载记录、历史记录
class VideoItemView extends StatelessWidget {
  final VideoBaseModel? model; // 可空的 model
  final String? imagePath;
  final String? title;
  final String? duration;
  final int? watchFrequency;
  final VideoAccessLevel? videoAccessLevel;
  final Widget? downloadWidget; //如果是下载，单独做处理

  // 构造函数
  const VideoItemView({
    super.key,
    this.model, // model 是可选的
    this.imagePath,
    this.title,
    this.duration,
    this.watchFrequency,
    this.videoAccessLevel,
    this.downloadWidget,
  }) : assert(
          (model != null &&
                  imagePath == null &&
                  title == null &&
                  duration == null &&
                  watchFrequency == null &&
                  videoAccessLevel == null) ||
              (model == null &&
                  imagePath != null &&
                  title != null &&
                  duration != null &&
                  watchFrequency != null &&
                  videoAccessLevel != null),
          'model  和 imagePath title duration  watchFrequency watchFrequency videoAccessLevel，必须传一种',
        );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 105.w,
      color: COLOR.white,
      child: Row(
        children: [
          //封面
          Expanded(flex: 1, child: _buildImageViews()),
          SizedBox(width: 6.w),
          //标题、时长、观看次数
          Expanded(flex: 1, child: _buildDetailsViews()),
        ],
      ),
    );
  }

  ///封面
  Widget _buildImageViews() {
    return Stack(
      alignment: Alignment.center,
      children: [
        ImageView(
          _getImagePath(),
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        downloadWidget ?? const SizedBox.shrink(),
        Positioned(
          left: 6.w,
          top: 6.w,
          child: ImageView(
            _getVideoAccessPath(),
            height: 20.w,
          ),
        ),
      ],
    );
  }

  ///根据 model 或者字段来获取封面路径
  String _getImagePath() {
    if (model != null) {
      return model?.hCover ?? ''; // 使用 model 的 imagePath
    } else {
      return imagePath ?? ''; // 使用传递的 imagePath
    }
  }

  ///获取视频的图标
  String _getVideoAccessPath() {
    if (model != null) {
      return getImagePath() ?? ''; // 从 model 获取 iconPath
    } else {
      return getVideoAccessImagePath(); // 获取访问等级的图标
    }
  }

  ///标题、时长、观看次数
  Widget _buildDetailsViews() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextView(
              model != null ? model?.title ?? "" : title ?? "",
              textSize: 15.w,
              textColor: COLOR.color_333333,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            children: [
              TextView(
                model != null
                    ? Utils.secondsToTime(model?.playTime)
                    : duration ?? "",
                textSize: 11.w,
                textColor: COLOR.color_343636,
              ),
              const Expanded(child: SizedBox()),
              TextView(
                model != null
                    ? "${Utils.numFmtCh(model?.fakeWatchNum ?? 0)}人看过"
                    : "${Utils.numFmtCh(watchFrequency ?? 0)}人看过",
                textSize: 11.w,
                textColor: COLOR.color_343636,
              ),
            ],
          ),
          SizedBox(height: 2.w),
        ],
      ),
    );
  }

  String getImagePath() {
    if (model?.videoType == VideoTypeValueEnum.Commmon) {
      return AppImagePath.video_access_level_free;
    }
    if (model?.videoType == VideoTypeValueEnum.VIP) {
      return AppImagePath.video_access_level_vip;
    }
    if (model?.videoType == VideoTypeValueEnum.Pay) {
      return AppImagePath.video_access_level_paid;
    }
    return "";
  }

  String getVideoAccessImagePath() {
    if (videoAccessLevel == VideoAccessLevel.free) {
      return AppImagePath.video_access_level_free;
    }
    if (videoAccessLevel == VideoAccessLevel.vip) {
      return AppImagePath.video_access_level_vip;
    }
    if (videoAccessLevel == VideoAccessLevel.paid) {
      return AppImagePath.video_access_level_paid;
    }
    return "";
  }
}
