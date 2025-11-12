import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NextScrean extends StatelessWidget {
  const NextScrean({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('next screan'),
            Text('arguments: ${Get.arguments}'),
            Text('parameters: ${Get.parameters['id']}'),
            ElevatedButton(
              onPressed: () {
                Get.back(result: 'success', closeOverlays: false);
              },
              child: Text('back'),
            ),
          ],
        ),
      ),
    );
  }
}
