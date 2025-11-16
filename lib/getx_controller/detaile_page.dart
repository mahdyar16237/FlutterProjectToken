import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/getx_controller/controller.dart';

class DetailePage extends StatelessWidget {
  DetailePage({super.key});

  final controller = Get.put(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GetBuilder<Controller>(
              id: 'count1',
              builder: (controller) =>
                  Text('${controller.count}', style: TextStyle(fontSize: 28)),
            ),
            // GetBuilder<Controller>(
            //   id: 'count2',
            //   builder: (controller) =>
            //       Text('${controller.count}', style: TextStyle(fontSize: 28)),
            // ),
          ],
        ),
      ),
    );
  }
}
