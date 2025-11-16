import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:getx/state_mangmen/user.dart';

class ReactiveStateMangmen extends StatelessWidget {
  ReactiveStateMangmen({super.key});

  final name = ''.obs;
  final isLogged = false.obs;
  final count = 0.obs;
  final balance = 0.0.obs;
  final number = 0.obs;
  final items = <String>[].obs;
  final myMap = <String, int>{}.obs;
  final user = User(name: 'mahdiyar', age: 27).obs;

  // final isLogged = Rx<bool>(false);
  // final count = Rx<int>(0);
  // final balance = Rx<double>(0.0);
  // final number = Rx<num>(0);
  // final items = Rx<List<String>>([]);
  // final myMap = Rx<List<Map<String , int>>>([]);
  // final user = Rx<User>(User());

  void increment() => count.value++;

  void toUpepr() {
    user.update((user) {
      user!.name = user!.name.toUpperCase();
      user!.age = user!.age + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Obx(
              //   () => Text(
              //     '${count.value}',
              //     style: TextStyle(fontSize: 28, color: Colors.black),
              //   ),
              // ),
              Obx(
                () => Text(
                  '${user.value.name} ${user().age}',
                  style: TextStyle(fontSize: 28, color: Colors.black),
                ),
              ),
            ],
          ),
        ),

        // floatingActionButton: FloatingActionButton(
        //   child: Icon(Icons.add),

        //   onPressed: () {
        //     increment();
        //   },
        // ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.arrow_upward),
          onPressed: () {
            toUpepr();
          },
        ),
      ),
    );
  }
}
