import 'package:get/get.dart';
import 'dart:ui';

class MessageController extends GetxController {
  void changeLocale(String langCode, String countryCode) {
    var locale = Locale(langCode, countryCode);
    Get.updateLocale(locale);
  }
}
