import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:universal_html/html.dart' as html;
import 'package:yuseman_app/routes/routes.dart';
import '../../api/login.dart';
import '../../components/common_permission_alert.dart';
import '../../services/storage_service.dart';
import '../../utils/ad_jump.dart';
import '../../utils/logger.dart';
import '../../utils/safe_state.dart';

class AppWebViewPage extends StatefulWidget {
  final String url;
  final bool showScrollBar;
  const AppWebViewPage({
    super.key,
    required this.url,
    this.showScrollBar = false,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<AppWebViewPage> {
  final gestureRecognizers = <Factory<DragGestureRecognizer>>{}
    ..add(Factory<VerticalDragGestureRecognizer>(
      () => VerticalDragGestureRecognizer(),
    ))
    ..add(Factory<HorizontalDragGestureRecognizer>(
      () => HorizontalDragGestureRecognizer(),
    ));

  @override
  void initState() {
    super.initState();
    html.window.addEventListener('message', _messageListener);
  }

  @override
  void dispose() {
    html.window.removeEventListener('message', _messageListener);
    super.dispose();
  }

  void _messageListener(html.Event event) {
    if (event is html.MessageEvent && event.data is String) {
      _handleEvent(event.data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          Expanded(
            child: InAppWebView(
              gestureRecognizers: gestureRecognizers,
              initialSettings: InAppWebViewSettings(
                verticalScrollBarEnabled: widget.showScrollBar,
                horizontalScrollBarEnabled: widget.showScrollBar,
              ),
              initialUrlRequest: URLRequest(url: WebUri(widget.url)),
              onWebViewCreated: (controller) {
                // _webViewController = controller;
                // _addListeners(controller);
              },
              onConsoleMessage: (controller, consoleMessage) async {
                if (kIsWeb) return;
                final event = consoleMessage.message;
                _handleEvent(event);
              },
            ),
          ),
        ]),
      ),
    );
  }
}

void _handleEvent(String event) => switch (event) {
      'undefined' || 'wallet' || 'startWallet' => Get.toWallet(),
      'back' => Get.back(),
      'auth' => _handleAuth(),
      _ => logger.d('unhandled event $event'),
    };

void _handleAuth() {
  permissionToast(
    Get.context!,
    desc: "",
    info: 'token过期，请点击确定重新初始化',
    oktitle: '我知道了',
    okAction: () async {
      Get.back();
      await login(Get.find<StorageService>().deviceId ?? '');
      jump2Ai();
    },
  );
}
