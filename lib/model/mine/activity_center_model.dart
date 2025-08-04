import 'package:json2dart_safe/json2dart.dart';

class ActivityCenterModel{
  String? actEndAt;
  int? actId;
  String? actInitiator;
  String? actRemark;
  String? actReward;
  String? actRule;
  String? actScope;
  String? actStartAt;
  String? actSubTitle;
  String? actTitle;
  String? actUrl;
  int? activityStatus;
  String? altPicture;
  int? classifyType;
  String? coverPicture;
  String? createdAt;
  int? distanceEndDay;
  String? id;
  int? jumpType;
  int? status;
  int? type;
  String? updatedAt;
  int? weight;

  ActivityCenterModel({this.actEndAt,this.actId,this.actInitiator,this.actRemark,this.actReward,this.actRule,this.actScope,this.actStartAt,this.actSubTitle,this.actTitle,this.actUrl,this.activityStatus,this.altPicture,this.classifyType,this.coverPicture,this.createdAt,this.distanceEndDay,this.id,this.jumpType,this.status,this.type,this.updatedAt,this.weight,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('actEndAt',this.actEndAt)
      ..put('actId',this.actId)
      ..put('actInitiator',this.actInitiator)
      ..put('actRemark',this.actRemark)
      ..put('actReward',this.actReward)
      ..put('actRule',this.actRule)
      ..put('actScope',this.actScope)
      ..put('actStartAt',this.actStartAt)
      ..put('actSubTitle',this.actSubTitle)
      ..put('actTitle',this.actTitle)
      ..put('actUrl',this.actUrl)
      ..put('activityStatus',this.activityStatus)
      ..put('altPicture',this.altPicture)
      ..put('classifyType',this.classifyType)
      ..put('coverPicture',this.coverPicture)
      ..put('createdAt',this.createdAt)
      ..put('distanceEndDay',this.distanceEndDay)
      ..put('id',this.id)
      ..put('jumpType',this.jumpType)
      ..put('status',this.status)
      ..put('type',this.type)
      ..put('updatedAt',this.updatedAt)
      ..put('weight',this.weight);
  }

  ActivityCenterModel.fromJson(Map<String, dynamic> json) {
    this.actEndAt=json.asString('actEndAt');
    this.actId=json.asInt('actId');
    this.actInitiator=json.asString('actInitiator');
    this.actRemark=json.asString('actRemark');
    this.actReward=json.asString('actReward');
    this.actRule=json.asString('actRule');
    this.actScope=json.asString('actScope');
    this.actStartAt=json.asString('actStartAt');
    this.actSubTitle=json.asString('actSubTitle');
    this.actTitle=json.asString('actTitle');
    this.actUrl=json.asString('actUrl');
    this.activityStatus=json.asInt('activityStatus');
    this.altPicture=json.asString('altPicture');
    this.classifyType=json.asInt('classifyType');
    this.coverPicture=json.asString('coverPicture');
    this.createdAt=json.asString('createdAt');
    this.distanceEndDay=json.asInt('distanceEndDay');
    this.id=json.asString('id');
    this.jumpType=json.asInt('jumpType');
    this.status=json.asInt('status');
    this.type=json.asInt('type');
    this.updatedAt=json.asString('updatedAt');
    this.weight=json.asInt('weight');
  }

  static ActivityCenterModel toBean(Map<String, dynamic> json) => ActivityCenterModel.fromJson(json);
}