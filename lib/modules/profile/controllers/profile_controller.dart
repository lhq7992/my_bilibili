import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_net/core/hi_error.dart';
import 'package:my_flutter_app/http/dao/profile_dao.dart';
import 'package:my_flutter_app/model/profile_mo.dart';
import 'package:my_flutter_app/util/toast.dart';

class ProfileController extends GetxController {
  final Rxn<ProfileMo> profileMo = Rxn<ProfileMo>();
  late ScrollController scrollController;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController();
    loadData();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void loadData() async {
    try {
      ProfileMo result = await ProfileDao.get();
      print(result);
      // setState(() {
      profileMo.value = result;
      // });
    } on NeedAuth catch (e) {
      showWarnToast(e.message);
    } on HiNetError catch (e) {
      showWarnToast(e.message);
    }
  }
}
