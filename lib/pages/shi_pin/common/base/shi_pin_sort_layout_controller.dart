import 'package:get/get.dart';

import 'package:yuseman_app/utils/enum.dart';

mixin ShiPinSortLayoutController {
  final layout = VideoLayout.small.obs;

  void toggleLayout() => layout.value == VideoLayout.big
      ? layout.value = VideoLayout.small
      : layout.value = VideoLayout.big;
}
