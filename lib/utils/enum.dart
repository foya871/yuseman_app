import 'dart:async';

import 'package:yuseman_app/assets/assets.dart';

typedef ValueCallback<T> = void Function(T);
typedef FutureOrValueCallback<T, F> = FutureOr<F> Function(T);
typedef FutureOrValueCallback2<T, T1, F> = FutureOr<F> Function(T, T1);
typedef FutureOrPredicate = FutureOr<bool?> Function();

// 视频排序
typedef VideoSortType = int;

abstract class VideoSortTypeEnum {
  static const VideoSortType none = 0;
  static const VideoSortType mostPlayed = 1; // 最多观看(播放)
  static const VideoSortType latest = 2; // 最近更新
  static const VideoSortType mostFav = 3; // 最多收藏
}

enum VideoLayout { small, big }

typedef ClassifyMark = int;

abstract class ClassifyMarkEnum {
  static const ClassifyMark none = 0;
  static const ClassifyMark shiPin = 1; // 视频
  static const ClassifyMark anime = 2; // 动漫
}

typedef ClassifyVideoMark = int;

abstract class ClassifyVideoMarkEnum {
  static const ClassifyMark long = 1; // 长视频
  static const ClassifyMark short = 2; // 短视频
}

// 视频和动漫tab 类型
typedef ClassifyType = int;

abstract class ClassifyTypeEnum {
  static const ClassifyType none = -1;
  // 推荐
  static const ClassifyType tuiJian = 1;
  // 最新
  static const ClassifyType latest = 2;
  // 竖版列表
  static const ClassifyType videoVertical = 3;
  // 单列列表
  static const ClassifyType vidoeBig = 4;
  // 频道
  static const ClassifyType station = 5;
  // 女优
  static const ClassifyType actress = 6;
  // 视频(排序tab+切换布局)
  static const ClassifyType videosWithTags = 7;
  // 视频(排序tab+切换布局)
  static const ClassifyType videosWithBloggerCollection = 8;
}

enum StationDetailStyle { none, h2, v3, h1Rank }

// 专题Mark
typedef ChoiceMark = int;

abstract class ChoiceMarkEnum {
  static const ChoiceMark none = 0;
  static const ChoiceMark video = 1; // 视频
  static const ChoiceMark anime = 2; // 动漫
}

// 频道样式
typedef StationType = int;

abstract class StationTypeEnum {
  static const StationType none = 0;
  static const StationType h6 = 1; // 横版六宫格
  static const StationType v6 = 2; // 竖版六宫格(每行2个)
  static const StationType h4WithHead = 3; // 一大四小
  static const StationType h4 = 4; // 横版4宫格
  static const StationType v6Tiny = 5; // 竖版六宫格(每行3个)

  //换一换pageSize
  static int pageSize(StationType type) {
    return switch (type) {
      h6 => 6,
      v6 => 6,
      h4WithHead => 5,
      h4 => 4,
      _ => 0,
    };
  }
}

// 内容号类型
typedef ContentActressType = int;

abstract class ContentTypeActressEnum {
  static const ContentActressType none = 0;
  static const ContentActressType av = 1; // 女优
  static const ContentActressType wh = 2; // 网黄
}

typedef MainTabName = String;

abstract class MainTabNameEnum {
  static const MainTabName home = 'index';
  static const MainTabName anime = 'anime';
  static const MainTabName res = 'res';
  static const MainTabName activity = 'activity';
  static const MainTabName mine = 'mine';
}

typedef AiTabName = String;

abstract class AiTabNameEnum {
  static const AiTabName index = 'index';
  static const AiTabName clothOff = 'clothOff';
  static const AiTabName faceImage = 'faceImage';
  static const AiTabName faceVideo = 'faceVideo';
  static const AiTabName faceCustom = 'faceCustom';
  static const AiTabName clothCustom = 'clothCustom';
}

typedef PaymentType = String;

abstract class PaymentTypeEnum {
  static const PaymentType none = '';
  static const PaymentType balance = '0001';
  static const PaymentType alipay = '1001';
  static const PaymentType wechat = '1002';
  static const PaymentType unionPay = '1003';

