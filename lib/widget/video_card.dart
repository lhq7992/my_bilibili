import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_base/format_util.dart';
import 'package:hi_base/view_util.dart';
import 'package:my_flutter_app/model/video_model.dart';

///视频卡片
class VideoCard extends StatelessWidget {
  final VideoModel videoMo;

  const VideoCard({super.key, required this.videoMo});

  @override
  Widget build(BuildContext context) {
    // var themeProvider = context.watch<ThemeProvider>();
    // Color textColor = themeProvider.isDark() ? Colors.white70 : Colors.black87;
    return Card(
      //取消卡片默认边距
      margin: EdgeInsets.only(left: 4, right: 4, bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          print(videoMo.url);
          // VideoDetailNavigator.open(videoMo);
          Get.toNamed("/VideoDetailPage", arguments: videoMo);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Expanded(child: _itemImage(context)),
            _itemImage(context),
            _infoText(Colors.black87),
          ],
        ),
      ),
    );
  }

  _itemImage(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      // fit: StackFit.expand,
      children: [
        cachedImage(videoMo.cover, width: size.width / 2 - 10, height: 120),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: EdgeInsets.only(left: 8, right: 8, bottom: 3, top: 5),
            decoration: BoxDecoration(
              //渐变
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black54, Colors.transparent],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _iconText(Icons.ondemand_video, videoMo.view),
                _iconText(Icons.favorite_border, videoMo.favorite),
                _iconText(null, videoMo.duration),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _iconText(IconData? iconData, int count) {
    String views = "";
    if (iconData != null) {
      views = countFormat(count);
    } else {
      views = durationTransform(videoMo.duration);
    }
    return Row(
      children: [
        if (iconData != null) Icon(iconData, color: Colors.white, size: 12),
        Padding(
          padding: EdgeInsets.only(left: 3),
          child: Text(
            views,
            style: TextStyle(color: Colors.white, fontSize: 10),
          ),
        ),
      ],
    );
  }

  _infoText(Color textColor) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.only(top: 5, left: 6, right: 6, bottom: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 12 * 1.3 * 2,
              child: Text(
                videoMo.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, height: 1.3, color: textColor),
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 5), child: _owner(textColor)),
          ],
        ),
      ),
    );
  }

  _owner(Color textColor) {
    var owner = videoMo.owner;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: cachedImage(owner.face, height: 24, width: 24),
            ),
            Padding(
              padding: EdgeInsets.only(left: 8),
              child: Text(
                owner.name,
                style: TextStyle(fontSize: 11, color: textColor),
              ),
            ),
          ],
        ),
        Icon(Icons.more_vert_sharp, size: 15, color: Colors.grey),
      ],
    );
  }
}
