import 'package:flutter/material.dart';

/// Fades [child] in after [delay] milliseconds while it slides (or scales) into
/// place. Giving screen items increasing delays makes them appear one by one.
class StaggerIn extends StatefulWidget {
  const StaggerIn({
    super.key,
    required this.delay,
    required this.child,
    this.duration = 180,
    this.from = const Offset(0, 0.3),
    this.scale = false,
  });

  /// Slides in from the left.
  const StaggerIn.left({
    super.key,
    required this.delay,
    required this.child,
    this.duration = 165,
  }) : from = const Offset(-0.3, 0),
       scale = false;

  /// Grows into place instead of sliding.
  const StaggerIn.scale({
    super.key,
    required this.delay,
    required this.child,
    this.duration = 180,
  }) : from = Offset.zero,
       scale = true;

  final int delay;
  final int duration;
  final Offset from;
  final bool scale;
  final Widget child;

  @override
  State<StaggerIn> createState() => _StaggerInState();
}

class _StaggerInState extends State<StaggerIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    final total = widget.delay + widget.duration;
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: total),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Interval(widget.delay / total, 1, curve: Curves.easeOutCubic),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: widget.scale
          ? ScaleTransition(scale: _animation, child: widget.child)
          : SlideTransition(
              position: Tween(
                begin: widget.from,
                end: Offset.zero,
              ).animate(_animation),
              child: widget.child,
            ),
    );
  }
}
