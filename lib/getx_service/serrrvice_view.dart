import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/getx_service/service_seting.dart';

class SerrrviceView extends GetView<ServiceSeting> {
  const SerrrviceView({super.key});

  // final controller = Get.find<ServiceSeting>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Service')),
      body: Center(
        child: Column(
          children: [
            Obx(() => Text('pressed ${controller.counter} times')),
            ElevatedButton(
              onPressed: () {
                controller.increment();
              },
              child: Text('increment'),
            ),
          ],
        ),
      ),
    );
  }
}
