import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/comic_chapter_detail_model/comic_chapter_detail_model.dart';
import 'package:yuseman_app/model/comics/comics_chapter.dart';
import 'package:yuseman_app/modules/comic_chapters_menu/view.dart';

import 'package:yuseman_app/routes/routes.dart';

import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/extension.dart';
import 'package:yuseman_app/generate/app_image_path.dart';

class ComicPlay extends StatefulWidget {
  final int chapterId;
  final List<ComicChapterDetailModel> chapters;
  const ComicPlay({super.key, required this.chapterId, required this.chapters});

  @override
  State<ComicPlay> createState() => _ComicPlayState();
}

class _ComicPlayState extends State<ComicPlay> {
  ComicsChapterModel chapter = ComicsChapterModel.fromJson({});
  final ScrollController _scrollController = ScrollController();
  List<ComicChapterDetailModel> chapters = [];
  int activeChapter = 0;
  ValueNotifier<bool> show = ValueNotifier(true);
  ValueNotifier<bool> loading = ValueNotifier(true);

  double scrollTop = 0;

  String chapterMenuDialogTag =
      'dialog_${DateTime.now().millisecondsSinceEpoch}_tag';

  void _onCloseMenu() {
    SmartDialog.dismiss(tag: chapterMenuDialogTag);
  }

  Future initdata(int chapterId) async {
    loading.value = true;
    final details = await httpInstance.get<ComicsChapterModel>(
        url: '/comics/base/chapterInfo',
        queryMap: {'chapterId': chapterId},
        complete: ComicsChapterModel.fromJson);
    if (details != null) {
      chapter = details;
      loading.value = false;
    }
  }

  @override
  void initState() {
    chapters = widget.chapters;
    activeChapter =
        widget.chapters.indexWhere((v) => v.chapterId == widget.chapterId);
    initdata(widget.chapterId);
    _scrollController.addListener(() {
      if (_scrollController.offset - scrollTop > 0) {
        if (show.value = false) return;
        show.value = false;
      }
      if (_scrollController.offset - scrollTop < 0) {
        if (show.value = true) return;
        show.value = true;
      }
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (show.value = true) return;
        show.value = true;
      }
      scrollTop = _scrollController.offset;
    });
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void checkChapter(int v) {
    _scrollController.animateTo(0,
        duration: const Duration(milliseconds: 100), curve: Curves.bounceIn);
    activeChapter += v;
    int chapterId = chapters[activeChapter].chapterId ?? widget.chapterId;
    initdata(chapterId);
  }

  Widget buildBtn(String str, int type) {
    if (chapters.isEmpty) return const SizedBox.shrink();
    return ElevatedButton(
        onPressed: () {
          if (type == 1) {
            //上一章
            if (activeChapter == 0) {
              EasyToast.show('当前为第一章');
              return;
            }
            checkChapter(-1);
          } else if (type == 2) {
            //目录
            SmartDialog.show(
              builder: (context) {
                return ComicChaptersMenuView(
                    tag: chapterMenuDialogTag,
                    comicId: chapter.comicsId ?? 0,
                    close: _onCloseMenu,
                    isPlay: true,
                    checkChapter: (v) {
                      initdata(v);
                      _onCloseMenu();
                    });
              },
              alignment: Alignment.bottomCenter,
              tag: chapterMenuDialogTag,
            );
          } else {
            //下一章
            if (activeChapter == chapters.length - 1) {
              EasyToast.show('当前为最后一章');
              return;
            }
            checkChapter(1);
          }
        },
        style: ElevatedButton.styleFrom(
            minimumSize: Size(100.w, 40.w), backgroundColor: Colors.white),
        child: Row(
          children: [
            type == 2
                ? Image.asset(
                    'assets/comics/ic_mulu.png',
                    width: 22.w,
                  ).marginRight(5.w)
                : const SizedBox.shrink(),
            Text(
              str,
              style: TextStyle(color: Colors.black, fontSize: 12.w),
            )
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: loading,
        builder: (context, value, child) {
          return value
              ? const BaseLoadingWidget()
              : Scaffold(
                  extendBodyBehindAppBar: true,
                  backgroundColor: Colors.white,
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.centerDocked,
                  floatingActionButton: ValueListenableBuilder(
                      valueListenable: show,
                      builder: (context, value1, child) {
                        return Visibility(
                            visible: value1,
                            child: Container(
                              margin: EdgeInsets.only(
                                  bottom: kIsWeb ? 34.w : 0,
                                  left: 15.w,
                                  right: 15.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  buildBtn('上一章', 1),
                                  buildBtn('目录', 2),
                                  buildBtn('下一章', 3),
                                ],
                              ),
                            ));
                      }),
                  body: CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      SliverAppBar(
                        backgroundColor: Colors.white,
                        title: Container(
                          alignment: Alignment.center,
                          width: 170.w,
                          child: Text(
                            '${chapter.chapterTitle}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        floating: true,
                        actions: [
                          Image.asset(
                            AppImagePath.icons_share_black,
                            width: 22.w,
                          ).paddingRight(15.w).onOpaqueTap(() {
                            Get.toShare();
                          }),
                        ],
                      ),
                      SliverList.builder(
                          itemCount: chapter.imgList!.length,
                          itemBuilder: (context, index) {
                            return ImageView(
                              chapter.imgList![index],
                              minHeight: 200.w,
                            ).paddingTop(0);
                          }),
                      SliverPadding(padding: EdgeInsets.only(bottom: 34.w))
                    ],
                  ));
        });
  }
}
