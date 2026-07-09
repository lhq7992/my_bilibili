import 'package:hi_net/request/hi_base_request.dart';
import 'package:my_flutter_app/http/dao/login_dao.dart';
import 'package:my_flutter_app/util/hi_constants.dart';

abstract class BaseRequest extends HiBaseRequest {

  // @override
  // bool isHttps() {
  //   return super.isHttps();
  // @override
  // String authority() {
  //   return super.authority();
  // }

  @override
  String url() {
    if (needLogin()) {
      //给需要登录的接口携带登录令牌
      addHeader(LoginDao.BOARDING_PASS, LoginDao.getBoardingPass());
    }
    return super.url();
  }

  Map<String, dynamic> header = {
    HiConstants.authTokenK: HiConstants.authTokenV,
    HiConstants.courseFlagK: HiConstants.courseFlagV,
  };
}