  static bool isBalance(PaymentType payment) => payment == balance;
  static bool isAlipay(PaymentType payment) => payment == alipay;
  static bool isWechat(PaymentType payment) => payment == wechat;
  static bool isUnionPay(PaymentType payment) => payment == unionPay;

  static RechType toRechType(PaymentType payment) => switch (payment) {
        balance => RechTypeEnum.balance,
        alipay => RechTypeEnum.alipay,
        wechat => RechTypeEnum.wechat,
        unionPay => RechTypeEnum.unionPay,
        _ => RechTypeEnum.balance,
      };
}

typedef RechType = int;

abstract class RechTypeEnum {
  static const RechType balance = 0; // 余额
  static const RechType alipay = 1; // 支付宝
  static const RechType wechat = 2; // 微信
  static const RechType unionPay = 3; // 云闪付
}

typedef PurType = int;

abstract class PurTypeEnum {
  static const PurType vip = 2;
  static const PurType gold = 3;
  static const PurType ticket = 4;
  static const PurType aiVip = 5;
  static const PurType groupBuy = 5;
}

typedef AdPlaceEnum = String;

/**START, INDEXBANNER, DETAILS_PAGE, VIDEO_LIST_INSERT, PLAY_PAGE */
abstract class AdPlaceNameEnum {
  // ignore: constant_identifier_names 启动页
  static const AdPlaceEnum START = "START";
  // ignore: constant_identifier_names 顶部banner
  static const AdPlaceEnum INDEXBANNER = "INDEXBANNER";

  // ignore: constant_identifier_names 首页弹窗(小图标)
  static const AdPlaceEnum INDEX_POP_ICON = 'INDEX_POP_ICON';
  // ignore: constant_identifier_names 底部横幅
  static const AdPlaceEnum BOTTOM_BANNER = 'BOTTOM_BANNER';
  // ignore: constant_identifier_names 视频暂停
  static const AdPlaceEnum VIDEO_PAUSED = 'VIDEO_PAUSED';

  // ignore: constant_identifier_names  详情页
  static const AdPlaceEnum DETAILS_PAGE = 'DETAILS_PAGE';

  ///播放器
  // ignore: constant_identifier_names
  static const AdPlaceEnum PLAYER = "PLAYER";
  // ignore: constant_identifier_names
  static const AdPlaceEnum CORNER_LEVITATE = "CORNER_LEVITATE";
}

typedef VideoTypeEnum = int;

///视频类型：0-普通视频 1-VIP视频 2-付费视频
abstract class VideoTypeValueEnum {
  // ignore: constant_identifier_names
  static const VideoTypeEnum None = -1;
  // ignore: constant_identifier_names
  static const VideoTypeEnum Commmon = 0;
  // ignore: constant_identifier_names
  static const VideoTypeEnum VIP = 1;
  // ignore: constant_identifier_names
  static const VideoTypeEnum Pay = 2;
}

///不能关于原因 1-无次数 2-需要付费 3-需要vip 4-无粉丝团门票
typedef VideoReasonTypeEnum = int;

abstract class VideoReasonTypeValueEnum {
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum HaveNoTimes = 1;
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum NeedPay = 2;
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum VIP = 3;
}

///关联视频描述类型: 1-点击观看原片 2-点击观看解说版
typedef RSVideoDescType = int;

abstract class RSVideoDescTypeValueEnum {
  // ignore: constant_identifier_names
  static const RSVideoDescType original = 1;
  // ignore: constant_identifier_names
  static const RSVideoDescType speak = 2;
}

// 博主性别
typedef UserGenderType = int;

abstract class UserGenderTypeEnum {
  static const UserGenderType none = 0;
  static const UserGenderType female = 1; // 女
  static const UserGenderType male = 2; // 男
  static const UserGenderType third = 3; // 中性
}

// coverImgMark
typedef CoverImgMark = int;

abstract class CoverImgMarkEnum {
  static const CoverImgMark none = 0;
  static const CoverImgMark zhCaption = 1; // 中字
  static const CoverImgMark wuMa = 2; // 无码
}

// 视频Mark
typedef VideoMarkType = int;

