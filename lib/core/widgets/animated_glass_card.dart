import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';

/// An extraordinary interactive 3D glass card widget featuring mouse-driven
/// 3D tilt rotation, depth elevation, glowing border highlights, and smooth physics spring easing.
class AnimatedGlassCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double borderRadius;
  final Color? hoverBorderColor;
  final Color? backgroundColor;
  final bool enableTilt;

  const AnimatedGlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.borderRadius = 16.0,
    this.hoverBorderColor,
    this.backgroundColor,
    this.enableTilt = true,
  });

  @override
  State<AnimatedGlassCard> createState() => _AnimatedGlassCardState();
}

class _AnimatedGlassCardState extends State<AnimatedGlassCard> {
  bool _isHovered = false;
  double _tiltX = 0.0;
  double _tiltY = 0.0;

  void _onPointerHover(PointerHoverEvent event, Size size) {
    if (!widget.enableTilt) return;
    final center = Offset(size.width / 2, size.height / 2);
    final localPosition = event.localPosition;

    final dx = (localPosition.dx - center.dx) / center.dx;
    final dy = (localPosition.dy - center.dy) / center.dy;

    setState(() {
      _tiltX = -dy * 0.08;
      _tiltY = dx * 0.08;
    });
  }

  void _onPointerExit(PointerExitEvent event) {
    setState(() {
      _isHovered = false;
      _tiltX = 0.0;
      _tiltY = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final defaultBg = widget.backgroundColor ??
        (isDark ? AppColors.darkCard : AppColors.lightCard);
    final hoveredBg = isDark ? AppColors.darkCardHover : AppColors.lightCardHover;

    final defaultBorder = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final hoverBorder = widget.hoverBorderColor ?? AppColors.primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onHover: (event) => _onPointerHover(event, Size(constraints.maxWidth > 0 ? constraints.maxWidth : 300, 250)),
          onExit: _onPointerExit,
          cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
          child: GestureDetector(
            onTap: widget.onTap,
            child: TweenAnimationBuilder<Matrix4>(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              tween: Matrix4Tween(
                begin: Matrix4.identity(),
                end: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..translateByDouble(0.0, _isHovered ? -6.0 : 0.0, _isHovered ? 20.0 : 0.0, 1.0)
                  ..rotateX(_tiltX)
                  ..rotateY(_tiltY),
              ),
              builder: (context, matrix, child) {
                return Transform(
                  transform: matrix,
                  alignment: Alignment.center,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    padding: widget.padding ?? const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: _isHovered ? hoveredBg : defaultBg,
                      borderRadius: BorderRadius.circular(widget.borderRadius),
                      border: Border.all(
                        color: _isHovered ? hoverBorder : defaultBorder,
                        width: _isHovered ? 1.5 : 1.0,
                      ),
                      boxShadow: [
                        if (_isHovered)
                          BoxShadow(
                            color: (widget.hoverBorderColor ?? AppColors.primary).withValues(alpha: 0.22),
                            blurRadius: 28,
                            spreadRadius: 2,
                            offset: const Offset(0, 14),
                          )
                        else
                          BoxShadow(
                            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                      ],
                    ),
                    child: child,
                  ),
                );
              },
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}
