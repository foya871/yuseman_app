import 'package:get/get.dart';

import 'package:yuseman_app/components/base_refresh/base_refresh_share_tab_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:yuseman_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:yuseman_app/model/classify/classify_models.dart';

abstract class ShiPinTabBaseController<E>
    extends BaseRefreshSimpleController<E> {
  final ClassifyModel classify;

  ShiPinTabBaseController(this.classify);
}

abstract class ShiPinTabDefaultTabController
    extends BaseRefreshDefaultTabController {
  final ClassifyModel classify;
  ShiPinTabDefaultTabController(this.classify);
}

abstract class ShiPinTabShareTabController
    extends BaseRefreshShareTabController {
  final ClassifyModel classify;
  ShiPinTabShareTabController(this.classify, {required super.enableJump});
}

abstract class ShiPinTabCustomController extends GetxController {
  final ClassifyModel classify;

  ShiPinTabCustomController(this.classify);
}
