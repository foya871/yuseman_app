import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:yuseman_app/api/api.dart';
import 'package:yuseman_app/model/comic_chapter_detail_model/comic_chapter_detail_model.dart';
import 'package:yuseman_app/pages/comics/play/view.dart';
import 'package:yuseman_app/services/user_service.dart';
import 'package:yuseman_app/components/common_permission_alert.dart';

import 'routes.dart';

///带参数跳转统一写这样
extension RoutesParametersJump on GetInterface {
  ///>>>>>>>>>>>>>>>>>>>>>>>>>>home>>>>>>>>>>>>>

  ///小说详情页
  toNovelDetails({required int fictionId}) => toNamed(
        Routes.home_novel_details,
        arguments: {
          'fictionId': fictionId,
        },
        preventDuplicates: false,
      );

  ///小说搜索页
  toNovelTags({required int tagId, required String tagName}) => toNamed(
        Routes.home_novel_tags,
        arguments: {
          'tagId': tagId,
          'tagName': tagName,
        },
      );

  ///小说阅读页
  toNovelReadContent({required int fictionId, required int chapterIndex}) =>
      toNamed(
        Routes.home_novel_contnent,
        arguments: {
          'fictionId': fictionId,
          'chapterIndex': chapterIndex,
        },
      );

  ///许愿当期榜单助力
  toWishRanking({required int currentRanking}) => toNamed(
        Routes.home_wish_most_popular,
        arguments: {
          'currentRanking': currentRanking,
        },
      );

  ///提现页面
  ///[type] (1-余额; 2-金币)
  toWithdrawPage({required int withdrawType}) => toNamed(
        Routes.mine_withdraw,
        arguments: {
          'withdrawType': withdrawType,
        },
      );

  ///<<<<<<<<<<<<<<<<<<<<<<<<<<home<<<<<<<<<<<<<

  ///>>>>>>>>>>>>>>>>>>>>>>>>>>mine>>>>>>>>>>>>>

  ///跳转到 关注 或者 粉丝
  /// [title] 我的关注 || 我的粉丝
  toFollowersOrFans({required String title}) => toNamed(
        Routes.mine_followers_fans,
        parameters: {
          'title': title,
        },
      );

  ///<<<<<<<<<<<<<<<<<<<<<<<<<<mine<<<<<<<<<<<<<

  toAdultGameListByCollection(
          {required int collectionId, required String title}) =>
      toNamed(
        Routes.adultGameListByCollection,
        parameters: {
          'collectionId': collectionId.toString(),
          'title': title,
        },
      );

  toComicListByClassify({required String title, required int classId}) =>
      toNamed(
        Routes.comicListByClassify,
        parameters: {
          'title': title,
          'classId': classId.toString(),
        },
      );

  toComicListByStation({required int stationId, required String stationName}) =>
      toNamed(
        Routes.comicListByStation,
        parameters: {
          'stationId': stationId.toString(),
          'stationName': stationName,
        },
      );

  toComicListByTag({required int tagId, required String tagName}) => toNamed(
        Routes.comicListByTag,
        parameters: {
          'tagId': tagId.toString(),
          'tagName': tagName,
        },
      );

  toComicDetail({required int comicId}) => toNamed(
        Routes.comicDetail,
        parameters: {
          'comicId': comicId.toString(),
        },
      );

  toComicPlay({
    required int comicsId,
    int? chapterId,
  }) async {
    try {
      final result = await Api.getComicDetail(comicsId);

      final isNeedVip = result?.watchCondition == 1;
      final isNeedBuy = result?.watchCondition == 2;

      if (isNeedVip && Get.find<UserService>().isVIP == false) {
        permissionToast(Get.context!,
            desc: "", info: "快去开通VIP吧", oktitle: "开通会员");
        return;
      }

      if (isNeedBuy && result?.buy == false) {
        permissionToast(
          Get.context!,
          desc: "",
          info: "${result?.price}金币立即解锁",
          oktitle: "立即解锁",
          okAction: () async {
            try {
              SmartDialog.showLoading(
                msg: "购买中...",
                alignment: Alignment.center,
              );
              await Api.comicPurchase(comicsId);
              SmartDialog.dismiss();
              SmartDialog.showToast("购买成功", alignment: Alignment.center);
              _jumpToComicPlay(
                  chapterId: chapterId ??
                      (result?.lastWatchChapterId ??
                          result?.chapterList?[0].chapterId ??
                          0),
                  chapters: result?.chapterList ?? []);
            } catch (e) {
              SmartDialog.dismiss();
            }
          },
        );
        return;
      }

      if (chapterId == null &&
          (result?.lastWatchChapterId ?? result?.chapterList?[0].chapterId) ==
              null) {
        return;
      }

      _jumpToComicPlay(
          chapterId: chapterId ??
              (result?.lastWatchChapterId ??
                  result?.chapterList?[0].chapterId ??
                  0),
          chapters: result?.chapterList ?? []);
    } catch (e) {}
  }

  _jumpToComicPlay(
      {required int chapterId,
      required List<ComicChapterDetailModel> chapters}) async {
    Navigator.push(Get.context!, MaterialPageRoute(builder: (context) {
      return ComicPlay(
        chapterId: chapterId,
        chapters: chapters,
      );
    }));
  }

  toComicScored({required int comicId}) => toNamed(
        Routes.comicScored,
        parameters: {
          'comicId': comicId.toString(),
        },
      );
}
