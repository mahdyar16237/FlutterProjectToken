import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/getx_controller/controller.dart';
import 'package:getx/getx_controller/detaile_page.dart';

class View extends StatelessWidget {
  View({super.key});
  // final controller = Get.put(Controller());
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // GetX<Controller>(
              //   init: Controller(),
              //   builder: (controller) => Text(
              //     '${controller.count.value}',
              //     style: TextStyle(fontSize: 28),
              //   ),
              // ),
              // Obx(() => Text('${controller.count.value}')),
              // GetBuilder<Controller>(
              //   id: 'count1',
              //   init: Controller(),
              //   builder: (controller) =>
              //       Text('${controller.count}', style: TextStyle(fontSize: 28)),
              // ),

              // GetBuilder<Controller>(
              //   id: 'count2',
              //   init: Controller(),
              //   builder: (controller) =>
              //       Text('${controller.count}', style: TextStyle(fontSize: 28)),
              // ),
              ElevatedButton(
                onPressed: () {
                  Get.to(DetailePage());
                },
                child: Text('detaile page'),
              ),
            ],
          ),
        ),

        // floatingActionButton: FloatingActionButton(
        //   child: Icon(Icons.add),
        //   onPressed: () {
        //     Get.find<Controller>().increment();
        //   },
        // ),
      ),
    );
  }
}
