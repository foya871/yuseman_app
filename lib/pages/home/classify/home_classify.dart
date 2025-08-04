import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/classify/classify_models.dart';
import 'package:yuseman_app/model/comics/comics_classify.dart';
import 'package:yuseman_app/model/novel/novel_classify_model.dart';
import 'package:yuseman_app/pages/home/classify/home_classify_cartoon.dart';
import 'package:yuseman_app/pages/home/classify/home_classify_comics.dart';
import 'package:yuseman_app/pages/home/classify/home_classify_novel.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/http/api_service.dart';

class HomeClassify extends StatefulWidget {
  final int type;
  const HomeClassify({super.key, required this.type});

  @override
  State<StatefulWidget> createState() => _HomeClassify();
}

class _HomeClassify extends State<HomeClassify>
    with SingleTickerProviderStateMixin {
  ValueNotifier<int> classifyId = ValueNotifier(0);
  late TabController tabController;
  final _tabs = [
    {
      'name': '最新',
      'type': 1,
    },
    {
      'name': '推荐',
      'type': 2,
    },
    {
      'name': '人气',
      'type': 3,
    },
  ];

  String initTitle() {
    /// 0123 漫画 动漫 有声漫 小说

    switch (widget.type) {
      case 0:
        return '漫画分类';
      case 1:
        return '动漫分类';
      case 2:
        return '动漫分类';
      case 3:
        return '小说分类';
      default:
        return '禁区分类';
    }
  }

  List<ClassifyModel> cartoonClassifys = [];
  List<ComicsClassifyModel> comicsClassifys = [];
  List<NovelClassifyModel> novelClassifys = [];

  Future _initCartoonClassifyData() async {
    final resp = await httpInstance.get<ClassifyModel>(
        url: 'video/tags/list',
        queryMap: {'mark': 2, 'classifyFlag': true},
        complete: ClassifyModel.fromJson);
    if (resp != null) {
      setState(() {
        cartoonClassifys = resp;
      });
    }
  }

  Future _initComicsClassifyData() async {
    final resp = await httpInstance.get<ComicsClassifyModel>(
        url: 'comics/other/tagList',
        complete: ComicsClassifyModel.fromJson,
        queryMap: {'classifyFlag': true});
    if (resp != null) {
      setState(() {
        comicsClassifys = resp;
      });
    }
  }

  Future _initNovelClassifyData() async {
    final resp = await Api.getNovelCategories();

    setState(() {
      novelClassifys = resp;
    });
  }

  Widget initType(int orderType) {
    if (widget.type == 0) {
      if (comicsClassifys.isEmpty) return const SizedBox.shrink();
      return HomeClassifyComics(
          orderType: orderType, classifys: comicsClassifys);
    }
    if (widget.type == 1 || widget.type == 2) {
      if (cartoonClassifys.isEmpty) return const SizedBox.shrink();
      return HomeClassifyCartoon(
          orderType: orderType, classifys: cartoonClassifys);
    }
    if (widget.type == 3) {
      if (novelClassifys.isEmpty) return const SizedBox.shrink();
      return HomeClassifyNovel(orderType: orderType, classifys: novelClassifys);
    }
    return const SizedBox.shrink();
  }

  @override
  void initState() {
    tabController = TabController(
      length: _tabs.length,
      vsync: this,
    );
    if (widget.type == 0) {
      _initComicsClassifyData();
    }
    if (widget.type == 1) {
      _initCartoonClassifyData();
    }
    if (widget.type == 2) {
      _initNovelClassifyData();
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
            backgroundColor: COLOR.hexColor('#1a1d29'),
            appBar: AppBar(
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              shadowColor: Colors.transparent,
              iconTheme: const IconThemeData(color: Colors.white),
              title: Text(
                initTitle(),
                style: const TextStyle(color: Colors.white),
              ),
              bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(kToolbarHeight),
                  child: TabBar(
                      tabAlignment: TabAlignment.center,
                      isScrollable: true,
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.white,
                      indicatorColor: Colors.transparent,
                      labelStyle: TextStyle(
                          fontSize: 15.w, fontWeight: FontWeight.w600),
                      unselectedLabelStyle: TextStyle(
                        fontSize: 15.w,
                      ),
                      dividerColor: Colors.transparent,
                      controller: tabController,
                      padding: EdgeInsets.only(left: 15.w, right: 15.w),
                      labelPadding: const EdgeInsets.all(0),
                      indicator: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/comics/bg_sort_type.png"),
                        ),
                      ),
                      tabs: _tabs
                          .map((v) => Tab(
                                child: Container(
                                  alignment: const Alignment(0, -0.3),
                                  width: 75.w,
                                  height: 41.5.w,
                                  child: Text('${v['name']}'),
                                ),
                              ))
                          .toList())),
            ),
            body: Container(
                clipBehavior: Clip.hardEdge,
                padding: EdgeInsets.only(top: 14.w),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(14.w),
                        topRight: Radius.circular(14.w))),
                child: TabBarView(
                  controller: tabController,
                  children: _tabs.map((v) {
                    return initType(
                      v['type'] as int,
                    );
                  }).toList(),
                ))));
  }
}
