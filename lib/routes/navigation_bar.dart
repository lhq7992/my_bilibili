import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_flutter_app/util/view_util.dart';

enum StatusStyle { LIGHT_CONTENT, DARK_CONTENT }

///可自定义样式的沉浸式导航栏
class NavigationBarPlus extends StatefulWidget {
  final StatusStyle statusStyle;
  final Color color;
  final double height;
  final Widget? child;

  const NavigationBarPlus({
    super.key,
    this.statusStyle = StatusStyle.LIGHT_CONTENT,
    this.color = Colors.white,
    this.height = 46,
    this.child,
  });

  @override
  _NavigationBarState createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBarPlus> {
  @override
  Widget build(BuildContext context) {
    // final isDark = Get.isDarkMode;
    // final color = widget.color == Colors.black
    //     ? Colors.black
    //     : (isDark ? HiColor.dark_bg : widget.color);
    // final statusStyle = widget.color == Colors.black
    //     ? widget.statusStyle
    //     : (isDark ? StatusStyle.LIGHT_CONTENT : widget.statusStyle);

    // changeStatusBar(color: color, statusStyle: statusStyle);
    syncStatusBarWithTheme();
    //状态栏高度
    var top = MediaQuery.of(context).padding.top;
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: top + widget.height,
      padding: EdgeInsets.only(top: top),
      decoration: BoxDecoration(color: Get.theme.scaffoldBackgroundColor),
      alignment: Alignment.center,
      child: widget.child,
    );
  }
}
