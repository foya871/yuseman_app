/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:24:29
 * @LastEditTime: 2024-10-16 19:13:06
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /yuseman_app/lib/src/model/user/user_info_model.dart
 */
import 'package:hive/hive.dart';
import 'package:json2dart_safe/json2dart.dart';

import 'package:yuseman_app/utils/enum.dart';

@HiveType(typeId: 12)
class UserInfo extends HiveObject {
  String? account;
  int? adultGameFreeNum;
  int? aiNum;
  int? aiMovie;
  String? area;
  bool? attentionHe;
  String? bgImg;
  String? bgImgReview;
  int? bgImgStatus;
  bool? bindAccount;
  bool? blogger;
  int? bu;
  String? bust;
  String? cityName;
  String? expiredAIVip;
  String? expiredGold;
  String? expiredVip;
  int? favoritesNum;
  bool? forbiddenWord;
  String? freeVip;
  int? freeWatches;
  bool? gameVip;
  int? gender;
  int? goldWatchNum;
  int? usedGoldWatchNum;
  String? imgDomain;
  String? inviteCode;
  int? inviteUserNum;
  int? level;
  int? likedNum;

////登陆状态 1-登陆中 2-已退出
  int? loginStatus;
  String? logo;
  String? mobile;
  String? nickName;
  int? noticeNotReadNum;
  String? personSign;
  int? playNum;
  String? proxyCode;
  int? proxyGrade;
  bool? recharge;
  String? token;
  int? ua;
  UserUpType? upType;
  int? userId;
  double? vipGoldVideoDis;
  int? vipType;
  int? watched;
  int? workNum;
  bool? isInterest;
  int? dynNum; //帖子数
  int? longVideoNum; //长视频数
  int? shortVideoNum; //短视频数
  int? infoNum; //资讯数
  int? modifyNum; //剩余修改次数
  int? giveGoldWatchNum; //观影券数量
  int? subscribesMonthNum; //订阅券数量-月
  int? subscribesQuarterNum; //订阅券数量-季
  int? subscribesYearNum; //订阅券数量-年
  int? meetTicketsNum; //约炮券数量

  int? worksScore;
  int? subscribeNum;
  int? subscribeWorkNum; //用户付费作品数
  bool? isAuthentication;

