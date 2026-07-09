import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_overlay/flutter_overlay.dart';
import 'package:get/get.dart';
import 'package:hi_barrage/barrage_controller.dart';
import 'package:hi_barrage/hi_barrage.dart';
import 'package:hi_video/video_view.dart';
import 'package:my_flutter_app/barrage/barrage_input.dart';
import 'package:my_flutter_app/model/video_model.dart';
import 'package:my_flutter_app/modules/video_detail/controllers/video_detail_controller.dart';
import 'package:my_flutter_app/routes/navigation_bar.dart';
import 'package:my_flutter_app/util/hi_constants.dart';
import 'package:my_flutter_app/widget/appbar.dart';
import 'package:my_flutter_app/widget/barrage_switch.dart';
import 'package:my_flutter_app/widget/expandable_content.dart';
import 'package:my_flutter_app/widget/hi_tab.dart';
import 'package:my_flutter_app/widget/video_header.dart';
import 'package:my_flutter_app/widget/video_large_card.dart';
import 'package:my_flutter_app/widget/video_toolbar.dart';

class VideoDetailPage extends GetView<VideoDetailController> {
  final VideoModel videoModel;
  VideoDetailPage(this.videoModel, {super.key});
  final _barrageController = BarrageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MediaQuery.removePadding(
        removeTop: Platform.isIOS,
        context: context,
        child: Obx(
          () => controller.videoModel.value?.url != null
              ? Column(
                  children: [
                    //iOS 黑色状态栏
                    NavigationBarPlus(
                      color: Colors.black,
                      statusStyle: StatusStyle.LIGHT_CONTENT,
                      height: Platform.isAndroid ? 0 : 46,
                    ),
                    _buildVideoView(),
                    _buildTabNavigation(),
                    Flexible(
                      child: TabBarView(
                        controller: controller.tabController,
                        children: [
                          _buildDetailList(),
                          Container(child: Text('敬请期待...')),
                        ],
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }

  _buildDetailList() {
    return ListView(
      padding: EdgeInsets.all(0),
      children: [...buildContents(), ..._buildVideoList()],
    );
  }

  _buildVideoList() {
    return controller.videoList
        .map((VideoModel mo) => VideoLargeCard(videoModel: mo))
        .toList();
  }

  buildContents() {
    return [
      VideoHeader(owner: controller.videoModel.value!.owner),
      ExpandableContent(mo: controller.videoModel.value!),
      VideoToolBar(
        detailMo: controller.videoDetailMo.value,
        videoModel: controller.videoModel.value!,
        onLike: controller.doLike,
        onUnLike: controller.onUnLike,
        onFavorite: controller.onFavorite,
      ),
    ];
  }

  _buildTabNavigation() {
    //使用Material实现阴影效果
    return Material(
      elevation: 5,
      shadowColor: Colors.grey[100],
      child: Container(
        alignment: Alignment.centerLeft,
        height: 39,
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: _tabBar(),
              ),
            ),
            _buildBarrageBtn(),
          ],
        ),
      ),
    );
  }

  _buildBarrageBtn() {
    return Obx(
      () => BarrageSwitch(
        inoutShowing: controller.inoutShowing.value,
        onShowInput: () {
          controller.inoutShowing.value = true;
          HiOverlay.show(
            Get.context!,
            child: BarrageInput(
              onTabClose: () {
                controller.inoutShowing.value = false;
              },
            ),
          ).then((value) {
            print('---input:$value');
            _barrageController.send(value);
          });
        },
        onBarrageSwitch: (open) {
          if (open) {
            _barrageController.play();
          } else {
            _barrageController.pause();
          }
        },
      ),
    );
  }

  _tabBar() {
    return HiTab(
      controller.tabs.map<Tab>((name) {
        return Tab(text: name);
      }).toList(),
      controller: controller.tabController,
      isScrollable: true,
    );
  }

  _buildVideoView() {
    var model = controller.videoModel.value;
    return VideoView(
      key: ValueKey(model!.vid),
      model.url!,
      cover: model.cover,
      overlayUI: videoAppBar(),
      barrageUI: HiBarrage(
        headers: HiConstants.headers(),
        controller: _barrageController,
        vid: model.vid,
        autoPlay: true,
      ),
    );
  }
}

// class _VideoDetailPageState extends State<VideoDetailPage>
//     with TickerProviderStateMixin {
//   List tabs = ["简介", "评论288"];
//   VideoDetailMo? videoDetailMo;
//   VideoModel? videoModel;
//   List<VideoModel> videoList = [];
//   late TabController _controller;
//   final _barrageController = BarrageController();
//   bool _inoutShowing = false;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TabController(length: tabs.length, vsync: this);
//     videoModel = widget.videoModel;
//     _loadDetail();
//   }

//   @override
//   void dispose() {
//     SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
//     _controller.dispose();
//     super.dispose();
//   }

//   void _loadDetail() async {
//     try {
//       VideoDetailMo result = await VideoDetailDao.get(videoModel!.vid);
//       print(result);
//       setState(() {
//         videoDetailMo = result;
//         //更新旧的数据
//         videoModel = result.videoInfo;
//         videoList = result.videoList;
//       });
//     } on NeedAuth catch (e) {
//       print(e);
//       showWarnToast(e.message);
//     } on HiNetError catch (e) {
//       print(e);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: MediaQuery.removePadding(
//         removeTop: Platform.isIOS,
//         context: context,
//         child: videoModel?.url != null
//             ? Column(
//                 children: [
//                   //iOS 黑色状态栏
//                   NavigationBarPlus(
//                     color: Colors.black,
//                     statusStyle: StatusStyle.LIGHT_CONTENT,
//                     height: Platform.isAndroid ? 0 : 46,
//                   ),
//                   _buildVideoView(),
//                   _buildTabNavigation(),
//                   Flexible(
//                     child: TabBarView(
//                       controller: _controller,
//                       children: [
//                         _buildDetailList(),
//                         Container(child: Text('敬请期待...')),
//                       ],
//                     ),
//                   ),
//                 ],
//               )
//             : Container(),
//       ),
//     );
//   }

//   _buildDetailList() {
//     return ListView(
//       padding: EdgeInsets.all(0),
//       children: [...buildContents(), ..._buildVideoList()],
//     );
//   }

//   _buildVideoList() {
//     return videoList
//         .map((VideoModel mo) => VideoLargeCard(videoModel: mo))
//         .toList();
//   }

//   buildContents() {
//     return [
//       VideoHeader(owner: videoModel!.owner),
//       ExpandableContent(mo: videoModel!),
//       VideoToolBar(
//         detailMo: videoDetailMo,
//         videoModel: videoModel!,
//         onLike: _doLike,
//         onUnLike: _onUnLike,
//         onFavorite: _onFavorite,
//       ),
//     ];
//   }

//   ///点赞
//   _doLike() async {
//     try {
//       var result = await LikeDao.like(videoModel!.vid, !videoDetailMo!.isLike);
//       print(result);
//       videoDetailMo!.isLike = !videoDetailMo!.isLike;
//       if (videoDetailMo!.isLike) {
//         videoModel!.like += 1;
//       } else {
//         videoModel!.like -= 1;
//       }
//       setState(() {
//         videoDetailMo = videoDetailMo;
//         videoModel = videoModel;
//       });
//       showToast(result['msg']);
//     } on NeedAuth catch (e) {
//       print(e);
//       showWarnToast(e.message);
//     } on HiNetError catch (e) {
//       print(e);
//     }
//   }

//   ///取消点赞
//   void _onUnLike() {}

//   ///收藏
//   void _onFavorite() async {
//     try {
//       var result = await FavoriteDao.favorite(
//         videoModel!.vid,
//         !videoDetailMo!.isFavorite,
//       );
//       print(result);
//       videoDetailMo!.isFavorite = !videoDetailMo!.isFavorite;
//       if (videoDetailMo!.isFavorite) {
//         videoModel!.favorite += 1;
//       } else {
//         videoModel!.favorite -= 1;
//       }
//       setState(() {
//         videoDetailMo = videoDetailMo;
//         videoModel = videoModel;
//       });
//       showToast(result['msg']);
//     } on NeedAuth catch (e) {
//       print(e);
//       showWarnToast(e.message);
//     } on HiNetError catch (e) {
//       print(e);
//     }
//   }

//   _buildTabNavigation() {
//     //使用Material实现阴影效果
//     return Material(
//       elevation: 5,
//       shadowColor: Colors.grey[100],
//       child: Container(
//         alignment: Alignment.centerLeft,
//         height: 39,
//         color: Colors.white,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Expanded(child: _tabBar()),
//             _buildBarrageBtn(),
//           ],
//         ),
//       ),
//     );
//   }

//   _buildBarrageBtn() {
//     return BarrageSwitch(
//       inoutShowing: _inoutShowing,
//       onShowInput: () {
//         setState(() {
//           _inoutShowing = true;
//         });
//         HiOverlay.show(
//           context,
//           child: BarrageInput(
//             onTabClose: () {
//               setState(() {
//                 _inoutShowing = false;
//               });
//             },
//           ),
//         ).then((value) {
//           if (!mounted) return;
//           print('---input:$value');
//           _barrageController.send(value);
//         });
//       },
//       onBarrageSwitch: (open) {
//         if (open) {
//           _barrageController.play();
//         } else {
//           _barrageController.pause();
//         }
//       },
//     );
//   }

//   _tabBar() {
//     return HiTab(
//       tabs.map<Tab>((name) {
//         return Tab(text: name);
//       }).toList(),
//       controller: _controller,
//     );
//   }

//   _buildVideoView() {
//     var model = videoModel;
//     return VideoView(
//       key: ValueKey(model!.vid),
//       model.url!,
//       cover: model.cover,
//       overlayUI: videoAppBar(),
//       barrageUI: HiBarrage(
//         headers: HiConstants.headers(),
//         controller: _barrageController,
//         vid: model.vid,
//         autoPlay: true,
//       ),
//     );
//   }
// }
