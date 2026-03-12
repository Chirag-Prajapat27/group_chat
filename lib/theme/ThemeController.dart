import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/storage/storage_service.dart';

class ThemeController extends GetxController {
  bool isDarkModeEnabled = false;

  StorageService storageService= StorageService.of();

  @override
  void onInit() {
    super.onInit();
    _loadThemeFromBox();
  }

  _loadThemeFromBox() {
    final isDarkMode =  storageService.getBool(StorageKey.isDarkMode) ?? false;
    isDarkModeEnabled = isDarkMode;
    Get.changeThemeMode(isDarkMode ?  ThemeMode.dark : ThemeMode.light);
  }

  void _saveThemeToBox(bool isDarkMode) {
    storageService.setBool(StorageKey.isDarkMode, isDarkMode);
    isDarkModeEnabled = isDarkMode;
    Get.changeThemeMode(isDarkMode ?  ThemeMode.dark : ThemeMode.light);
    updateApp();
  }

  void updateApp() async{
    await Get.forceAppUpdate();
  }

  void toggleTheme(bool isDark) {
    if (isDark) {
      _saveThemeToBox(true);

    } else {
      _saveThemeToBox(false);

    }
  }

}