  UserInfo({
    this.account,
    this.adultGameFreeNum,
    this.aiNum,
    this.aiMovie,
    this.area,
    this.attentionHe,
    this.bgImg,
    this.bgImgReview,
    this.bgImgStatus,
    this.bindAccount,
    this.blogger,
    this.bu,
    this.bust,
    this.cityName,
    this.expiredAIVip,
    this.expiredGold,
    this.expiredVip,
    this.favoritesNum,
    this.forbiddenWord,
    this.freeVip,
    this.freeWatches,
    this.gameVip,
    this.gender,
    this.goldWatchNum,
    this.imgDomain,
    this.inviteCode,
    this.inviteUserNum,
    this.level,
    this.likedNum,
    this.loginStatus,
    this.logo,
    this.mobile,
    this.nickName,
    this.noticeNotReadNum,
    this.personSign,
    this.playNum,
    this.proxyCode,
    this.proxyGrade,
    this.recharge,
    this.token,
    this.ua,
    this.upType,
    this.userId,
    this.vipGoldVideoDis,
    this.vipType,
    this.watched,
    this.workNum,
    this.isInterest,
    this.dynNum,
    this.longVideoNum,
    this.shortVideoNum,
    this.infoNum,
    this.worksScore,
    this.subscribeNum,
    this.subscribeWorkNum,
    this.isAuthentication,
    this.modifyNum,
    this.giveGoldWatchNum,
    this.usedGoldWatchNum,
    this.subscribesMonthNum,
    this.subscribesQuarterNum,
    this.subscribesYearNum,
    this.meetTicketsNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('account', account)
      ..put('adultGameFreeNum', adultGameFreeNum)
      ..put('aiNum', aiNum)
      ..put('aiMovie', aiMovie)
      ..put('area', area)
      ..put('attentionHe', attentionHe)
      ..put('bgImg', bgImg)
      ..put('bgImgReview', bgImgReview)
      ..put('bgImgStatus', bgImgStatus)
      ..put('bindAccount', bindAccount)
      ..put('blogger', blogger)
      ..put('bu', bu)
      ..put('bust', bust)
      ..put('cityName', cityName)
      ..put('expiredAIVip', expiredAIVip)
      ..put('expiredGold', expiredGold)
      ..put('expiredVip', expiredVip)
      ..put('favoritesNum', favoritesNum)
      ..put('forbiddenWord', forbiddenWord)
      ..put('freeVip', freeVip)
      ..put('freeWatches', freeWatches)
      ..put('gameVip', gameVip)
      ..put('gender', gender)
      ..put('goldWatchNum', goldWatchNum)
      ..put('imgDomain', imgDomain)
      ..put('inviteCode', inviteCode)
      ..put('inviteUserNum', inviteUserNum)
      ..put('level', level)
      ..put('likedNum', likedNum)
      ..put('loginStatus', loginStatus)
      ..put('logo', logo)
      ..put('mobile', mobile)
      ..put('nickName', nickName)
      ..put('noticeNotReadNum', noticeNotReadNum)
      ..put('personSign', personSign)
      ..put('playNum', playNum)
      ..put('proxyCode', proxyCode)
      ..put('proxyGrade', proxyGrade)
      ..put('recharge', recharge)
      ..put('token', token)
      ..put('ua', ua)
      ..put('upType', upType)
      ..put('userId', userId)
      ..put('vipGoldVideoDis', vipGoldVideoDis)
      ..put('vipType', vipType)
      ..put('watched', watched)
      ..put('workNum', workNum)
      ..put('isInterest', workNum)
      ..put('dynNum', dynNum)
      ..put('longVideoNum', longVideoNum)
      ..put('shortVideoNum', shortVideoNum)
      ..put('worksScore', worksScore)
      ..put('subscribeNum', subscribeNum)
      ..put('subscribeWorkNum', subscribeWorkNum)
      ..put('isAuthentication', isAuthentication)
      ..put('infoNum', infoNum)
      ..put('infoNum', infoNum)
      ..put('infoNum', modifyNum)
      ..put('giveGoldWatchNum', giveGoldWatchNum)
      ..put('usedGoldWatchNum', usedGoldWatchNum)
      ..put('subscribesMonthNum', subscribesMonthNum)
      ..put('subscribesQuarterNum', subscribesQuarterNum)
      ..put('subscribesYearNum', subscribesYearNum)
      ..put('meetTicketsNum', meetTicketsNum);
  }

  UserInfo.fromJson(Map<String, dynamic> json) {
    account = json.asString('account');
    adultGameFreeNum = json.asInt('adultGameFreeNum');
    aiNum = json.asInt('aiNum');
    aiMovie = json.asInt('aiMovie');
    area = json.asString('area');
    attentionHe = json.asBool('attentionHe');
    bgImg = json.asString('bgImg');
    bgImgReview = json.asString('bgImgReview');
    bgImgStatus = json.asInt('bgImgStatus');
    bindAccount = json.asBool('bindAccount');
    blogger = json.asBool('blogger');
    bu = json.asInt('bu');
    bust = json.asString('bust');
    cityName = json.asString('cityName');
    expiredAIVip = json.asString('expiredAIVip');
    expiredGold = json.asString('expiredGold');
    expiredVip = json.asString('expiredVip');
    favoritesNum = json.asInt('favoritesNum');
    forbiddenWord = json.asBool('forbiddenWord');
    freeVip = json.asString('freeVip');
    freeWatches = json.asInt('freeWatches');
    gameVip = json.asBool('gameVip');
    gender = json.asInt('gender');
    goldWatchNum = json.asInt('goldWatchNum');
    imgDomain = json.asString('imgDomain');
    inviteCode = json.asString('inviteCode');
    inviteUserNum = json.asInt('inviteUserNum');
    level = json.asInt('level');
    likedNum = json.asInt('likedNum');
    loginStatus = json.asInt('loginStatus');
    logo = json.asString('logo');
    mobile = json.asString('mobile');
    nickName = json.asString('nickName');
    noticeNotReadNum = json.asInt('noticeNotReadNum');
    personSign = json.asString('personSign');
    playNum = json.asInt('playNum');
    proxyCode = json.asString('proxyCode');
    proxyGrade = json.asInt('proxyGrade');
    recharge = json.asBool('recharge');
    token = json.asString('token');
    ua = json.asInt('ua');
    upType = json.asInt('upType');
    userId = json.asInt('userId');
    vipGoldVideoDis = json.asDouble('vipGoldVideoDis');
    vipType = json.asInt('vipType');
    watched = json.asInt('watched');
    workNum = json.asInt('workNum');
    isInterest = json.asBool('isInterest');
    dynNum = json.asInt('dynNum');
    longVideoNum = json.asInt('longVideoNum');
    shortVideoNum = json.asInt('shortVideoNum');
    infoNum = json.asInt('infoNum');
    worksScore = json.asInt('worksScore');
    subscribeNum = json.asInt('subscribeNum');
    subscribeWorkNum = json.asInt('subscribeWorkNum');
    isAuthentication = json.asBool('isAuthentication');
    modifyNum = json.asInt('modifyNum');
    giveGoldWatchNum = json.asInt('giveGoldWatchNum');
    usedGoldWatchNum = json.asInt('usedGoldWatchNum');
    subscribesMonthNum = json.asInt('subscribesMonthNum');
    subscribesQuarterNum = json.asInt('subscribesQuarterNum');
    subscribesYearNum = json.asInt('subscribesYearNum');
    meetTicketsNum = json.asInt('meetTicketsNum');
  }

  static UserInfo toBean(Map<String, dynamic> json) => UserInfo.fromJson(json);
}
