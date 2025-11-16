import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ServiceSeting extends GetxService {
  late final SharedPreferences _prefs;
  final counter = 0.obs;

  Future<ServiceSeting> init() async {
    // debugPrint('${runtimeType} init been called');
    _prefs = await SharedPreferences.getInstance();
    counter.value = (_prefs.getInt('counter') ?? 0);
    return this;
  }

  Future<void> increment() async {
    counter.value = (_prefs.getInt('counter') ?? 0) + 1;
    await _prefs.setInt('counter', counter.value);
  }
}
