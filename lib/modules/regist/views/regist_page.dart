import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_flutter_app/modules/regist/controllers/regist_controller.dart';
import 'package:my_flutter_app/widget/appbar.dart';
import 'package:my_flutter_app/modules/login/views/login_button.dart';
import 'package:my_flutter_app/modules/login/views/login_effect.dart';
import 'package:my_flutter_app/modules/login/views/login_input.dart';

// ignore: must_be_immutable
class RegistPage extends GetView<RegistController> {
  RegistPage({super.key});

  String _userName = '';
  String _password = '';
  String _confirmPassword = '';
  String _imoocId = '';
  String _orderId = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar("注册", "登录", () {
        Get.back();
      }),
      body: Obx(
        () => ListView(
          padding: EdgeInsets.zero,
          children: [
            LoginEffect(protect: controller.protect.value),
            LoginInput(
              '用户名',
              '请输入用户名',
              onChanged: (value) {
                _userName = value;
                controller.checkInput(
                  _userName,
                  _password,
                  _confirmPassword,
                  _imoocId,
                  _orderId,
                );
              },
            ),
            LoginInput(
              '密码',
              '请输入密码',
              obscureText: true,
              onChanged: (value) {
                _password = value;
                controller.checkInput(
                  _userName,
                  _password,
                  _confirmPassword,
                  _imoocId,
                  _orderId,
                );
              },
              focusChanged: (focus) {
                controller.protect.value = focus;
              },
            ),
            LoginInput(
              '确认密码',
              '请再次输入密码',
              obscureText: true,
              onChanged: (value) {
                _confirmPassword = value;
                controller.checkInput(
                  _userName,
                  _password,
                  _confirmPassword,
                  _imoocId,
                  _orderId,
                );
              },
              focusChanged: (focus) {
                controller.protect.value = focus;
              },
            ),
            LoginInput(
              '慕课网ID',
              '请输入你的慕课网用户ID',
              keyboardType: TextInputType.number,
              onChanged: (value) {
                _imoocId = value;
                controller.checkInput(
                  _userName,
                  _password,
                  _confirmPassword,
                  _imoocId,
                  _orderId,
                );
              },
            ),
            LoginInput(
              '课程订单号',
              '请输入课程订单号后四位',
              keyboardType: TextInputType.number,
              onChanged: (value) {
                _orderId = value;
                controller.checkInput(
                  _userName,
                  _password,
                  _confirmPassword,
                  _imoocId,
                  _orderId,
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
              child: LoginButton(
                '注册',
                enable: controller.registEnable.value,
                onPressed: () => controller.checkParams(
                  _userName,
                  _password,
                  _confirmPassword,
                  _imoocId,
                  _orderId,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
