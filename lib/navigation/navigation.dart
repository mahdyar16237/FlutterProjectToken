import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'next_screan.dart';

class nvigtionPage extends StatefulWidget {
  const nvigtionPage({super.key});

  @override
  State<nvigtionPage> createState() => _nvigtionPageState();
}

class _nvigtionPageState extends State<nvigtionPage> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => nvigtionPage()),
        GetPage(name: '/next', page: () => NextScrean()),
      ],
      routingCallback: (routing) {
        if (routing?.current == '/next') {
          debugPrint('open ads');
        }
      },
      home: Scaffold(
        appBar: AppBar(title: Text('getx navigtios')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () async {
                  final data = await Get.to(
                    () => NextScrean(),
                    duration: Duration(seconds: 1),
                    transition: Transition.rightToLeft,
                    curve: Curves.easeInOut,
                    arguments: 'hello world from Get.to()',
                  );
                  debugPrint('$data');
                },
                child: Text('Get.to(NextScrean())'),
              ),
              ElevatedButton(
                onPressed: () {
                  Get.toNamed(
                    '/next',
                    arguments: 'hello world from Get.toNamed("/next")',
                  );
                },
                child: Text('Get.toNamed(/next)'),
              ),
              // ElevatedButton(
              //   onPressed: () {
              //     Get.off(
              //       NextScrean(),
              //       arguments: 'hello world from Get.off()',
              //     );
              //   },
              //   child: Text('Get.off(Nextscrean())'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
