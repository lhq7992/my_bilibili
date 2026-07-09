import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_flutter_app/modules/login/controllers/login_controller.dart';
import 'package:my_flutter_app/routes/app_routes.dart';
import 'package:my_flutter_app/widget/appbar.dart';
import 'package:my_flutter_app/modules/login/views/login_button.dart';
import 'package:my_flutter_app/modules/login/views/login_effect.dart';
import 'package:my_flutter_app/modules/login/views/login_input.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    String _userName = '';
    String _password = '';
    return Scaffold(
      appBar: appBar('密码登录', '注册', () {
        Get.toNamed(AppRoutes.RegistPage);
      }),
      body: Obx(
        () => ListView(
          padding: EdgeInsets.zero,
          children: [
            LoginEffect(protect: controller.protect.value),
            LoginInput(
              '用户名',
              '请输入用户',
              onChanged: (value) {
                print('value: $value');
                _userName = value;
                controller.checkInput(_userName, _password);
              },
            ),
            LoginInput(
              '密码',
              '请输入密码',
              obscureText: true,
              onChanged: (value) {
                print('value: $value');
                _password = value;
                controller.checkInput(_userName, _password);
              },
              focusChanged: (focus) {
                controller.protect.value = focus;
              },
            ),
            Padding(
              padding: EdgeInsets.only(left: 20, right: 20, top: 20),
              child: LoginButton(
                '登录',
                enable: controller.loginEnable.value,
                onPressed: () => controller.onLogin(_userName, _password),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
