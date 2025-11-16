import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemsController extends GetxController {
  final _box = GetStorage();
  final _key = 'isDarkMode';

  ThemeMode get them => _loadThem() ? ThemeMode.light : ThemeMode.dark;

  bool _loadThem() => _box.read(_key) ?? false;

  void _saveThem(bool isDarkMode) => _box.write(_key, isDarkMode);

  void changeTheme(ThemeData theme) => Get.changeTheme(theme);

  void changeThemeMode(ThemeMode themeMode) => Get.changeThemeMode(themeMode);

  void saveTheme(bool isDarkMode) => _saveThem(isDarkMode);
}
