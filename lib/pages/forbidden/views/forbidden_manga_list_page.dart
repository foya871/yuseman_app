import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';

class ForbiddenMangaListPage extends StatefulWidget {
  const ForbiddenMangaListPage({super.key, required this.sortType});

  final int sortType;

  @override
  State createState() => _ForbiddenMangaListPageState();
}

class _ForbiddenMangaListPageState extends State<ForbiddenMangaListPage> {
  late int _page = 1;
  final _pageSize = 30;
  var videos = <VideoBaseModel>[];
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page, int sortType) async {
    shouldShowDialog = true;
    final result = await Api.getByComic(
      sortType: sortType,
      page: page,
      pageSize: _pageSize,
    );

    if (result == null) {
      setState(() {
        shouldShowDialog = false;
      });
      return IndicatorResult.fail;
    }

    setState(() {
      if (page == 1) {
        videos = result;
      } else {
        videos.addAll(result);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    initListData(_page, widget.sortType);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async {
          _page = 1;
          return initListData(_page, widget.sortType);
        },
        onLoad: () async {
          _page++;
          return initListData(_page, widget.sortType);
        },
        child: shouldShowDialog != true
            ? GridView.builder(
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 9.w,
                  mainAxisSpacing: 15.w,
                  childAspectRatio: 168 / 121,
                ),
                itemBuilder: (_, index) {
                  if (videos.isNotEmpty) {
                    return VideoBaseCell.small(
                      videos[index],
                      isBlack: true,
                      videoListGetter: () => videos,
                    );
                  } else {
                    return const NoData().marginOnly(top: 150.w);
                  }
                },
                itemCount: videos.isNotEmpty ? videos.length : 1,
              ).marginAll(15.w)
            : const BaseLoadingWidget(),
      ),
    );
  }
}
