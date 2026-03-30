import 'package:flutter/material.dart';

class ShrinkButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  final double shrinkScale;
  final bool disabled;

  const ShrinkButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.shrinkScale = 0.9,
    this.disabled = false,
  });

  @override
  ShrinkButtonState createState() => ShrinkButtonState();
}

class ShrinkButtonState extends State<ShrinkButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.disabled == false) {
          widget.onPressed();
        }
      },
      onTapDown: (d) {
        if (widget.disabled == false) {
          _controller.forward();
        }
      },
      onTapUp: (d) {
        Future.delayed(const Duration(milliseconds: 100), () {
          if (widget.disabled == false) {
            try {
              _controller.reverse();
            } catch (e) {
              debugPrint(e.toString());
            }
          }
        });
      },
      onTapCancel: () {
        Future.delayed(const Duration(milliseconds: 100), () {
          if (widget.disabled == false) {
            try {
              _controller.reverse();
            } catch (e) {
              debugPrint(e.toString());
            }
          }
        });
      },
      behavior: HitTestBehavior.translucent,
      child: ScaleTransition(
        scale: Tween<double>(
          begin: 1.0,
          end: widget.shrinkScale,
        ).animate(_controller),
        child: widget.child,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
