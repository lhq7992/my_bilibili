import 'package:get/get.dart';
import 'package:my_flutter_app/model/ranking_mo.dart';
import 'package:my_flutter_app/model/video_model.dart';
import 'package:my_flutter_app/modules/baselist_controller.dart';
import 'package:my_flutter_app/modules/favorite/controllers/favorite_controller.dart';

class FavoriteBinding implements Bindings {
  @override
  void dependencies() {
    //同时注册两个类型，并指向同一个实例
    Get.lazyPut<FavoriteController>(() => FavoriteController());
    Get.lazyPut<BaseListController<RankingMo, VideoModel>>(
      () => Get.find<FavoriteController>(),
    );
  }
}
