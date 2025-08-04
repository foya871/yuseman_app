/*
 * @Author: zi_qi
 * @Date: 2024-07-19 19:44:59
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-01-07 19:00:57
 * @Description: 
 */

// import 'package:flutter/foundation.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_proxy/shelf_proxy.dart';
import 'package:collection/collection.dart';

//前端页面访问本地域名
// ignore: constant_identifier_names
const String localHost = '192.168.1.183';
// http://192.168.1.161:3266/
//前端页面访问本地端口号
// ignore: constant_identifier_names
const int agentPort = 5281;

// String realHttpURL = 'http://118.107.45.22:9219';
String realHttpURL = 'https://jhfkdnov21vfd.nbuwpnwjlw.work';
// dart run porxy.dart [--host 127.0.0.1] [--port 5279]
Future main(List<String> args) async {
  String? host;
  int? port;
  for (final pair in args.slices(2)) {
    if (pair.length != 2) continue;
    final key = pair[0];
    final value = pair[1];
    if (key == '-h' || key == '--host') {
      host = value;
    } else if (key == '-p' || key == '--port') {
      port = int.tryParse(value);
    }
  }

  host ??= localHost;
  port ??= agentPort;

  var server = await shelf_io.serve(
    proxyHandler(realHttpURL),
    host,
    port,
  );

  server.defaultResponseHeaders.add('Access-Control-Allow-Origin', '*');
  server.defaultResponseHeaders.add('Access-Control-Allow-Headers', '*');
  server.defaultResponseHeaders.add('Access-Control-Allow-Methods', '*');
  server.defaultResponseHeaders.add('Access-Control-Allow-Credentials', true);

  print('Serving at http://${server.address.host}:${server.port}');
}
