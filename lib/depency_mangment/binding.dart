import 'package:get/get.dart';
import 'package:getx/depency_mangment/controller.dart';

class detaileBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Controller>(() => Controller());
  }
}
