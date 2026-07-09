import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hi_net/core/hi_error.dart';
import 'package:my_flutter_app/util/toast.dart';

abstract class BaseListController<M, L> extends GetxController {
  RxList<L> dataList = RxList<L>();
  RxInt pageIndex = 1.obs;
  RxBool loading = false.obs;
  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() {
      var dis =
          scrollController.position.maxScrollExtent -
          scrollController.position.pixels;
      print('dis:$dis');
      //当距离底部不足300时加载更多
      if (dis < 300 &&
          !loading.value &&
          //fix 当列表高度不满屏幕高度时不执行加载更多
          scrollController.position.maxScrollExtent != 0) {
        print('------_loadData---');
        loadData(loadMore: true);
      }
    });
    loadData();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  ///获取对应页码的数据
  Future<M> getData(int pageIndex);

  ///从MO中解析出list数据
  List<L> parseList(M result);

  Future<void> loadData({loadMore = false}) async {
    if (loading.value) {
      print("上次加载还没完成...");
      return;
    }
    loading.value = true;
    if (!loadMore) {
      pageIndex.value = 1;
    }
    var currentIndex = pageIndex.value + (loadMore ? 1 : 0);
    print('loading:currentIndex:$currentIndex');
    try {
      var result = await getData(currentIndex);
      if (loadMore) {
        //合成一个新数组
        dataList.value = [...dataList.value, ...parseList(result)];
        if (parseList(result).length != 0) {
          pageIndex++;
        }
      } else {
        dataList.value = parseList(result);
      }
      // Future.delayed(Duration(milliseconds: 1000), () {
        loading.value = false;
      // });
    } on NeedAuth catch (e) {
      loading.value = false;
      print(e);
      showWarnToast(e.message);
    } on HiNetError catch (e) {
      loading.value = false;
      print(e);
      showWarnToast(e.message);
    }
  }
}
