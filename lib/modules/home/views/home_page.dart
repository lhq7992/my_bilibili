import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_flutter_app/util/view_util.dart';
import 'package:my_flutter_app/widget/hi_tab.dart';
import 'package:my_flutter_app/widget/home_listview.dart';
import 'package:my_flutter_app/widget/loading_container.dart';
import 'package:my_flutter_app/routes/navigation_bar.dart';

import '../controllers/home_controller.dart';

class HomePage extends GetView<HomeController> {
  final ValueChanged<int>? onJumpTo;

  const HomePage({super.key, this.onJumpTo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => LoadingContainer(
          isLoading: controller.isLoading.value,
          child: Column(
            children: [
              NavigationBarPlus(
                height: 50,
                child: _appBar(),
                color: Colors.white,
              ),
              if (controller.tabController != null &&
                  controller.categoryList.isNotEmpty) ...[
                Container(
                  decoration: bottomBoxShadow(context),
                  child: _tabBar(controller.tabController),
                ),
                Flexible(
                  child: TabBarView(
                    controller: controller.tabController,
                    children: controller.categoryList.map((tab) {
                      return Home_ListView(
                        categoryName: tab.name,
                        bannerList: tab.name == '推荐'
                            ? controller.bannerList
                            : null,
                      );
                    }).toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  ///自定义顶部tab
  _tabBar(TabController? tabController) {
    return HiTab(
      controller.categoryList.map<Tab>((tab) {
        return Tab(text: tab.name);
      }).toList(),
      controller: tabController,
      fontSize: 15,
      borderWidth: 3,
      isScrollable: true,
      unselectedLabelColor: Colors.black54,
      // insets: 26,
    );
  }

  Widget _appBar() {
    return Padding(
      padding: EdgeInsets.only(left: 15, right: 15),
      child: Row(
        children: [
          InkWell(
            onTap: () {
              if (onJumpTo != null) {
                onJumpTo!(3);
              }
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(23),
              child: Image(
                height: 46,
                width: 46,
                image: AssetImage('images/avatar.png'),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 15, right: 15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: EdgeInsets.only(left: 10),
                  height: 32,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(color: Colors.grey[100]),
                  child: Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              // _mockCrash();
            },
            child: Icon(Icons.explore_outlined, color: Colors.grey),
          ),
          InkWell(
            onTap: () {
              // HiNavigator.getInstance().onJumpTo(RouteStatus.notice);
            },
            child: Padding(
              padding: EdgeInsets.only(left: 12),
              child: Icon(Icons.mail_outline, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}

// class _HomePageState extends HiState<HomePage> with TickerProviderStateMixin {
//   TabController? _controller;
//   List<CategoryMo> categoryList = [];
//   List<BannerMo> bannerList = [];
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }

//   @override
//   void dispose() {
//     _controller?.dispose();
//     super.dispose();
//   }

//   void loadData() async {
//     try {
//       HomeMo result = await HomeDao.get('推荐');
//       // print('loadData():$result');
//       final categories = result.categoryList;
//       if (categories != null && categories.isNotEmpty) {
//         // tab 长度变化后需要重新创建 TabController
//         _controller?.dispose();
//         _controller = TabController(length: categories.length, vsync: this);
//       }
//       setState(() {
//         categoryList = result.categoryList ?? [];
//         bannerList = result.bannerList ?? [];
//         _isLoading = false;
//       });
//     } on NeedAuth catch (e) {
//       print(e);
//       showWarnToast(e.message);
//       setState(() {
//         _isLoading = false;
//       });
//     } on HiNetError catch (e) {
//       print(e);
//       showWarnToast(e.message);
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: LoadingContainer(
//         isLoading: _isLoading,
//         child: Column(
//           children: [
//             NavigationBarPlus(
//               height: 50,
//               child: _appBar(),
//               color: Colors.white,
//               // statusStyle: StatusStyle.LIGHT_CONTENT,
//             ),
//             if (_controller != null) ...[
//               Container(
//                 decoration: bottomBoxShadow(context),
//                 child: _tabBar(),
//                 // padding: EdgeInsets.only(left: 5, right: 15),
//               ),
//               Flexible(
//                 child: TabBarView(
//                   controller: _controller,
//                   children: categoryList.map((tab) {
//                     return Home_ListView(
//                       categoryName: tab.name,
//                       bannerList: tab.name == '推荐' ? bannerList : null,
//                     );
//                   }).toList(),
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   ///自定义顶部tab
//   _tabBar() {
//     return HiTab(
//       categoryList.map<Tab>((tab) {
//         return Tab(text: tab.name);
//       }).toList(),
//       controller: _controller,
//       fontSize: 15,
//       borderWidth: 3,
//       isScrollable: true,
//       unselectedLabelColor: Colors.black54,
//       // insets: 26,
//     );
//   }

//   Widget _appBar() {
//     return Padding(
//       padding: EdgeInsets.only(left: 15, right: 15),
//       child: Row(
//         children: [
//           InkWell(
//             onTap: () {
//               if (widget.onJumpTo != null) {
//                 widget.onJumpTo!(3);
//               }
//             },
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(23),
//               child: Image(
//                 height: 46,
//                 width: 46,
//                 image: AssetImage('images/avatar.png'),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: EdgeInsets.only(left: 15, right: 15),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(16),
//                 child: Container(
//                   padding: EdgeInsets.only(left: 10),
//                   height: 32,
//                   alignment: Alignment.centerLeft,
//                   decoration: BoxDecoration(color: Colors.grey[100]),
//                   child: Icon(Icons.search, color: Colors.grey),
//                 ),
//               ),
//             ),
//           ),
//           InkWell(
//             onTap: () {
//               // _mockCrash();
//             },
//             child: Icon(Icons.explore_outlined, color: Colors.grey),
//           ),
//           InkWell(
//             onTap: () {
//               // HiNavigator.getInstance().onJumpTo(RouteStatus.notice);
//             },
//             child: Padding(
//               padding: EdgeInsets.only(left: 12),
//               child: Icon(Icons.mail_outline, color: Colors.grey),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
