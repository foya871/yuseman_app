/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-04 15:09:27
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-04 17:43:46
 * @FilePath: /yuseman_app/lib/common/utils/conditional_future.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:async';

import 'package:collection/collection.dart';
import 'package:tuple/tuple.dart';

class ConditionalFuture<T> {
  final List<Future<T>> futures;
  final bool Function(T) condition;

  ConditionalFuture(this.futures, this.condition);

  Future<T?> any() async {
    return (await anyIndexed())?.item2;
  }

  Future<Tuple2<int, T>?> anyIndexed() {
    if (futures.isEmpty) return Future.value(null);
    final completer = Completer<Tuple2<int, T>?>();

    int completeCount = 0;
    futures.forEachIndexed((i, future) {
      future.then((result) {
        if (!completer.isCompleted && condition(result)) {
          completer.complete(Tuple2(i, result));
        }
      }).whenComplete(() {
        completeCount++;
        if (completeCount == futures.length) {
          if (!completer.isCompleted) {
            completer.complete(null);
          }
        }
      });
    });

    return completer.future;
  }
}
