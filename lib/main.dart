import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_cache/hi_cache.dart';
import 'package:hi_base/color.dart';
import 'package:my_flutter_app/http/dao/login_dao.dart';
import 'package:my_flutter_app/routes/app_pages.dart';
import 'package:my_flutter_app/routes/app_routes.dart';
import 'package:my_flutter_app/util/view_util.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiCache.preInit();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool hasLogin = LoginDao.getBoardingPass() != null;
    print("hasLogin: $hasLogin");
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Bilibili',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: HiColor.dark_bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      builder: (context, child) {
        syncStatusBarWithTheme();
        return child ?? const SizedBox.shrink();
      },
      initialRoute: hasLogin ? AppRoutes.MainPage : AppRoutes.LoginPage,
      defaultTransition: Transition.rightToLeft,
      getPages: AppPages.routes,
    );
  }
}
