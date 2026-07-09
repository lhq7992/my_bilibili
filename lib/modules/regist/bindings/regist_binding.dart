import 'package:get/get.dart';
import 'package:my_flutter_app/modules/regist/controllers/regist_controller.dart';

class RegistBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegistController>(() => RegistController());
  }
}
