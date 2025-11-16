import 'package:getx/thems/thems.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:getx/thems/thems_controller.dart';
import 'package:get/get.dart';
import 'package:getx/thems/them_view.dart';

class ThemsExample extends StatelessWidget {
  ThemsExample({super.key});

  final themController = Get.put(ThemsController());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: ThemView(),
      themeMode: themController.them,
      theme: Thems.lightTheme,
      darkTheme: Thems.darkTheme,
    );
  }
}
