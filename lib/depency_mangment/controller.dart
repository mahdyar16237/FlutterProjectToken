import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

class Controller extends GetxController {
  final count = 0.obs;

  void increment() {
    count.value++;
  }

  // void clearCount() {
  //   // count.value = 0;

  //   debugPrint('clearCount  been called');

  //   // ever(count ,(_) => debugPrint("$_ has been changed"));
  //   // everAll([count], (value) => debugPrint("$value has been charged"));
  //   // once(count, (value) => debugPrint("$value was changed been"));
  //   // debounce(
  //   //   count,
  //   //   (value) => debugPrint("debounce $value"),
  //   //   time: const Duration(milliseconds: 1000),
  //   // );

  //   // interval(
  //   //   count,
  //   //   (Value) => debugPrint("interval $Value"),
  //   //   time: const Duration(milliseconds: 1000),
  //   // );
  // }

  @override
  void onInit() {
    super.onInit();
    debugPrint('controller onInit been called');
  }

  @override
  void onReady() {
    super.onReady();
    debugPrint('controller onReady been called');
  }

  @override
  void onClose() {
    super.onClose();
    debugPrint('controller onClose been called');
  }
}
