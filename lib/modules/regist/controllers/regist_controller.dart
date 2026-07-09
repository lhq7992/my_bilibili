import 'package:get/get.dart';
import 'package:hi_base/string_util.dart';
import 'package:hi_net/core/hi_error.dart';
import 'package:my_flutter_app/http/dao/login_dao.dart';
import 'package:my_flutter_app/util/toast.dart';

class RegistController extends GetxController {
  RxBool protect = false.obs;
  RxBool registEnable = false.obs;

  void _onRegist( String userName, String password, String confirmPassword, String imoocId, String orderId ) async {
    if (password != confirmPassword) {
      showWarnToast('两次密码输入不一致');
      return;
    }
    try {
      var result = await LoginDao.registration(
        userName,
        password,
        imoocId,
        orderId,
      );
      print(result['msg']);
      if (result['code'] == 0) {
        showToast('注册成功');
        Get.back();
      } else {
        showWarnToast(result['msg']);
      }
    } on NeedAuth catch (e) {
      showWarnToast(e.message);
    } on HiNetError catch (e) {
      showWarnToast(e.message);
    }
  }

  void checkParams(String userName, String password, String confirmPassword, String imoocId, String orderId) {
    String? tips;
    if (password != confirmPassword) {
      tips = '两次密码不一致';
    } else if (orderId.length != 4) {
      tips = "请输入订单号的后四位";
    }
    if (tips != null) {
      showWarnToast(tips);
      return;
    }
    _onRegist(userName, password, confirmPassword, imoocId, orderId);
  }

  void checkInput(
    String userName,
    String password,
    String confirmPassword,
    String imoocId,
    String orderId,
  ) {
    final enable =
        isNotEmpty(userName) &&
        isNotEmpty(password) &&
        isNotEmpty(confirmPassword) &&
        isNotEmpty(imoocId) &&
        isNotEmpty(orderId);
    registEnable.value = enable;
  }
}
