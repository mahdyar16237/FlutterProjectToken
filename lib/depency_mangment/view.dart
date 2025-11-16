import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/depency_mangment/class.dart';
import 'package:getx/depency_mangment/controller.dart';
import 'package:getx/depency_mangment/detaile.dart';
import 'package:getx/depency_mangment/binding.dart';

class DepencyView extends StatelessWidget {
  DepencyView({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Get.put(Controller());

    // final parent = Get.put<Parent>(Parent());
    // final child = Get.replace<Parent>(Child());

    return GetMaterialApp(
      smartManagement: SmartManagement.full,
      getPages: [
        GetPage(
          name: '/detaile',
          page: () => DetailePage(),
          // binding: detaileBinding(),
          binding: BindingsBuilder(() {
            Get.lazyPut<Controller>(() => Controller());
            //   // // Get.lazyPut<Controller>(() => Controller(), fenix: true);
            //   // Get.putAsync<AsyncTask>(() async {
            //   //   await Future.delayed(Duration(seconds: 3));
            //   //   return AsyncTask();
            //   // }, permanent: false);

            //   // Get.create<Controller>(() => Controller(), permanent: true);
            //   // Get.create<Controller>(() => Controller(), permanent: true);
          }),
        ),
      ],
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Obx(() => Text('${controller.count.value}')),
              // // Obx(() => Text('${controller2.count.value}')),
              ElevatedButton(
                onPressed: () {
                  Get.toNamed('/detaile');
                  // Get.to(() => DetailePage(), binding: detaileBinding());
                },
                child: Text('detaile page'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
