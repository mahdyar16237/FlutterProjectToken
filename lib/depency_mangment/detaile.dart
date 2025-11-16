import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/depency_mangment/controller.dart';
import 'package:getx/depency_mangment/class.dart';

class DetailePage extends StatelessWidget {
  DetailePage({super.key});

  final controller = Get.find<Controller>();
  // final controller2 = Get.find<Controller>();
  // Controller controller = Controller();
  // final parent = Get.find<Parent>();
  // final child = Get.find<Parent>();
  @override
  Widget build(BuildContext context) {
    // debugPrint('is child? ${child is Child}');
    return Scaffold(
      appBar: AppBar(title: Text('Detail Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text('${controller.count.value}')),
            // Obx(() => Text('${controller2.count.value}')),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.increment();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
