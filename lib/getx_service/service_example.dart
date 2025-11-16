import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:getx/getx_service/serrrvice_view.dart';

class ServiceExample extends StatelessWidget {
  const ServiceExample({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: SerrrviceView());
  }
}
