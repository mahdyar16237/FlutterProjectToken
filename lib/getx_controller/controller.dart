import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

class Controller extends GetxController {
  // final count = 0.obs;
  int count = 0;

  void increment() {
    // count.value++;
    count++;
    // update();
    // update(['cont1']);
    update(['count1'], count < 10);
  }

  void clearCount() {
    // count.value = 0;
    count = 0;
    update();

    debugPrint('clearCount  been called');

    // ever(count ,(_) => debugPrint("$_ has been changed"));
    // everAll([count], (value) => debugPrint("$value has been charged"));
    // once(count, (value) => debugPrint("$value was changed been"));
    // debounce(
    //   count,
    //   (value) => debugPrint("debounce $value"),
    //   time: const Duration(milliseconds: 1000),
    // );

    // interval(
    //   count,
    //   (Value) => debugPrint("interval $Value"),
    //   time: const Duration(milliseconds: 1000),
    // );
  }

  @override
  void onInit() {
    super.onInit();
    debugPrint('controller onInit been called');
  }

  @override
  void onReady() {
    super.onInit();
    debugPrint('controller onReady been called');
  }

  @override
  void onClose() {
    super.onInit();
    clearCount();
    debugPrint('controller onClose been called');
  }
}
