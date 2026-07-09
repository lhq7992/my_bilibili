import 'package:hi_net/hi_net.dart';
import 'package:my_flutter_app/http/request/base_request.dart';
import 'package:my_flutter_app/http/request/cancel_favorite_request.dart';
import 'package:my_flutter_app/http/request/favorite_list_request.dart';
import 'package:my_flutter_app/http/request/favorite_request.dart';
import 'package:my_flutter_app/model/ranking_mo.dart';

class FavoriteDao {
  // https://api.devio.org/uapi/fa/favorite/BV1qt411j7fV
  static favorite(String vid, bool favorite) async {
    BaseRequest request = favorite
        ? FavoriteRequest()
        : CancelFavoriteRequest();
    request.pathParams = vid;
    var result = await HiNet.getInstance().fire(request);
    print(result);
    return result;
  }

  //https://api.devio.org/uapi/fa/favorites?pageIndex=1&pageSize=10
  static favoriteList({int pageIndex = 1, int pageSize = 10}) async {
    FavoriteListRequest request = FavoriteListRequest();
    request.addParams("pageIndex", pageIndex).addParams("pageSize", pageSize);
    var result = await HiNet.getInstance().fire(request);
    print(result);
    return RankingMo.fromJson(result['data']);
  }
}
