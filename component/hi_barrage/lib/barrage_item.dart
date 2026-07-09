import 'package:flutter/material.dart';
import 'package:hi_barrage/barrage_transition.dart';

///弹幕widget
class BarrageItem extends StatefulWidget {
  final String id;
  final double top;
  final Widget child;
  final ValueChanged onComplete;
  final Duration duration;

  const BarrageItem({
    super.key,
    required this.id,
    required this.top,
    required this.onComplete,
    this.duration = const Duration(milliseconds: 9000),
    required this.child,
  });

  @override
  State<BarrageItem> createState() => _BarrageItemState();
}

class _BarrageItemState extends State<BarrageItem> {
  //fix 动画状态错乱
  final _key = GlobalKey<BarrageTransitionState>();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      top: widget.top,
      child: BarrageTransition(
        key: _key,
        onComplete: (v) {
          widget.onComplete(widget.id);
        },
        duration: widget.duration,
        child: widget.child,
      ),
    );
  }
}
