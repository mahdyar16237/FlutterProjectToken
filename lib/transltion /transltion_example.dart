import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:getx/transltion /transltion_view.dart';
import 'package:getx/transltion /message.dart';
import 'package:get/get.dart';

class TransltionExample extends StatelessWidget {
  const TransltionExample({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      translations: Message(),
      // locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      locale: Get.deviceLocale,
      home: TransltionView(),
    );
  }
}
