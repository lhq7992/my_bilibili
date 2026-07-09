import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hi_net/core/hi_error.dart';
import 'package:my_flutter_app/http/dao/favorite_dao.dart';
import 'package:my_flutter_app/http/dao/like_dao.dart';
import 'package:my_flutter_app/http/dao/video_detail_dao.dart';
import 'package:my_flutter_app/model/video_detail_mo.dart';
import 'package:my_flutter_app/model/video_model.dart';
import 'package:my_flutter_app/util/toast.dart';

import '../../favorite/controllers/favorite_controller.dart';

class VideoDetailController extends GetxController
    with GetSingleTickerProviderStateMixin {
  List tabs = ["简介", "评论288"];
  Rxn<VideoDetailMo> videoDetailMo = Rxn<VideoDetailMo>();
  Rxn<VideoModel> videoModel = Rxn<VideoModel>();
  RxList<VideoModel> videoList = <VideoModel>[].obs;
  late TabController tabController;
  RxBool inoutShowing = false.obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    videoModel.value = Get.arguments as VideoModel;
    _loadDetail();
  }

  @override
  void onClose() {
    tabController.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.onClose();
  }

  void _loadDetail() async {
    try {
      VideoDetailMo result = await VideoDetailDao.get(videoModel.value!.vid);
      print(result);
      // setState(() {
      videoDetailMo.value = result;
      //更新旧的数据
      videoModel.value = result.videoInfo;
      videoList.value = result.videoList;
      // });
    } on NeedAuth catch (e) {
      print(e);
      showWarnToast(e.message);
    } on HiNetError catch (e) {
      print(e);
    }
  }

  ///点赞
  doLike() async {
    try {
      var result = await LikeDao.like(
        videoModel.value!.vid,
        !videoDetailMo.value!.isLike,
      );
      print(result);
      videoDetailMo.value!.isLike = !videoDetailMo.value!.isLike;
      if (videoDetailMo.value!.isLike) {
        videoModel.value!.like += 1;
      } else {
        videoModel.value!.like -= 1;
      }
      videoDetailMo.refresh();
      videoModel.refresh();
      showToast(result['msg']);
    } on NeedAuth catch (e) {
      print(e);
      showWarnToast(e.message);
    } on HiNetError catch (e) {
      print(e);
    }
  }

  ///取消点赞
  void onUnLike() {}

  ///收藏
  void onFavorite() async {
    try {
      var result = await FavoriteDao.favorite(
        videoModel.value!.vid,
        !videoDetailMo.value!.isFavorite,
      );
      print(result);
      videoDetailMo.value!.isFavorite = !videoDetailMo.value!.isFavorite;
      if (videoDetailMo.value!.isFavorite) {
        videoModel.value!.favorite += 1;
      } else {
        videoModel.value!.favorite -= 1;
      }
      _refreshFavoriteList();
      videoDetailMo.refresh();
      videoModel.refresh();
      showToast(result['msg']);
    } on NeedAuth catch (e) {
      print(e);
      showWarnToast(e.message);
    } on HiNetError catch (e) {
      print(e);
    }
  }

  void _refreshFavoriteList() {
    if (Get.isRegistered<FavoriteController>()) {
      Get.find<FavoriteController>().loadData();
    }
  }
}
