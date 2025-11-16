import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:getx/transltion /transltion_controller.dart';
import 'package:getx/transltion /message.dart';

class TransltionView extends StatelessWidget {
  TransltionView({super.key});

  final messageController = Get.put(MessageController());
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      translations: Message(),
      locale: Locale('en', 'US'),
      fallbackLocale: Locale('en', 'US'),
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Hello'.tr),
              SizedBox(height: 20),
              Text(
                'logged in'.trParams({
                  'name': 'Mahdiyar',
                  'email': 'mahdiyar@gmail.com',
                }),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  messageController.changeLocale('en', 'US');
                },
                child: Text('Change Locale to English'),
              ),
              ElevatedButton(
                onPressed: () {
                  messageController.changeLocale('fa', 'IR');
                },
                child: Text('Change Locale to Persian'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
