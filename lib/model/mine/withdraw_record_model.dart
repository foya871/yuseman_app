import 'package:json2dart_safe/json2dart.dart';

class WithdrawRecordModel {
  String? accountNo;
  String? chCode;
  String? completeTime;
  String? createdAt;
  String? device;
  String? deviceId;
  String? ip;
  String? mobileNo;
  int? money;
  int? moneyAdmin;
  String? msg;
  String? nickName;
  String? oid;
  int? operateId;
  String? operateName;
  int? payType;
  int? plaMoney;
  int? platformId;
  String? platformName;
  int? purType;
  int? ratio;
  int? realityMoney;
  String? receiptName;
  int? status;
  String? tradeNo;
  String? updatedAt;
  int? userId;
  int? verifyStatus;
  int? withdrawSource;

  WithdrawRecordModel({
    this.accountNo,
    this.chCode,
    this.completeTime,
    this.createdAt,
    this.device,
    this.deviceId,
    this.ip,
    this.mobileNo,
    this.money,
    this.moneyAdmin,
    this.msg,
    this.nickName,
    this.oid,
    this.operateId,
    this.operateName,
    this.payType,
    this.plaMoney,
    this.platformId,
    this.platformName,
    this.purType,
    this.ratio,
    this.realityMoney,
    this.receiptName,
    this.status,
    this.tradeNo,
    this.updatedAt,
    this.userId,
    this.verifyStatus,
    this.withdrawSource,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('accountNo', this.accountNo)
      ..put('chCode', this.chCode)
      ..put('completeTime', this.completeTime)
      ..put('createdAt', this.createdAt)
      ..put('device', this.device)
      ..put('deviceId', this.deviceId)
      ..put('ip', this.ip)
      ..put('mobileNo', this.mobileNo)
      ..put('money', this.money)
      ..put('moneyAdmin', this.moneyAdmin)
      ..put('msg', this.msg)
      ..put('nickName', this.nickName)
      ..put('oid', this.oid)
      ..put('operateId', this.operateId)
      ..put('operateName', this.operateName)
      ..put('payType', this.payType)
      ..put('plaMoney', this.plaMoney)
      ..put('platformId', this.platformId)
      ..put('platformName', this.platformName)
      ..put('purType', this.purType)
      ..put('ratio', this.ratio)
      ..put('realityMoney', this.realityMoney)
      ..put('receiptName', this.receiptName)
      ..put('status', this.status)
      ..put('tradeNo', this.tradeNo)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('verifyStatus', this.verifyStatus)
      ..put('withdrawSource', this.withdrawSource);
  }

  WithdrawRecordModel.fromJson(Map<String, dynamic> json) {
    this.accountNo = json.asString('accountNo');
    this.chCode = json.asString('chCode');
    this.completeTime = json.asString('completeTime');
    this.createdAt = json.asString('createdAt');
    this.device = json.asString('device');
    this.deviceId = json.asString('deviceId');
    this.ip = json.asString('ip');
    this.mobileNo = json.asString('mobileNo');
    this.money = json.asInt('money');
    this.moneyAdmin = json.asInt('moneyAdmin');
    this.msg = json.asString('msg');
    this.nickName = json.asString('nickName');
    this.oid = json.asString('oid');
    this.operateId = json.asInt('operateId');
    this.operateName = json.asString('operateName');
    this.payType = json.asInt('payType');
    this.plaMoney = json.asInt('plaMoney');
    this.platformId = json.asInt('platformId');
    this.platformName = json.asString('platformName');
    this.purType = json.asInt('purType');
    this.ratio = json.asInt('ratio');
    this.realityMoney = json.asInt('realityMoney');
    this.receiptName = json.asString('receiptName');
    this.status = json.asInt('status');
    this.tradeNo = json.asString('tradeNo');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.verifyStatus = json.asInt('verifyStatus');
    this.withdrawSource = json.asInt('withdrawSource');
  }

  static WithdrawRecordModel toBean(Map<String, dynamic> json) =>
      WithdrawRecordModel.fromJson(json);
}
