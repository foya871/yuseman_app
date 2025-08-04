import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/model/engagement/engagement_video_model.dart';

class EngagementModel {
  String? cityName; //所属城市
  String? createdAt; //创建时间
  String? info; //详情简介（服务详情）
  String? logo; //头像
  int? meetType; //楼凤类型：1-外围 2-楼凤 3-裸聊
  int? meetUserId; //楼凤用户id。唯一
  String? nickName; //用户昵称（标题）
  double? nightPrice; //包夜价（例：2000/包夜）
  bool? officialCert; //官方认证
  double? price; //单价(例：1200/P 300/小时)
  String? priceDel; //消费价格描述
  List<String>? serviceTags; //服务标签（服务项目）
  String? updatedAt; //更新时间
  bool? videoCert; //是否视频认证
  String? age; //年龄
  String? address; //详细地址
  int? brokerId; //经纪人ID
  int? bu; //粉丝数
  String? bust; //胸围
  String? contactDtl; //联系方式
  String? domain; //图片域名
  List<String>? figure; //身材
  int? freeNum; //剩余免费次数
  int? heightNum; //身高-cm
  bool? isAttention; //是否关注
  bool? isBuyMeetCard; //是否需要购买约炮卡
  bool? isUnlock; //是否解锁（或是否预约成功）
  int? lockNum; //解锁次数
  String? mediaDomain; //视频/音频 域名
  double? monthPrice; //每月价
  String? provinceName; //所属省份
  String? serviceTime; //服务时间
  String? useModel; //消费形式
  int? unlockGold; //解锁金币数(或预约金币数)
  int? meetMark; //付费类型：1-VIP 2-付费
  List<EngagementVideoModel>? bgImgs; //背景图
  EngagementVideoModel? certVideo;

  EngagementModel.addData(int this.meetUserId);

  EngagementModel({
    this.cityName,
    this.createdAt,
    this.info,
    this.logo,
    this.meetType,
    this.meetUserId,
    this.nickName,
    this.nightPrice,
    this.officialCert,
    this.price,
    this.priceDel,
    this.serviceTags,
    this.updatedAt,
    this.videoCert,
    this.age,
    this.address,
    this.brokerId,
    this.bu,
    this.bust,
    this.contactDtl,
    this.domain,
    this.figure,
    this.freeNum,
    this.heightNum,
    this.isAttention,
    this.isBuyMeetCard,
    this.isUnlock,
    this.lockNum,
    this.mediaDomain,
    this.monthPrice,
    this.provinceName,
    this.serviceTime,
    this.useModel,
    this.unlockGold,
    this.meetMark,
    this.bgImgs,
    this.certVideo,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('cityName', cityName)
      ..put('createdAt', createdAt)
      ..put('info', info)
      ..put('logo', logo)
      ..put('meetType', meetType)
      ..put('meetUserId', meetUserId)
      ..put('nickName', nickName)
      ..put('nightPrice', nightPrice)
      ..put('officialCert', officialCert)
      ..put('price', price)
      ..put('priceDel', priceDel)
      ..put('serviceTags', serviceTags)
      ..put('updatedAt', updatedAt)
      ..put('videoCert', videoCert)
      ..put('age', age)
      ..put('address', address)
      ..put('brokerId', brokerId)
      ..put('bu', bu)
      ..put('bust', bust)
      ..put('contactDtl', contactDtl)
      ..put('domain', domain)
      ..put('figure', figure)
      ..put('freeNum', freeNum)
      ..put('heightNum', heightNum)
      ..put('isAttention', isAttention)
      ..put('isBuyMeetCard', isBuyMeetCard)
      ..put('isUnlock', isUnlock)
      ..put('lockNum', lockNum)
      ..put('mediaDomain', mediaDomain)
      ..put('monthPrice', monthPrice)
      ..put('provinceName', provinceName)
      ..put('serviceTime', serviceTime)
      ..put('useModel', useModel)
      ..put('unlockGold', unlockGold)
      ..put('meetMark', meetMark)
      ..put('bgImgs', bgImgs)
      ..put('certVideo', certVideo);
  }

  EngagementModel.fromJson(Map<String, dynamic> json) {
    cityName = json.asString('cityName');
    createdAt = json.asString('createdAt');
    info = json.asString('info');
    logo = json.asString('logo');
    meetType = json.asInt('meetType');
    meetUserId = json.asInt('meetUserId');
    nickName = json.asString('nickName');
    nightPrice = json.asDouble('nightPrice');
    officialCert = json.asBool('officialCert');
    price = json.asDouble('price');
    priceDel = json.asString('priceDel');
    serviceTags = json.asList<String>('serviceTags');
    updatedAt = json.asString('updatedAt');
    videoCert = json.asBool('videoCert');
    age = json.asString('age');
    address = json.asString('address');
    brokerId = json.asInt('brokerId');
    bu = json.asInt('bu');
    bust = json.asString('bust');
    contactDtl = json.asString('contactDtl');
    domain = json.asString('domain');
    figure = json.asList<String>('figure');
    freeNum = json.asInt('freeNum');
    heightNum = json.asInt('heightNum');
    isAttention = json.asBool('isAttention');
    isBuyMeetCard = json.asBool('isBuyMeetCard');
    isUnlock = json.asBool('isUnlock');
    lockNum = json.asInt('lockNum');
    mediaDomain = json.asString('mediaDomain');
    monthPrice = json.asDouble('monthPrice');
    provinceName = json.asString('provinceName');
    serviceTime = json.asString('serviceTime');
    useModel = json.asString('useModel');
    unlockGold = json.asInt('unlockGold');
    meetMark = json.asInt('meetMark');
    bgImgs = json.asList<EngagementVideoModel>(
        'bgImgs', EngagementVideoModel.toBean);
    certVideo = json.asBean('certVideo',
        (v) => EngagementVideoModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static EngagementModel toBean(dynamic json) => EngagementModel.fromJson(json);
}
