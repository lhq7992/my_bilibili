import 'package:hi_net/hi_net.dart';
import 'package:my_flutter_app/http/request/ranking_request.dart';
import 'package:my_flutter_app/model/ranking_mo.dart';

///排行榜
class RankingDao {
  //https://api.devio.org/uapi/fa/ranking?sort=like&pageIndex=1&pageSize=40
  static get(String sort, {int pageIndex = 1, pageSize = 10}) async {
    RankingRequest request = RankingRequest();
    request
        .addParams("sort", sort)
        .addParams("pageIndex", pageIndex)
        .addParams("pageSize", pageSize);
    var result = await HiNet.getInstance().fire(request);
    print(result);
    return RankingMo.fromJson(result["data"]);
  }
}
