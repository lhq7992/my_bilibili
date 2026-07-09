import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_flutter_app/model/ranking_mo.dart';
import 'package:my_flutter_app/model/video_model.dart';
import 'package:my_flutter_app/modules/base_list_view.dart';
import 'package:my_flutter_app/routes/navigation_bar.dart';
import 'package:my_flutter_app/util/view_util.dart';
import 'package:my_flutter_app/widget/video_large_card.dart';

//收藏页
class FavoritePage extends BaseListView<RankingMo, VideoModel> {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          _buildNavigationBar(),
          Expanded(
            child: Container(color: Colors.white, child: super.build(context)),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationBar() {
    return NavigationBarPlus(
      child: Container(
        decoration: bottomBoxShadow(Get.context!),
        alignment: Alignment.center,
        child: Text('收藏', style: TextStyle(fontSize: 16)),
      ),
    );
  }

  @override
  get contentChild => ListView.builder(
    padding: EdgeInsets.only(top: 10),
    itemCount: controller.dataList.length,
    controller: controller.scrollController,
    physics: const AlwaysScrollableScrollPhysics(),
    itemBuilder: (BuildContext context, int index) =>
        VideoLargeCard(videoModel: controller.dataList[index]),
  );
}