abstract class VideoMarkTypeEnum {
  static const VideoMarkType none = 0;
  static const VideoMarkType long = 1; // 长视频
  static const VideoMarkType short = 2; // 短视频
}

typedef UserUpType = int;

///博主类型 1普通up 2-明星 3-出品方
abstract class UserUpTypeEnum {
  static const UserUpType common = 1;
  static const UserUpType star = 2;
  static const UserUpType producer = 3;
}

typedef VipType = int;

/// VIP 类型
abstract class VipTypeEnum {
  static const VipType none = 0;
  // static const VipType  trial = 1; // 体验
  // static const VipType  qianWang = 2;
  // static const VipType lld = 5; // 萝莉岛
  static const VipType max = 8; // 至尊
}

/// AI绘画tab页样式
typedef AiDrawPromptShowType = int;

abstract class AiDrawPromptShowTypeEnum {
  static const AiDrawPromptShowType none = 0;
  static const AiDrawPromptShowType text = 1; // warp text
  static const AiDrawPromptShowType image = 2; // 一排三个图片
}

// AI 脱衣类型
typedef AiClothType = int;

abstract class AiClothTypeEnum {
  static const AiClothType none = 0;
  static const AiClothType shangYi = 1; // 掀起上衣
  static const AiClothType biJiNi = 2; // 比基尼
  static const AiClothType shaQun = 3; // 透明纱裙
  static const AiClothType qiPao = 4; // 透明旗袍
}

// AI 换脸
typedef AiFaceClassifyType = int;

abstract class AiFaceClassifyTypeEnum {
  static const AiFaceClassifyType none = 0;
  static const AiFaceClassifyType image = 1; // 图片
  static const AiFaceClassifyType video = 2; // 视频
}

// AI 申诉状态
typedef AiAppealType = int;

abstract class AiAppealTypeEnum {
  static const AiAppealType none = 0; //未申诉
  static const AiAppealType appeal = 1; // 申诉
  static const AiAppealType repainting = 2; // 重绘中
  static const AiAppealType repaintOk = 3; // 重绘完成
  static const AiAppealType reapintFail = 4; // 重绘失败
  static const AiAppealType reject = 5; // 驳回
  static const AiAppealType kf = 6; // 转人工处理
  static const AiAppealType kfDone = 7; // 人工完成

  static String name(AiAppealType? type) => switch (type) {
        none => '申诉', // 这里状态是未申诉，显示为申诉
        appeal => '申诉中',
        repainting => '重绘中',
        repaintOk => '完成',
        reapintFail => '失败',
        reject => '驳回',
        kf => '人工处理',
        kfDone => '',
        _ => ''
      };
}

// 服务器有4种状态, 前端只有3种状态
enum AiRecordClientStatus { none, making, success, error }

// AI 记录状态
typedef AiRecordStatus = String;

abstract class AiRecordStatusEnum {
  static const AiRecordStatus none = '';
  static const AiRecordStatus send = 'send'; // 发送中
  static const AiRecordStatus received = 'received'; // 处理中
  static const AiRecordStatus success = 'success'; // 成功
  static const AiRecordStatus error = 'error'; // 失败

  static AiRecordClientStatus to(AiRecordStatus status) {
    return switch (status) {
      send => AiRecordClientStatus.making,
      received => AiRecordClientStatus.making,
      success => AiRecordClientStatus.success,
      error => AiRecordClientStatus.error,
      _ => AiRecordClientStatus.none,
    };
  }
}

// AI消耗类型
enum AiCostType { fail, num, gold }

//会员标识
abstract class VipResourceEnum {
  static String getResource(int type) {
    return type == 2
        ? Assets.shallowNetwork
        : type == 5
            ? Assets.loliIsland
            : Assets.loliIsland;
  }
}

// 签到奖励状态
typedef CheckInRewardStatus = int;

abstract class CheckInRewardStatusEnum {
  static const CheckInRewardStatus none = -99;
  static const CheckInRewardStatus notGranted = -1; // 未发放
  static const CheckInRewardStatus granted = 0; // 待领取
  static const CheckInRewardStatus received = 1; // 已兑换
}
