import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:getx/state_mangmen/simple_state_controller.dart';

class SimpleStateMangmen extends StatelessWidget {
  const SimpleStateMangmen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Simple State Mangment')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GetBuilder<Controller>(
                init: Controller(),
                builder: (controller) => Text(
                  '${controller.counter}',
                  style: TextStyle(fontSize: 28, color: Colors.black),
                ),
              ),

              GetX<Controller>(
                builder: (controller) => Text('${controller.name.value}'),
              ),
            ],
          ),
        ),

        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () {
            // Get.find<Controller>().increment();
            Controller.to.increment();
          },
        ),
      ),
    );
  }
}
