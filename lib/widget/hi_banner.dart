import 'package:flutter/material.dart';
import 'package:flutter_swiper_null_safety/flutter_swiper_null_safety.dart';
import 'package:get/get.dart';
import 'package:hi_base/view_util.dart';
import 'package:my_flutter_app/model/home_mo.dart';
import 'package:my_flutter_app/model/video_model.dart';

class HiBanner extends StatelessWidget {
  final List<BannerMo> bannerList;
  final double bannerHeight;
  final EdgeInsetsGeometry? padding;

  const HiBanner(
    this.bannerList, {
    Key? key,
    this.bannerHeight = 160,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(height: bannerHeight, child: _banner());
  }

  _banner() {
    var right = 10 + (padding?.horizontal ?? 0) / 2;
    return Swiper(
      itemCount: bannerList.length,
      autoplay: true,
      itemBuilder: (BuildContext context, int index) {
        return _image(context, bannerList[index]);
      },
      //自定义指示器
      pagination: SwiperPagination(
        alignment: Alignment.bottomRight,
        margin: EdgeInsets.only(right: right, bottom: 10),
        builder: DotSwiperPaginationBuilder(
          color: Colors.white60,
          size: 6,
          activeSize: 6,
        ),
      ),
    );
  }

  _image(BuildContext context, BannerMo bannerMo) {
    return InkWell(
      onTap: () {
        print(bannerMo.title);
        handleBannerClick(context, bannerMo);
      },
      child: Container(
        padding: padding,
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(6)),
          // child: Image.network(bannerMo.cover, fit: BoxFit.cover),
          child: cachedImage(bannerMo.cover),
        ),
      ),
    );
  }

  ///banner点击跳转
  void handleBannerClick(BuildContext context, BannerMo bannerMo) {
    if (bannerMo.type == 'video') {
      // HiNavigator.getInstance().onJumpTo(RouteStatus.detail, args: {
      //   "videoMo": VideoModel(vid: bannerMo.url)
      // });
      // VideoDetailNavigator.open(VideoModel(vid: bannerMo.url));
      Get.toNamed("/VideoDetailPage", arguments: VideoModel(vid: bannerMo.url));
    } else {
      // HiNavigator.getInstance().openH5(bannerMo.url, title: bannerMo.title);
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) =>
      //         WebViewPage(url: bannerMo.url, title: bannerMo.title),
      //   ),
      // );
      Get.toNamed(
        "/WebViewPage",
        arguments: {"url": bannerMo.url, "title": bannerMo.title},
      );
    }
  }
}
