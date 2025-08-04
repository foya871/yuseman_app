import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_detail_model/comic_detail_model.dart';
import 'package:yuseman_app/routes/routes_parameters_jump.dart';

class ComicChaptersMenuView extends StatefulWidget {
  const ComicChaptersMenuView({
    super.key,
    required this.comicId,
    required this.tag,
    required this.close,
    this.isPlay = false,
    this.checkChapter,
  });

  final int comicId;

  final String tag;
  final bool isPlay;
  final Function close;
  final Function? checkChapter;

  @override
  State<ComicChaptersMenuView> createState() => _ComicChaptersMenuViewState();
}

class _ComicChaptersMenuViewState extends State<ComicChaptersMenuView> {
  bool isListStyle = false;

  ComicDetailModel? comicDetail;

  bool get _isVip => comicDetail?.watchCondition == 1;

  @override
  void initState() {
    super.initState();
    _initComicDetail();
  }

  void _initComicDetail() async {
    final result = await Api.getComicDetail(widget.comicId);
    if (result != null) {
      comicDetail = result;
      setState(() {});
    }
  }

  void _onTapListStyle() {
    isListStyle = !isListStyle;
    setState(() {});
  }

  void _onTapChapter(int index) {
    if (comicDetail?.chapterList?.isEmpty ?? true) return;
    if (index < 0 || index >= (comicDetail?.chapterList?.length ?? 0)) return;
    final chapter = comicDetail?.chapterList?[index];
    if (chapter == null) return;
    if (widget.isPlay) {
      widget.checkChapter!(chapter.chapterId);
    } else {
      Get.toComicPlay(
        comicsId: comicDetail!.comicsId!,
        chapterId: chapter.chapterId!,
      );

      widget.close();
    }
  }

  Widget _buildCloseButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            widget.close();
          },
          child: Container(
            width: 25.w,
            height: 25.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.5.w),
              border: Border.all(color: const Color(0xffffffff), width: 2.w),
            ),
            child: Center(
              child: Icon(
                Icons.close,
                color: const Color(0xffffffff),
                weight: 2.w,
              ),
            ),
          ),
        ),
        SizedBox(width: 15.w),
      ],
    );
  }

  Widget _buildComicInfos() {
    return Row(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "全部章节(${comicDetail?.chapterNewNum})",
                style: TextStyle(fontSize: 18.w, fontWeight: FontWeight.w600),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(width: 5.w),
              Text(
                "${comicDetail?.isEnd ?? false ? "已完结" : "连载中·更新到"}${comicDetail?.chapterNewNum}话",
                style:
                    TextStyle(fontSize: 15.w, color: const Color(0xff36a5e9)),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: _onTapListStyle,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                isListStyle ? "列表" : "略缩",
                style:
                    TextStyle(fontSize: 12.w, color: const Color(0xff999999)),
              ),
              SizedBox(width: 5.w),
              Image.asset(
                isListStyle
                    ? "assets/comics/bg_menu_list_style.png"
                    : "assets/comics/bg_menu_card_style.png",
                width: 15.w,
                height: 15.w,
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildLocationIcon() {
    return Container(
      padding: EdgeInsets.only(right: 5.w),
      child: Image.asset(
        "assets/comics/bg_chapter_location.png",
        width: 15.w,
        height: 15.w,
      ),
    );
  }

  Widget _buildIsNewIcon() {
    return isListStyle
        ? Image.asset("assets/comics/ic_chapter_new.png",
            width: 28.w, height: 16.w)
        : Container(
            width: 5.w,
            height: 5.w,
            decoration: BoxDecoration(
              color: const Color(0xfff57266),
              borderRadius: BorderRadius.circular(2.5.w),
            ),
          );
  }

  Widget _buildChapterTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontSize: 15.w, color: const Color(0xff000000)),
    );
  }

  Widget _buildVIPIcon() {
    double size = isListStyle ? 22.w : 15.w;
    return Container(
      padding: EdgeInsets.only(left: 5.w),
      child: Image.asset("assets/comics/ic_chpater_vip.png",
          width: size, height: size),
    );
  }

  Widget _buildChapterItemListStyle(int index) {
    final chapter = comicDetail?.chapterList?[index];

    final isLastWatchChapter =
        comicDetail?.lastWatchChapterId == chapter?.chapterId;

    final isNewChapter = chapter?.chapterNum == comicDetail?.chapterNewNum;

    return Row(
      children: [
        if (isLastWatchChapter) _buildLocationIcon(),
        if (_isVip && !isLastWatchChapter) _buildVIPIcon(),
        _buildChapterTitle(chapter?.chapterTitle ?? ''),
        if (isNewChapter)
          Padding(
            padding: EdgeInsets.only(left: 5.w),
            child: _buildIsNewIcon(),
          ),
      ],
    );
  }

  Widget _buildChapterList() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 20.w),
      child: Column(
        children: List.generate(
          comicDetail?.chapterList?.length ?? 0,
          (index) => Padding(
            padding: EdgeInsets.only(bottom: 20.w),
            child: GestureDetector(
              onTap: () => _onTapChapter(index),
              child: _buildChapterItemListStyle(index),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChapterItemCardStyle(int index) {
    final chapter = comicDetail?.chapterList?[index];

    final isLastWatchChapter =
        comicDetail?.lastWatchChapterId == chapter?.chapterId;

    final isNewChapter = chapter?.chapterNum == comicDetail?.chapterNewNum;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xffededed),
        borderRadius: BorderRadius.circular(2.w),
        border: Border.all(
          color: isLastWatchChapter
              ? const Color(0xfff57266)
              : const Color(0xffededed),
          width: 1.w,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Center(
              child: Text("${index + 1}"),
            ),
          ),
          if (_isVip)
            Positioned(top: -4.5.w, right: -4.5.w, child: _buildVIPIcon()),
          if (isNewChapter)
            Positioned(
              top: 1.5.w,
              left: 1.5.w,
              child: _buildIsNewIcon(),
            ),
        ],
      ),
    );
  }

  Widget _buildChapterCardList() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.w),
      child: MasonryGridView.builder(
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 8,
        ),
        padding: const EdgeInsets.all(0),
        mainAxisSpacing: 16.5.w,
        crossAxisSpacing: 12.5.w,
        // controller: _scrollController,
        // primary: true,
        itemCount: comicDetail?.chapterList?.length ?? 0,
        shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () => _onTapChapter(index),
            child: _buildChapterItemCardStyle(index),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 2,
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildCloseButton(),
          SizedBox(height: 10.w),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
              decoration: BoxDecoration(
                color: const Color(0xffffffff),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15.w),
                  topRight: Radius.circular(15.w),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildComicInfos(),
                  SizedBox(height: 16.w),
                  Flexible(
                      child: isListStyle
                          ? _buildChapterList()
                          : _buildChapterCardList()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
