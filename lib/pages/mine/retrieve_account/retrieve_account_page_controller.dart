import 'package:get/get.dart';
import 'package:yuseman_app/api/login.dart';
import 'package:yuseman_app/model/user/user_info_model.dart';
import 'package:yuseman_app/components/easy_toast.dart';
import 'package:yuseman_app/http/api_service.dart';
import 'package:yuseman_app/utils/loading_dialog.dart';

class RetrieveAccountPageController extends GetxController {
  Future<bool> identifyTheQRCode(String data) async {
    if (data.isEmpty) {
      EasyToast.show('无效的二维码');
      return false;
    }
    List<String> acctr = data.split(RegExp(r'\*+'));
    if (acctr.length < 2) {
      EasyToast.show('非账号凭证二维码');
      return false;
    }
    postRetrieve(acctr[0], int.parse(acctr[1]));
    return true;
  }

  Future postRetrieve(String devId, int userId) async {
    showCustomDialog(Get.context!, "正在找回中,请稍候..");
    try {
      final u = await httpInstance.post(
          url: 'user/traveler/scan',
          body: {
            'deviceId': devId,
            'userId': userId,
          },
          complete: UserInfo.fromJson);
      if (u is UserInfo) {
        EasyToast.show("找回成功");
        localStore.setToken(u.token!);
      }
    } catch (_) {}
    closeDialog(Get.context!);
  }
}
