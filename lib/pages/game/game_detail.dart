/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-25 11:07:03
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-19 18:47:09
 * @FilePath: /yuseman_app/lib/app/pages/game/game_detail.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/model/game/adult_game_model.dart';
import 'package:yuseman_app/routes/routes.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/theme/color.dart';
import 'package:yuseman_app/components/base_page/base_loading_widget.dart';
import 'package:yuseman_app/components/common_permission_alert.dart';
import 'package:yuseman_app/components/diolog/loading/loading_view.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/components/image_view.dart';
import 'package:yuseman_app/http/api_code.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/http/base_repsponse_model.dart';
import 'package:yuseman_app/utils/extension.dart';

class GameDetail extends StatefulWidget {
  final int id;
  const GameDetail({super.key, required this.id});

  @override
  State<StatefulWidget> createState() => _GameDetail();
}

class _GameDetail extends State<GameDetail> {
  AdultGameModel gameInfo = AdultGameModel.fromJson({});
  ScrollController scrollController = ScrollController();
  var userInfo = Get.find<UserService>();
  bool loading = true;
  ValueNotifier<bool> showTitle = ValueNotifier(false);
  Future _initData() async {
    final result = await httpInstance.get<AdultGameModel>(
        url: 'adultgame/gameDetail',
        queryMap: {
          'id': widget.id,
        },
        complete: AdultGameModel.fromJson);
    if (result != null) {
      setState(() {
        gameInfo = result;
        loading = false;
      });
    }
  }

  Future buyGame() async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          try {
            final result = await httpInstance.post<AdultGameModel>(
                url: 'adultgame/buyGame',
                body: {
                  'gameId': widget.id,
                },
                complete: AdultGameModel.fromJson);
            if (result != null) {
              setState(() {
                EasyToast.show('解锁成功');
                gameInfo = result;
              });
            }
          } catch (e) {
            if (e is BaseRespModel) {
              final code = e.code ?? 200;
              if (code == ApiCode.goldLack) {
                permissionToast(Get.context!,
                    title: '解锁失败',
                    desc: "金币不足",
                    info: "前往充值金币",
                    okAction: () => Get.toWallet());
              }
            }
          }
        });
  }

  @override
  void initState() {
    _initData();
    _onScroll();
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    scrollController.addListener(() {
      if (scrollController.offset >= 200.w) {
        showTitle.value = true;
      } else {
        showTitle.value = false;
      }
    });
  }

  Widget buildHeader() {
    return Stack(
      children: [
        SizedBox(
          width: 375.w,
          height: 163.w,
          child: ImageView(gameInfo.backImg ?? ''),
        ),
        Positioned(
            bottom: 0,
            child: Container(
              width: 375.w,
              height: 14.w,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.w),
                      topRight: Radius.circular(14.w))),
            )),
      ],
    );
  }

  Widget buildTitle() {
    return SizedBox(
      width: 275.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 160.w,
            child: Text(
              '${gameInfo.gameName}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            children: [
              Text(
                '下载',
                style:
                    TextStyle(fontSize: 13.w, color: COLOR.hexColor('#9f9f9f')),
              ),
              Text(
                '${gameInfo.buyNum}',
                style:
                    TextStyle(color: COLOR.hexColor('#36a5e9'), fontSize: 15.w),
              ),
              Text('次',
                  style: TextStyle(
                      fontSize: 13.w, color: COLOR.hexColor('#9f9f9f')))
            ],
          )
        ],
      ),
    );
  }

  String initType() {
    if (gameInfo.hostType == 0) return '电脑版/安卓版';
    if (gameInfo.hostType == 1) return '安卓版';

    if (gameInfo.hostType == 2) return '电脑版';
    return '';
  }

  Widget buildTag() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        gameInfo.tag != null
            ? Row(
                children: gameInfo.tag!.map((v) {
                  return Container(
                    height: 15.w,
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    margin: EdgeInsets.only(right: 5.w),
                    decoration: BoxDecoration(color: COLOR.hexColor('#ffe6d8')),
                    child: Text(v),
                  );
                }).toList(),
              )
            : const SizedBox.shrink(),
        Text(
          '主机类型：${initType()}',
          style: TextStyle(color: COLOR.hexColor('#333')),
        )
      ],
    );
  }

  Widget buildDesc() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 60.w,
          height: 60.w,
          margin: EdgeInsets.only(right: 10.w),
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
          child: ImageView(gameInfo.coverPicture ?? ""),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [buildTitle(), buildTag()],
        )
      ],
    ).paddingHorizontal(15.w);
  }

  Widget buildDesc1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '游戏简介',
          style: TextStyle(fontSize: 12.w),
        ),
        Padding(padding: EdgeInsets.only(bottom: 5.w)),
        Text(
          '${gameInfo.gameIntroduction}',
          style: TextStyle(color: COLOR.hexColor('#8e8e93'), fontSize: 12.w),
        )
      ],
    ).padding(EdgeInsets.all(15.w));
  }

  Widget buildImages() {
    if (gameInfo.publicityList == null) return const SizedBox.shrink().sliver;

    return SliverList.builder(
        itemCount: gameInfo.publicityList!.length,
        itemBuilder: (context, idx) {
          return Container(
            height: 175.w,
            margin: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 10.w),
            clipBehavior: Clip.hardEdge,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
            child: ImageView(gameInfo.publicityList![idx]),
          );
        });
  }

  Widget buildText(String str) {
    return Text(
      str,
      style: TextStyle(
          color: COLOR.hexColor('#36241f'),
          fontWeight: FontWeight.w600,
          fontSize: 16.w),
    );
  }

  Widget buildFloatBtnText() {
    if (gameInfo.isLock == true) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildText('复制链接'),
          Padding(padding: EdgeInsets.only(left: 5.w)),
          Image.asset(
            'assets/game/game_copy.png',
            width: 13.w,
          )
        ],
      );
    } else if (gameInfo.vipType == 3) {
      return buildText('${gameInfo.priceGold}金币 立即解锁');
    } else {
      return buildText('VIP 立即解锁');
    }
  }

  void gamePermission() {
    if (gameInfo.isLock == true) {
      var link = gameInfo.pcDownUrl;
      if (link == null || link.isEmpty) {
        link = gameInfo.downUrl ?? '';
      }
      Clipboard.setData(ClipboardData(text: link));
      EasyToast.show('复制成功');
      return;
    }
    buyGame();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const BaseLoadingWidget();
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: ValueListenableBuilder(
              valueListenable: showTitle,
              builder: (context, value, child) {
                return AppBar(
                  titleSpacing: 0,
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  title: Text('${value ? gameInfo.gameName : ''}'),
                  backgroundColor: value ? Colors.white : Colors.transparent,
                );
              })),
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          buildHeader().sliver,
          buildDesc().sliver,
          buildDesc1().sliver,
          buildImages()
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
              width: 345.w,
              height: 46.w,
              alignment: Alignment.center,
              margin: EdgeInsets.only(bottom: kIsWeb ? 34.w : 0),
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/game/game_btn.png'))),
              child: buildFloatBtnText())
          .onTap(() {
        gamePermission();
      }),
    );
  }
}
