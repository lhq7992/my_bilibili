import 'package:get/get.dart';
import 'package:my_flutter_app/modules/theme_model/controllers/theme_model_controller.dart';

class ThemeModelBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThemeModelController>(() => ThemeModelController());
  }
}
