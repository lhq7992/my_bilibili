import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_base/color.dart';
import 'package:my_flutter_app/modules/baselist_controller.dart';

///通用底层带分页和刷新的页面框架
///M为Dao返回数据模型，L为列表数据模型，T为具体widget
abstract class BaseListView<M, L> extends GetView<BaseListController<M, L>> {
  const BaseListView({super.key});

  get contentChild;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.loadData,
      color: primary,
      child: MediaQuery.removePadding(
        removeTop: true,
        context: context,
        child: contentChild,
      ),
    );
  }

}
