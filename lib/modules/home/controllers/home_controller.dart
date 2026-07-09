import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_net/core/hi_error.dart';
import 'package:my_flutter_app/http/dao/home_dao.dart';
import 'package:my_flutter_app/model/home_mo.dart';
import 'package:my_flutter_app/util/toast.dart';

class HomeController extends GetxController
    with GetTickerProviderStateMixin {
  RxList<CategoryMo> categoryList = <CategoryMo>[].obs;
  RxList<BannerMo> bannerList = <BannerMo>[].obs;
  RxBool isLoading = true.obs;
  TabController? tabController;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  @override
  void onClose() {
    tabController?.dispose();
    super.onClose();
  }

  void loadData() async {
    try {
      HomeMo result = await HomeDao.get('推荐');
      // print('loadData():$result');
      final categories = result.categoryList;
      if (categories != null && categories.isNotEmpty) {
        // tab 长度变化后需要重新创建 TabController
        tabController?.dispose();
        tabController = TabController(length: categories.length, vsync: this);
      }
      // setState(() {
      categoryList.value = result.categoryList ?? [];
      bannerList.value = result.bannerList ?? [];
      isLoading.value = false;
      // });
    } on NeedAuth catch (e) {
      print(e);
      showWarnToast(e.message);
      // setState(() {
      isLoading.value = false;
      // });
    } on HiNetError catch (e) {
      print(e);
      showWarnToast(e.message);
      isLoading.value = false;
    }
  }
}
