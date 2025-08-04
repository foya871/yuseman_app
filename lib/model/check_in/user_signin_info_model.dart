import 'package:json2dart_safe/json2dart.dart';

class UserSigninInfoModel{
  List<DailySignInTasks>? dailySignInTasks;
  int? integral;
  int? signCount;
  bool? todaySignIn;
  int? totalSignCount;

  UserSigninInfoModel({this.dailySignInTasks,this.integral,this.signCount,this.todaySignIn,this.totalSignCount,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('dailySignInTasks', this.dailySignInTasks?.map((v)=>v.toJson()).toList())
      ..put('integral',this.integral)
      ..put('signCount',this.signCount)
      ..put('todaySignIn',this.todaySignIn)
      ..put('totalSignCount',this.totalSignCount);
  }

  UserSigninInfoModel.fromJson(Map<String, dynamic> json) {
    this.dailySignInTasks=json.asList<DailySignInTasks>('dailySignInTasks',(v)=>DailySignInTasks.fromJson(Map<String, dynamic>.from(v)));
    this.integral=json.asInt('integral');
    this.signCount=json.asInt('signCount');
    this.todaySignIn=json.asBool('todaySignIn');
    this.totalSignCount=json.asInt('totalSignCount');
  }

  static UserSigninInfoModel toBean(Map<String, dynamic> json) => UserSigninInfoModel.fromJson(json);
}

class DailySignInTasks{
  String? date;
  int? dayNo;
  int? prizeNum;
  int? prizeType;
  int? status;
  bool? today;

  DailySignInTasks({this.date,this.dayNo,this.prizeNum,this.prizeType,this.status,this.today,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('date',this.date)
      ..put('dayNo',this.dayNo)
      ..put('prizeNum',this.prizeNum)
      ..put('prizeType',this.prizeType)
      ..put('status',this.status)
      ..put('today',this.today);
  }

  DailySignInTasks.fromJson(Map<String, dynamic> json) {
    this.date=json.asString('date');
    this.dayNo=json.asInt('dayNo');
    this.prizeNum=json.asInt('prizeNum');
    this.prizeType=json.asInt('prizeType');
    this.status=json.asInt('status');
    this.today=json.asBool('today');
  }
}