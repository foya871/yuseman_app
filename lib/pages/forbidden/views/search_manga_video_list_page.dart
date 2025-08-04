import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/components/short_widget/video_base_cell.dart';

class SearchMangaVideoListPage extends StatefulWidget {
  const SearchMangaVideoListPage({
    super.key,
    required this.searchWord,
  });

  final String searchWord;

  @override
  State createState() => _SearchMangaVideoListPageState();
}

class _SearchMangaVideoListPageState extends State<SearchMangaVideoListPage> {
  late int _page = 1;
  final _pageSize = 20;
  var videoList = <VideoBaseModel>[];
  late String currentWord;
  var shouldShowDialog = false;

  Future<IndicatorResult> initListData(int page) async {
    shouldShowDialog = true;
    final result = await Api.keyWord(
      searchWord: currentWord,
      searchType: 2,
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
        videoList = result.videoList ?? [];
      } else {
        videoList.addAll(result.videoList ?? []);
      }
      shouldShowDialog = false;
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    super.initState();
    currentWord = widget.searchWord;
    initListData(_page);
  }

  @override
  void didUpdateWidget(covariant SearchMangaVideoListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchWord != widget.searchWord) {
      setState(() {
        currentWord = widget.searchWord;
        _page = 1;
        initListData(_page);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async {
          _page = 1;
          return initListData(_page);
        },
        onLoad: () async {
          _page++;
          return initListData(_page);
        },
        child: shouldShowDialog != true
            ? GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 9.w,
                  mainAxisSpacing: 15.w,
                  childAspectRatio: 109 / 172,
                ),
                itemBuilder: (_, index) {
                  return VideoBaseCell.small(
                    videoList[index],
                    videoListGetter: () => videoList,
                  );
                },
                itemCount: videoList.length,
              ).marginAll(15.w)
            : const BaseLoadingWidget(),
      ),
    );
  }
}
