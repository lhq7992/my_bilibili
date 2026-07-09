import 'package:hi_barrage/ibarrage.dart';

///弹幕控制器，替代 GlobalKey 操作弹幕
class BarrageController {
  IBarrage? _barrage;

  void attach(IBarrage barrage) {
    _barrage = barrage;
  }

  void detach(IBarrage barrage) {
    if (_barrage == barrage) {
      _barrage = null;
    }
  }

  void send(String? message) {
    if (message == null) return;
    _barrage?.send(message);
  }

  void play() {
    _barrage?.play();
  }

  void pause() {
    _barrage?.pause();
  }
}
