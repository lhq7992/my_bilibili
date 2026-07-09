import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hi_base/color.dart';
import 'package:my_flutter_app/routes/navigation_bar.dart';

/// 根据 Get 当前主题同步状态栏样式
void syncStatusBarWithTheme() {
  changeStatusBar(
    color: Get.isDarkMode ? HiColor.dark_bg : Colors.white,
    statusStyle: Get.isDarkMode
        ? StatusStyle.LIGHT_CONTENT
        : StatusStyle.DARK_CONTENT,
  );
}

///修改状态栏
void changeStatusBar({
  color = Colors.white,
  StatusStyle statusStyle = StatusStyle.DARK_CONTENT,
  BuildContext? context,
}) {
  // if (context != null) {
  //fix Tried to listen to a value exposed with provider, from outside of the widget tree.
  // var themeProvider = Provider.of<ThemeProvider>(context, listen: false);
  // if (themeProvider.isDark()) {
  //   statusStyle = StatusStyle.LIGHT_CONTENT;
  //   color = HiColor.dark_bg;
  // }
  // }
  //沉浸式状态栏样式
  var brightness;
  if (Platform.isIOS) {
    brightness = statusStyle == StatusStyle.LIGHT_CONTENT
        ? Brightness.dark
        : Brightness.light;
  } else {
    brightness = statusStyle == StatusStyle.LIGHT_CONTENT
        ? Brightness.light
        : Brightness.dark;
  }
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Platform.isAndroid ? color : Colors.transparent,
      statusBarBrightness: brightness,
      statusBarIconBrightness: brightness,
    ),
  );
}

///border线
borderLine(BuildContext context, {bottom = true, top = false}) {
  // var themeProvider = context.watch<ThemeProvider>();
  // var lineColor = themeProvider.isDark() ? Colors.grey : Colors.grey[200];
  // BorderSide borderSide = BorderSide(width: 0.5, color: lineColor!);
  BorderSide borderSide = BorderSide(width: 0.5, color: Colors.grey);
  return Border(
    bottom: bottom ? borderSide : BorderSide.none,
    top: top ? borderSide : BorderSide.none,
  );
}

///底部阴影
BoxDecoration? bottomBoxShadow(BuildContext context) {
  // var themeProvider = context.watch<ThemeProvider>();
  // if (themeProvider.isDark()) {
  //   return null;
  // }
  return BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.grey[100]!,
        offset: Offset(0, 5), //xy轴偏移
        blurRadius: 5.0, //阴影模糊程度
        spreadRadius: 1, //阴影扩散程度
      ),
    ],
  );
}
