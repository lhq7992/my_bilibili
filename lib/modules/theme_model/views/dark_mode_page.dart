import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_base/color.dart';
import '../controllers/theme_model_controller.dart';

///夜间模式页面
class DarkModePage extends GetView<ThemeModelController> {
  const DarkModePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('夜间模式')),
      body: ListView.separated(
        itemBuilder: (BuildContext context, int index) => _item(index),
        separatorBuilder: (BuildContext context, int index) => const Divider(),
        itemCount: ThemeModelController.items.length,
      ),
    );
  }

  Widget _item(int index) {
    var theme = ThemeModelController.items[index];
    return InkWell(
      onTap: () => controller.setTheme(theme['mode'] as ThemeMode),
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 50,
        child: Row(
          children: [
            Expanded(child: Text(theme['name'] as String)),
            Obx(
              () => Opacity(
                opacity: controller.currentTheme['mode'] == theme['mode']
                    ? 1
                    : 0,
                child: const Icon(Icons.done, color: primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class _DarkModePageState extends State<DarkModePage> {
//   static const _items = [
//     {"name": '跟随系统', "mode": ThemeMode.system},
//     {"name": '开启', "mode": ThemeMode.dark},
//     {"name": '关闭', "mode": ThemeMode.light},
//   ];

//   late Map<String, Object> _currentTheme;

//   @override
//   void initState() {
//     super.initState();
//     _currentTheme = _items.firstWhere(
//       (item) =>
//           item['mode'] == (Get.rootController.themeMode ?? ThemeMode.system),
//       orElse: () => _items.first,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('夜间模式')),
//       body: ListView.separated(
//         itemBuilder: (BuildContext context, int index) => _item(index),
//         separatorBuilder: (BuildContext context, int index) => const Divider(),
//         itemCount: _items.length,
//       ),
//     );
//   }

//   Widget _item(int index) {
//     var theme = _items[index];
//     return InkWell(
//       onTap: () {
//         final mode = theme['mode'] as ThemeMode;
//         Get.changeThemeMode(mode);
//         // syncStatusBarWithTheme();
//         setState(() {
//           _currentTheme = theme;
//         });
//       },
//       child: Container(
//         alignment: Alignment.centerLeft,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         height: 50,
//         child: Row(
//           children: [
//             Expanded(child: Text(theme['name'] as String)),
//             Opacity(
//               opacity: _currentTheme == theme ? 1 : 0,
//               child: const Icon(Icons.done, color: primary),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
