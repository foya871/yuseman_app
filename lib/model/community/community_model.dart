import 'package:yuseman_app/model/community/community_content_model.dart';
import 'package:yuseman_app/model/community/topic_model.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:yuseman_app/model/community/community_video_model.dart';

class CommunityModel {
  int? dynamicId; //动态id
  int? dynamicType; //动态类型:1-图文 2-视频
  int? dynamicMark; //0-免费，1-vip，2-付费
  TopicModel? topic; //话题
  String? title; //动态标题
  double? price; //价格
  String? contentText; //动态文本内容
  List<String>? images; //图片
  List<String>? topics; //话题
  List<CommunityContentModel>? contents;
  CommunityVideoModel? video; //视频
  int? userId; //用户ID
  String? nickName; //用户昵称
  String? logo; //头像
  int? gender; //用户性别 1-女,2-男,3-保密
  int? vipType; //用户会员类型 (0-普通用户; 1-体验卡; 2-浅网会员; 5-萝莉岛会员; 8-至尊会员)
  bool? topDynamic; //是否置顶：true-置顶 false-不置顶
  bool? isRecommend; //是否官方认证
  int? status; //状态：1-未审核 2-已通过 3-已拒绝
  String? notPass; //审核不通过原因
  String? checkAt; //审核时间
  bool? isAttention; //是否关注
  bool? isLike; //是否点赞
  bool? isFavorite; //是否收藏
  int? bu; //粉丝数
  int? fakeLikes; //伪造点赞次数
  int? realLikes; //真实点赞次数
  int? fakeFavorites; //伪造收藏次数
  int? realFavorites; //真实收藏次数
  int? fakeWatchTimes; //伪造被观看次数
  int? realWatchTimes; //真实被观看次数
  int? commentNum; //评论数
  int? interactive; //互动
  bool? canWatch; //是否能看
  int? reasonType; //不能看原因：1-vip 2-付费
  int? jumpType; //跳转类型：1、内部跳转 2、外部跳转
  String? jumpUrl; //跳转地址
  bool? blogger; //是否博主
  bool? featured; //精选推荐
  int? showType; //横竖版:1-横 2-竖

  CommunityModel({
    this.dynamicId,
    this.dynamicType,
    this.dynamicMark,
    this.topic,
    this.title,
    this.price,
    this.contentText,
    this.images,
    this.topics,
    this.contents,
    this.video,
    this.userId,
    this.nickName,
    this.logo,
    this.gender,
    this.vipType,
    this.topDynamic,
    this.isRecommend,
    this.status,
    this.notPass,
    this.checkAt,
    this.isAttention,
    this.isLike,
    this.isFavorite,
    this.bu,
    this.fakeLikes,
    this.realLikes,
    this.fakeFavorites,
    this.realFavorites,
    this.fakeWatchTimes,
    this.realWatchTimes,
    this.commentNum,
    this.interactive,
    this.canWatch,
    this.reasonType,
    this.blogger,
    this.featured,
    this.showType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicId', dynamicId)
      ..put('dynamicType', dynamicType)
      ..put('dynamicMark', dynamicMark)
      ..put('topic', topic)
      ..put('title', title)
      ..put('price', price)
      ..put('contentText', contentText)
      ..put('images', images)
      ..put('topics', topics)
      ..put('contents', contents?.map((v) => v.toJson()).toList())
      ..put('video', video)
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('gender', gender)
      ..put('vipType', vipType)
      ..put('topDynamic', topDynamic)
      ..put('isRecommend', isRecommend)
      ..put('status', status)
      ..put('notPass', notPass)
      ..put('checkAt', checkAt)
      ..put('isAttention', isAttention)
      ..put('isLike', isLike)
      ..put('isFavorite', isFavorite)
      ..put('bu', bu)
      ..put('fakeLikes', fakeLikes)
      ..put('realLikes', realLikes)
      ..put('fakeFavorites', fakeFavorites)
      ..put('realFavorites', realFavorites)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('realWatchTimes', realWatchTimes)
      ..put('commentNum', commentNum)
      ..put('interactive', interactive)
      ..put('canWatch', canWatch)
      ..put('reasonType', reasonType)
      ..put('blogger', blogger)
      ..put('featured', featured)
      ..put('showType', showType);
  }

  CommunityModel.fromJson(Map<String, dynamic> json) {
    dynamicId = json.asInt('dynamicId');
    dynamicType = json.asInt('dynamicType');
    dynamicMark = json.asInt('dynamicMark');
    topic = json.asBean(
        'topic', (v) => TopicModel.fromJson(Map<String, dynamic>.from(v)));
    title = json.asString('title');
    price = json.asDouble('price');
    contentText = json.asString('contentText');
    images = json.asList<String>('images');
    topics = json.asList<String>('topics');
    contents = json.asList<CommunityContentModel>(
        'contents', CommunityContentModel.toBean);
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    gender = json.asInt('gender');
    vipType = json.asInt('vipType');
    topDynamic = json.asBool('topDynamic');
    isRecommend = json.asBool('isRecommend');
    status = json.asInt('status');
    notPass = json.asString('notPass');
    checkAt = json.asString('checkAt');
    isAttention = json.asBool('isAttention');
    isLike = json.asBool('isLike');
    isFavorite = json.asBool('isFavorite');
    bu = json.asInt('bu');
    fakeLikes = json.asInt('fakeLikes');
    realLikes = json.asInt('realLikes');
    fakeFavorites = json.asInt('fakeFavorites');
    realFavorites = json.asInt('realFavorites');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    realWatchTimes = json.asInt('realWatchTimes');
    commentNum = json.asInt('commentNum');
    interactive = json.asInt('interactive');
    canWatch = json.asBool('canWatch');
    reasonType = json.asInt('reasonType');
    blogger = json.asBool('blogger');
    featured = json.asBool('featured');
    showType = json.asInt('showType');
  }

  static CommunityModel toBean(dynamic json) => CommunityModel.fromJson(json);
}
