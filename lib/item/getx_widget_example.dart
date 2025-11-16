

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:getx/item/cart_controller.dart';
import 'package:getx/item/item_controller.dart';
import 'package:getx/item/cart_view.dart';
class GetxWidgetExample extends StatelessWidget {
  const GetxWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    return GetMaterialApp(
       home: CartView(),
      initialBinding: BindingsBuilder(() {
        Get.lazyPut(() => CartController());
        Get.create(() => ItemController());
      }),
      );
  }
}