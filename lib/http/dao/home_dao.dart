import 'package:hi_net/hi_net.dart';
import 'package:my_flutter_app/http/request/home_request.dart';
import 'package:my_flutter_app/model/home_mo.dart';

class HomeDao {
  //https://api.devio.org/uapi/fa/home/推荐?pageIndex=1&pageSize=10
  static Future<HomeMo> get(String categoryName,
      {int pageIndex = 1, int pageSize = 10}) async {
    HomeRequest request = HomeRequest();
    request.pathParams = categoryName;
    request.addParams("pageIndex", pageIndex).addParams("pageSize", pageSize);
    var result = await HiNet.getInstance().fire(request);
    print(result);
    return HomeMo.fromJson(result['data']);
  }
}
