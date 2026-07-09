import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_flutter_app/modules/favorite/bindings/favorite_binding.dart';
import 'package:my_flutter_app/modules/home/bindings/home_binding.dart';
import 'package:my_flutter_app/modules/profile/bindings/profile_binding.dart';

class MainController extends GetxController {
  final RxInt currentIndex = 0.obs;
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();
    HomeBinding().dependencies();
    FavoriteBinding().dependencies();
    ProfileBinding().dependencies();
    int initialPage = 0;
    pageController = PageController(initialPage: initialPage);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void onJumpTo(int index) {
    pageController.jumpToPage(index);
    // setState(() {
    //控制选中第一个tab
    currentIndex.value = index;
    // });
  }
}
