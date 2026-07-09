import 'package:my_flutter_app/http/dao/favorite_dao.dart';
import 'package:my_flutter_app/model/ranking_mo.dart';
import 'package:my_flutter_app/model/video_model.dart';
import 'package:my_flutter_app/modules/baselist_controller.dart';

class FavoriteController extends BaseListController<RankingMo, VideoModel> {

  @override
  Future<RankingMo> getData(int pageIndex) async {
    RankingMo result = await FavoriteDao.favoriteList(
      pageIndex: pageIndex,
      pageSize: 10,
    );
    return result;
  }

  @override
  List<VideoModel> parseList(RankingMo result) {
    return result.list;
  }
}
