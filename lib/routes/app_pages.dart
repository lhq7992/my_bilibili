import 'package:get/get.dart';
import 'package:my_flutter_app/modules/login/bindings/login_binding.dart';
import 'package:my_flutter_app/modules/login/views/login_page.dart';
import 'package:my_flutter_app/modules/main/bindings/main_binding.dart';
import 'package:my_flutter_app/modules/regist/bindings/regist_binding.dart';
import 'package:my_flutter_app/modules/theme_model/views/dark_mode_page.dart';
import 'package:my_flutter_app/modules/main/views/main_page.dart';
import 'package:my_flutter_app/modules/regist/views/regist_page.dart';
import 'package:my_flutter_app/modules/video_detail/views/video_detail_page.dart';
import 'package:my_flutter_app/page/webview_page.dart';
import 'package:my_flutter_app/routes/app_routes.dart';

import '../modules/theme_model/bindings/theme_model_binding.dart';
import '../modules/video_detail/bindings/video_detail_binding.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.DarkModePage,
      page: () => DarkModePage(),
      binding: ThemeModelBinding(),
    ),
    GetPage(
      name: AppRoutes.MainPage,
      page: () => MainPage(),
      binding: MainBinding(),
    ),
    GetPage(
      name: AppRoutes.LoginPage,
      page: () => LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.RegistPage,
      page: () => RegistPage(),
      binding: RegistBinding(),
    ),
    GetPage(
      name: AppRoutes.VideoDetailPage,
      page: () => VideoDetailPage(Get.arguments),
      binding: VideoDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.WebViewPage,
      page: () {
        // final args = Get.arguments as Map? ?? {};
        return WebViewPage(
          url: Get.arguments['url'] ?? '',
          title: Get.arguments['title'],
        );
      },
    ),
  ];
}
