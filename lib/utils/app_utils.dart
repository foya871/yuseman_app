import 'package:flutter/services.dart';

import '../components/dialog.dart';
import 'logger.dart';

class AppUtils {
  static copyToClipboard(String content) async {
    try {
      if (content.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: content));
        showToast("复制成功");
      }
    } catch (e) {
      logger.e(e);
      showToast("复制失败");
    }
  }
}
