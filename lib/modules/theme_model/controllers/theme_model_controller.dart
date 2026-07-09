import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeModelController extends GetxController {
  static const items = [
    {"name": '跟随系统', "mode": ThemeMode.system},
    {"name": '开启', "mode": ThemeMode.dark},
    {"name": '关闭', "mode": ThemeMode.light},
  ];

  late RxMap<String, Object> currentTheme;

  @override
  void onInit() {
    super.onInit();
    currentTheme = items
        .firstWhere(
          (item) =>
              item['mode'] ==
              (Get.rootController.themeMode ?? ThemeMode.system),
          orElse: () => items.first,
        )
        .obs;
  }

  void setTheme(ThemeMode mode) {
    Get.changeThemeMode(mode);
    currentTheme.value = items.firstWhere(
      (item) => item['mode'] == mode,
      orElse: () => items.first,
    );
  }
}
