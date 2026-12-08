import 'dart:math';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Renders an ambient interactive 3D particle mesh and glowing light nodes
/// that respond fluidly to cursor movement across the portfolio screen.
class ImmersiveParticleBackground extends StatefulWidget {
  final Widget child;

  const ImmersiveParticleBackground({super.key, required this.child});

  @override
  State<ImmersiveParticleBackground> createState() => _ImmersiveParticleBackgroundState();
}

class _ImmersiveParticleBackgroundState extends State<ImmersiveParticleBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Offset _mousePos = Offset.zero;
  final List<_Particle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    for (int i = 0; i < 35; i++) {
      _particles.add(_Particle(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        dx: (_random.nextDouble() - 0.5) * 0.0008,
        dy: (_random.nextDouble() - 0.5) * 0.0008,
        radius: _random.nextDouble() * 2.5 + 1.0,
        opacity: _random.nextDouble() * 0.5 + 0.2,
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onHover: (event) {
        setState(() {
          _mousePos = event.localPosition;
        });
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          for (var p in _particles) {
            p.x += p.dx;
            p.y += p.dy;
            if (p.x < 0) p.x = 1.0;
            if (p.x > 1.0) p.x = 0.0;
            if (p.y < 0) p.y = 1.0;
            if (p.y > 1.0) p.y = 0.0;
          }

          return CustomPaint(
            painter: _ParticlePainter(
              particles: _particles,
              mousePos: _mousePos,
              isDark: isDark,
            ),
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}

class _Particle {
  double x;
  double y;
  double dx;
  double dy;
  double radius;
  double opacity;

  _Particle({
    required this.x,
    required this.y,
    required this.dx,
    required this.dy,
    required this.radius,
    required this.opacity,
  });
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final Offset mousePos;
  final bool isDark;

  _ParticlePainter({
    required this.particles,
    required this.mousePos,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    final primaryColor = AppColors.primary;
    final secondaryColor = AppColors.secondary;

    for (int i = 0; i < particles.length; i++) {
      final p1 = particles[i];
      final pos1 = Offset(p1.x * size.width, p1.y * size.height);

      if (mousePos != Offset.zero) {
        final distToMouse = (pos1 - mousePos).distance;
        if (distToMouse < 160) {
          linePaint.color = primaryColor.withValues(alpha: (1.0 - distToMouse / 160) * 0.25);
          canvas.drawLine(pos1, mousePos, linePaint);
        }
      }

      for (int j = i + 1; j < particles.length; j++) {
        final p2 = particles[j];
        final pos2 = Offset(p2.x * size.width, p2.y * size.height);
        final dist = (pos1 - pos2).distance;

        if (dist < 120) {
          linePaint.color = (isDark ? secondaryColor : primaryColor)
              .withValues(alpha: (1.0 - dist / 120) * 0.15);
          canvas.drawLine(pos1, pos2, linePaint);
        }
      }

      paint.color = (i % 2 == 0 ? primaryColor : secondaryColor)
          .withValues(alpha: isDark ? p1.opacity : p1.opacity * 0.7);
      canvas.drawCircle(pos1, p1.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}
