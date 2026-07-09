import 'package:flutter/material.dart';
import 'package:my_flutter_app/widget/hi_base_list_state.dart';
import 'package:my_flutter_app/http/dao/ranking_dao.dart';
import 'package:my_flutter_app/model/ranking_mo.dart';
import 'package:my_flutter_app/model/video_model.dart';
import 'package:my_flutter_app/widget/video_large_card.dart';

class RankingListView extends StatefulWidget {
  final String sort;

  const RankingListView({Key? key, required this.sort}) : super(key: key);

  @override
  _RankingListViewState createState() => _RankingListViewState();
}

class _RankingListViewState
    extends HiBaseListState<RankingMo, VideoModel, RankingListView> {
  @override
  get contentChild => Container(
    child: ListView.builder(
      physics: AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.only(top: 10),
      itemCount: dataList.length,
      controller: scrollController,
      itemBuilder: (BuildContext context, int index) =>
          VideoLargeCard(videoModel: dataList[index]),
    ),
  );

  @override
  Future<RankingMo> getData(int pageIndex) async {
    RankingMo result = await RankingDao.get(
      widget.sort,
      pageIndex: pageIndex,
      pageSize: 20,
    );
    return result;
  }

  @override
  List<VideoModel> parseList(RankingMo result) {
    return result.list;
  }
}
