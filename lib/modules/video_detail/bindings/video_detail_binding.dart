import 'package:get/get.dart';
import 'package:my_flutter_app/modules/video_detail/controllers/video_detail_controller.dart';

class VideoDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VideoDetailController>(
      () => VideoDetailController(),
      fenix: true,
    );
  }
}
