import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_base/color.dart';
import 'package:my_flutter_app/modules/favorite/views/favorite_page.dart';
import 'package:my_flutter_app/modules/home/views/home_page.dart';
import 'package:my_flutter_app/modules/main/controllers/main_controller.dart';
import 'package:my_flutter_app/modules/profile/views/profile_page.dart';
import 'package:my_flutter_app/page/ranking_page.dart';

// 主页(根页面)
// ignore: must_be_immutable
class MainPage extends GetView<MainController> {
  final _defaultColor = Colors.grey;
  final _activeColor = primary;

  MainPage({super.key});
  List<Widget> pages = [];

  @override
  Widget build(BuildContext context) {
    pages = [
      HomePage(onJumpTo: (index) => controller.onJumpTo(index)),
      RankingPage(),
      FavoritePage(),
      ProfilePage(),
    ];
    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        onPageChanged: (index) => controller.onJumpTo(index),
        physics: NeverScrollableScrollPhysics(),
        children: pages,
      ),

      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: (index) => controller.onJumpTo(index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: _activeColor,
          items: [
            _bottomItem('首页', Icons.home),
            _bottomItem('排行', Icons.local_fire_department),
            _bottomItem('收藏', Icons.favorite),
            _bottomItem('我的', Icons.live_tv),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _bottomItem(String title, IconData icon) {
    return BottomNavigationBarItem(
      icon: Icon(icon, color: _defaultColor),
      activeIcon: Icon(icon, color: _activeColor),
      label: title,
    );
  }
}

// class _MainPageState extends State<MainPage> {
//   final _defaultColor = Colors.grey;
//   final _activeColor = primary;
//   int _currentIndex = 0;
//   static int initialPage = 0;
//   final PageController _controller = PageController(initialPage: initialPage);
//   late List<Widget> _pages;

//   @override
//   void initState() {
//     super.initState();
//     FavoriteBinding().dependencies();
//   }

//   @override
//   Widget build(BuildContext context) {
//     _pages = [
//       HomePage(onJumpTo: (index) => _onJumpTo(index, pageChange: false)),
//       RankingPage(),
//       FavoritePage(),
//       ProfilePage(),
//     ];

//     return Scaffold(
//       body: PageView(
//         controller: _controller,
//         onPageChanged: (index) => _onJumpTo(index, pageChange: true),
//         physics: NeverScrollableScrollPhysics(),
//         children: _pages,
//       ),

//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) => _onJumpTo(index),
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: _activeColor,
//         items: [
//           _bottomItem('首页', Icons.home),
//           _bottomItem('排行', Icons.local_fire_department),
//           _bottomItem('收藏', Icons.favorite),
//           _bottomItem('我的', Icons.live_tv),
//         ],
//       ),
//     );
//   }

//   BottomNavigationBarItem _bottomItem(String title, IconData icon) {
//     return BottomNavigationBarItem(
//       icon: Icon(icon, color: _defaultColor),
//       activeIcon: Icon(icon, color: _activeColor),
//       label: title,
//     );
//   }

//   void _onJumpTo(int index, {pageChange = false}) {
//     // if (!pageChange) {
//     //让PageView展示对应tab
//     _controller.jumpToPage(index);
//     // } else {
//     // }
//     setState(() {
//       //控制选中第一个tab
//       _currentIndex = index;
//     });
//   }
// }
