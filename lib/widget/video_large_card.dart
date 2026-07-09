import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_base/format_util.dart';
import 'package:hi_base/view_util.dart';
import 'package:my_flutter_app/model/video_model.dart';

import '../routes/app_routes.dart';
import '../util/view_util.dart';

///关联视频，视频列表卡片
class VideoLargeCard extends StatelessWidget {
  final VideoModel videoModel;
  final VoidCallback? onTap;

  const VideoLargeCard({super.key, required this.videoModel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // onTap: () => VideoDetailNavigator.open(videoModel),
      onTap: () {
        Get.offNamedUntil(
          AppRoutes.VideoDetailPage,
          (route) => route.settings.name != AppRoutes.VideoDetailPage,
          arguments: videoModel,
        );
      },
      child: Container(
        margin: EdgeInsets.only(left: 15, right: 15, bottom: 5),
        padding: EdgeInsets.only(bottom: 6),
        height: 106,
        decoration: BoxDecoration(border: borderLine(context)),
        child: Row(children: [_itemImage(context), _buildContent()]),
      ),
    );
  }

  _itemImage(BuildContext context) {
    double height = 90;
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: Stack(
        children: [
          cachedImage(
            videoModel.cover,
            width: height * (16 / 9),
            height: height,
          ),
          Positioned(
            bottom: 5,
            right: 5,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                durationTransform(videoModel.duration),
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildContent() {
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(top: 5, left: 8, bottom: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              videoModel.title,
              style: TextStyle(fontSize: 12, color: Colors.black87),
            ),
            _buildBottomContent(),
          ],
        ),
      ),
    );
  }

  _buildBottomContent() {
    return Column(
      children: [
        _owner(),
        hiSpace(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ...smallIconText(Icons.ondemand_video, videoModel.view),
                hiSpace(width: 5),
                ...smallIconText(Icons.list_alt, videoModel.reply),
              ],
            ),
            Icon(Icons.more_vert_sharp, color: Colors.grey, size: 15),
          ],
        ),
      ],
    );
  }

  _owner() {
    var owner = videoModel.owner;
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: Colors.grey),
          ),
          child: Text(
            'UP',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        hiSpace(width: 8),
        Text(owner.name, style: TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}
