import 'package:flutter/material.dart' hide View;
import 'package:get/get.dart';
import 'package:getx/state_mangmen/simple_state_mangmen.dart';
import 'navigation/navigation.dart';
import 'state_mangmen/reactive_state_mangmen.dart';
import 'getx_controller/view.dart';
import 'depency_mangment/view.dart';
import 'transltion /transltion_view.dart';
import 'thems/thems_example.dart';
import 'package:get_storage/get_storage.dart';
import 'getx_service/service_example.dart';
import 'getx_service/service_seting.dart';

void main() async {
  // await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();
  runApp(const MyApp());
}

Future<void> initServices() async {
  await Get.putAsync(() => ServiceSeting().init());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ServiceExample();
  }
}
