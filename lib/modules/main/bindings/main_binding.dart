import 'package:get/get.dart';
import 'package:my_flutter_app/modules/main/controllers/main_controller.dart';

class MainBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
  }
}
