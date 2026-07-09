import 'package:get/get.dart';
import 'package:hi_base/string_util.dart';
import 'package:hi_net/core/hi_error.dart';
import 'package:my_flutter_app/http/dao/login_dao.dart';
import 'package:my_flutter_app/routes/app_routes.dart';
import 'package:my_flutter_app/util/toast.dart';

class LoginController extends GetxController {
  RxBool loginEnable = false.obs;
  RxBool protect = false.obs;

  void onLogin(String userName, String password) async {
    try {
      var result = await LoginDao.login(userName, password);
      print(result);
      print(result['msg']);
      if (result['code'] == 0) {
        showToast('登录成功');
        //跳转到主页
        Get.offAllNamed(AppRoutes.MainPage);
      } else {
        showWarnToast(result['msg']);
      }
    } on NeedAuth catch (e) {
      print(e);
      showWarnToast(e.message);
    } on HiNetError catch (e) {
      print(e);
      showWarnToast(e.message);
    }
  }

  void checkInput(String userName, String password) {
    if (isNotEmpty(userName) && isNotEmpty(password)) {
      loginEnable.value = true;
    } else {
      loginEnable.value = false;
    }
    // setState(() {
    //   loginEnable = enable;
    // });
  }
}
