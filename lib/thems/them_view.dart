import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/thems/thems_controller.dart';

class ThemView extends StatelessWidget {
  ThemView({super.key});

  final themController = Get.find<ThemsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Thems')),
      body: Center(
        child: Column(
          children: [
            Text('getx them'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (Get.isDarkMode) {
                  themController.changeThemeMode(ThemeMode.light);
                  themController.saveTheme(false);
                } else {
                  themController.changeThemeMode(ThemeMode.dark);
                  themController.saveTheme(true);
                }
              },
              child: Text('change theme'),
            ),
          ],
        ),
      ),
    );
  }
}
