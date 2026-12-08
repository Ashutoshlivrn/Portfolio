import 'package:flutter/material.dart';

/// Provides a cinematic staggered entrance animation with 3D perspective rotation,
/// scale, and fade transitions for sections and feature cards.
class ScrollRevealAnimator extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final double initialOffsetY;
  final double initialScale;

  const ScrollRevealAnimator({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 800),
    this.delay = Duration.zero,
    this.initialOffsetY = 40.0,
    this.initialScale = 0.95,
  });

  @override
  State<ScrollRevealAnimator> createState() => _ScrollRevealAnimatorState();
}

class _ScrollRevealAnimatorState extends State<ScrollRevealAnimator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _slideAnim;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
    );

    _slideAnim = Tween<double>(
      begin: widget.initialOffsetY,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 1.0, curve: Curves.easeOutCubic),
    ));

    _scaleAnim = Tween<double>(
      begin: widget.initialScale,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 1.0, curve: Curves.easeOutCubic),
    ));

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..translateByDouble(0.0, _slideAnim.value, 0.0, 1.0),
          alignment: Alignment.center,
          child: Opacity(
            opacity: _fadeAnim.value,
            child: Transform.scale(
              scale: _scaleAnim.value,
              child: child,
            ),
          ),
        );
      },
      child: widget.child,
    );
  }
}
