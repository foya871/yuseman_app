import 'package:yuseman_app/model/play/cdn_model.dart';

import 'package:yuseman_app/utils/enum.dart';
import 'package:json2dart_safe/json2dart.dart';

class AiEntranceConfigModel {
  final String createdAt;
  final String id;
  final String img;
  final double rcPrice;
  final bool status;
  final String updatedAt;

  // 是否在维护
  bool get isMaintain => !status;

  AiEntranceConfigModel.empty() : this.fromJson({});

  AiEntranceConfigModel.fromJson(Map<String, dynamic> json)
      : createdAt = json.asString('createdAt'),
        id = json.asString('id'),
        img = json.asString('img'),
        rcPrice = json.asDouble('rcPrice'),
        status = json.asBool('status'),
        updatedAt = json.asString('updatedAt');

  static dynamic toBean(dynamic json) => AiEntranceConfigModel.fromJson(json);
}

class AiDrawPromptModel {
  final List<AiDrawPromptModel> childPrompt;
  final String coverImg;
  final int parentPromptId;
  final String promptEnglishTitle;
  final int promptId;
  final String promptTitle;
  final int promptType;
  final bool showVip;
  final AiDrawPromptShowType showShort;

  AiDrawPromptModel.empty() : this.fromJson({});

  AiDrawPromptModel.fromJson(Map<String, dynamic> json)
      : childPrompt =
            json.asList('childPrompt', AiDrawPromptModel.toBean) ?? [],
        coverImg = json.asString('coverImg'),
        parentPromptId = json.asInt('parentPromptId'),
        promptEnglishTitle = json.asString('promptEnglishTitle'),
        promptId = json.asInt('promptId'),
        promptTitle = json.asString('promptTitle'),
        promptType = json.asInt('promptType'),
        showVip = json.asBool('showVip'),
        showShort = json.asInt('showShort', AiDrawPromptShowTypeEnum.none);

  static dynamic toBean(dynamic json) => AiDrawPromptModel.fromJson(json);
}

class AiStencilModel {
  final double amount;
  final String createdAt;
  final String fileName;
  final String fileServerId;
  final bool isHot;
  final bool notOrUser;
  final String originalImg;
  final String playPath;
  final int playTime;
  final int status;
  final String stencilId;
  final String stencilName;
  final String type; // rpv, rpi
  final String updatedAt;
  final String authKey;
  final CdnRsp? cdnRes;
  bool get isVideo => type == 'rpv';
  bool get isImage => type == 'rpi';

  String buildPlayUrl() => '';

  AiStencilModel.empty() : this.fromJson({});
  bool get isEmpty => stencilId == '';

  AiStencilModel.fromJson(Map<String, dynamic> json)
      : amount = json.asDouble('amount'),
        createdAt = json.asString('createdAt'),
        fileName = json.asString('fileName'),
        fileServerId = json.asString('fileServerId'),
        isHot = json.asBool('isHot'),
        notOrUser = json.asBool('notOrUser'),
        originalImg = json.asString('originalImg'),
        playPath = json.asString('playPath'),
        playTime = json.asInt('playTime'),
        status = json.asInt('status'),
        stencilId = json.asString('stencilId'),
        stencilName = json.asString('stencilName'),
        type = json.asString('type'),
        updatedAt = json.asString('updatedAt'),
        authKey = json.asString('authKey'),
        cdnRes = json.asBean(
            'cdnRes', (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));

  static dynamic toBean(dynamic json) => AiStencilModel.fromJson(json);
}

class AiFaceCustomCreateStencilResp {
  final String orderNo;

  AiFaceCustomCreateStencilResp.fromJson(Map<String, dynamic> json)
      : orderNo = json['orderNo'];

  static dynamic toBean(dynamic json) =>
      AiFaceCustomCreateStencilResp.fromJson(json);
}

class AiRcRecordV2Model {
  final String tradeNo;
  final AiRecordStatus status;
  final String fileName;
  final bool shardStatus;
  final AiAppealType appeal;
  final int appealNum;

  String get appealText => AiAppealTypeEnum.name(appeal);

  AiRcRecordV2Model.fromJson(Map<String, dynamic> json)
      : tradeNo = json.asString('tradeNo'),
        status = json.asString('status', AiRecordStatusEnum.none),
        fileName = json.asString('fileName'),
        shardStatus = json.asBool('shardStatus'),
        appeal = json.asInt('appeal'),
        appealNum = json.asInt('appealNum');
}

class AiHandleRecordModel {
  final double amount;
  final int appeal;
  final String appealNum;
  final String backMoney;
  final String coverImg;
  final String createdAt;
  final List<String> fileNames;
  final String id;
  final bool isDel;
  final bool isFree;
  final bool manualStatus;
  final String originalImg;
  final int playTime;
  final String remark;
  final int retryNum;
  final bool shardStatus;
  final AiRecordStatus status;
  final String stencilId;
  final String stencilName;
  final String tradeNo;
  final int type;
  final String updatedAt;
  final int userId;

  String get videoUrl => fileNames.firstOrNull ?? '';

  AiHandleRecordModel.fromJson(Map<String, dynamic> json)
      : amount = json.asDouble('amount'),
        appeal = json.asInt('appeal'),
        appealNum = json.asString('appealNum'),
        backMoney = json.asString('backMoney'),
        // bgUserNames = json.asString('bgUserNames'),
        coverImg = json.asString('coverImg'),
        createdAt = json.asString('createdAt'),
        fileNames = json.asList<String>('fileNames') ?? [],
        id = json.asString('id'),
        isDel = json.asBool('isDel'),
        isFree = json.asBool('isFree'),
        manualStatus = json.asBool('manualStatus'),
        originalImg = json.asString('originalImg'),
        playTime = json.asInt('playTime'),
        remark = json.asString('remark'),
        retryNum = json.asInt('retryNum'),
        shardStatus = json.asBool('shardStatus'),
        status = json.asString('status', AiRecordStatusEnum.none),
        stencilId = json.asString('stencilId'),
        stencilName = json.asString('stencilName'),
        tradeNo = json.asString('tradeNo'),
        type = json.asInt('type'),
        updatedAt = json.asString('updatedAt'),
        userId = json.asInt('userId');

  static dynamic toBean(dynamic json) => AiHandleRecordModel.fromJson(json);
}

class AiHandleRecordModelResp {
  final String domain;
  final List<AiHandleRecordModel> data;

  AiHandleRecordModelResp.fromJson(Map<String, dynamic> json)
      : domain = json.asString('domain'),
        data = json.asList('data', AiHandleRecordModel.toBean) ?? [];
}

class AiStencilClassModel {
  final int classId;
  final String classTitle;

  AiStencilClassModel.fromJson(Map<String, dynamic> json)
      : classId = json.asInt('classId'),
        classTitle = json.asString('classTitle');
}
