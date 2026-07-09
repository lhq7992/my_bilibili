import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:hi_base/view_util.dart';
import 'package:my_flutter_app/modules/profile/controllers/profile_controller.dart';
import 'package:my_flutter_app/widget/benefit_card.dart';
import 'package:my_flutter_app/widget/course_card.dart';
import 'package:my_flutter_app/widget/dark_mode_item.dart';
import 'package:my_flutter_app/widget/hi_banner.dart';
import 'package:my_flutter_app/widget/hi_blur.dart';
import 'package:my_flutter_app/widget/hi_flexible_header.dart';

///我的页面
class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: NestedScrollView(
          controller: controller.scrollController,
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[_buildAppBar()];
          },
          body: ListView(
            padding: EdgeInsets.only(top: 10),
            children: [..._buildContentList()],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildContentList() {
    if (controller.profileMo.value == null) {
      return [];
    }
    return [
      _buildBanner(),
      CourseCard(courseList: controller.profileMo.value!.courseList),
      BenefitCard(benefitList: controller.profileMo.value!.benefitList),
      DarkModelItem(),
    ];
  }

  _buildBanner() {
    return HiBanner(
      controller.profileMo.value!.bannerList,
      bannerHeight: 120,
      padding: EdgeInsets.only(left: 10, right: 10),
    );
  }

  _buildAppBar() {
    return SliverAppBar(
      //扩展高度
      expandedHeight: 160,
      //标题栏是否固定
      pinned: true,
      //定义股东空间
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        titlePadding: EdgeInsets.only(left: 0),
        title: _buildHead(),
        background: Stack(
          children: [
            Positioned.fill(
              child: cachedImage(
                'https://www.devio.org/img/beauty_camera/beauty_camera4.jpg',
              ),
            ),
            Positioned.fill(child: HiBlur(sigma: 20)),
            Positioned(child: _buildProfileTab(), bottom: 0, left: 0, right: 0),
          ],
        ),
      ),
    );
  }

  _buildProfileTab() {
    if (controller.profileMo.value == null) return Container();
    return Container(
      padding: EdgeInsets.only(top: 5, bottom: 5),
      decoration: BoxDecoration(color: Colors.white54),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildIconText('收藏', controller.profileMo.value!.favorite),
          _buildIconText('点赞', controller.profileMo.value!.like),
          _buildIconText('浏览', controller.profileMo.value!.browsing),
          _buildIconText('金币', controller.profileMo.value!.coin),
          _buildIconText('粉丝', controller.profileMo.value!.fans),
        ],
      ),
    );
  }

  _buildIconText(String text, int count) {
    return Column(
      children: [
        Text('$count', style: TextStyle(fontSize: 15, color: Colors.black87)),
        Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  _buildHead() {
    if (controller.profileMo.value == null) return Container();
    return HiFlexibleHeader(
      name: controller.profileMo.value!.name,
      face: controller.profileMo.value!.face,
      controller: controller.scrollController,
    );
  }
}

//   void _loadData() async {
//     try {
//       ProfileMo result = await ProfileDao.get();
//       print(result);
//       setState(() {
//         _profileMo = result;
//       });
//     } on NeedAuth catch (e) {
//       showWarnToast(e.message);
//     } on HiNetError catch (e) {
//       showWarnToast(e.message);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Scaffold(
//       body: NestedScrollView(
//         controller: _controller,
//         headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
//           return <Widget>[_buildAppBar()];
//         },
//         body: ListView(
//           padding: EdgeInsets.only(top: 10),
//           children: [..._buildContentList()],
//         ),
//       ),
//     );
//   }

//   List<Widget> _buildContentList() {
//     if (_profileMo == null) {
//       return [];
//     }
//     return [
//       _buildBanner(),
//       CourseCard(courseList: _profileMo!.courseList),
//       BenefitCard(benefitList: _profileMo!.benefitList),
//       DarkModelItem(),
//     ];
//   }

//   _buildBanner() {
//     return HiBanner(
//       _profileMo!.bannerList,
//       bannerHeight: 120,
//       padding: EdgeInsets.only(left: 10, right: 10),
//     );
//   }

//   _buildAppBar() {
//     return SliverAppBar(
//       //扩展高度
//       expandedHeight: 160,
//       //标题栏是否固定
//       pinned: true,
//       //定义股东空间
//       flexibleSpace: FlexibleSpaceBar(
//         collapseMode: CollapseMode.parallax,
//         titlePadding: EdgeInsets.only(left: 0),
//         title: _buildHead(),
//         background: Stack(
//           children: [
//             Positioned.fill(
//               child: cachedImage(
//                 'https://www.devio.org/img/beauty_camera/beauty_camera4.jpg',
//               ),
//             ),
//             Positioned.fill(child: HiBlur(sigma: 20)),
//             Positioned(child: _buildProfileTab(), bottom: 0, left: 0, right: 0),
//           ],
//         ),
//       ),
//     );
//   }

//   _buildProfileTab() {
//     if (_profileMo == null) return Container();
//     return Container(
//       padding: EdgeInsets.only(top: 5, bottom: 5),
//       decoration: BoxDecoration(color: Colors.white54),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildIconText('收藏', _profileMo!.favorite),
//           _buildIconText('点赞', _profileMo!.like),
//           _buildIconText('浏览', _profileMo!.browsing),
//           _buildIconText('金币', _profileMo!.coin),
//           _buildIconText('粉丝', _profileMo!.fans),
//         ],
//       ),
//     );
//   }

//   _buildIconText(String text, int count) {
//     return Column(
//       children: [
//         Text('$count', style: TextStyle(fontSize: 15, color: Colors.black87)),
//         Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
//       ],
//     );
//   }

//   _buildHead() {
//     if (_profileMo == null) return Container();
//     return HiFlexibleHeader(
//       name: _profileMo!.name,
//       face: _profileMo!.face,
//       controller: _controller,
//     );
//   }

//   @override
//   bool get wantKeepAlive => true;
// }
