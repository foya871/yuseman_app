/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 15:55:39
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-28 15:52:57
 * @FilePath: /yuseman_app/lib/app/pages/soundcartoon/sound_top_more.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:yuseman_app/model/video_base_model.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/keep_alive_wrapper.dart';
import 'package:yuseman_app/components/no_more/no_data.dart';
import 'package:yuseman_app/components/no_more/no_more.dart';
import 'package:yuseman_app/components/short_widget/cartoon_cell.dart';
import 'package:yuseman_app/http/api_service.dart';

class SoundTopMore extends StatefulWidget {
  final String title;
  final int? stationId;
  const SoundTopMore({super.key, required this.title, this.stationId});

  @override
  State<StatefulWidget> createState() => _SoundTopMore();
}

class _SoundTopMore extends State<SoundTopMore> {
  final _pageSize = 50;
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<VideoBaseModel>(
        url: widget.stationId != null
            ? 'video/station/queryVideoMore'
            : 'video/getByComic',
        queryMap: {
          'pageSize': _pageSize,
          'type': 2,
          'page': pageKey,
          'stationId': widget.stationId
        },
        complete: VideoBaseModel.fromJson);
    final isLastPage = videos.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.hexColor('#1a1d29'),
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: COLOR.hexColor('#1a1d29'),
        shadowColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: PagedGridView(
            showNewPageProgressIndicatorAsGridChild: false,
            showNewPageErrorIndicatorAsGridChild: false,
            showNoMoreItemsIndicatorAsGridChild: false,
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.w),
            pagingController: _pagingController,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: 10.5.w,
                crossAxisSpacing: 15.w,
                crossAxisCount: 3,
                childAspectRatio: 108 / 180),
            builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
                noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return CartoonCell(
                video: value,
              );
            }),
          ),
        ),
      ),
    );
  }
}
