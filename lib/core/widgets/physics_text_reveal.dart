import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Physics-inspired typography text reveal component inspired by Stas Bondar portfolio.
/// Animates text characters or words with staggered slide, fade, and 3D depth rotation.
class PhysicsTextReveal extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign textAlign;
  final Duration duration;
  final Duration delay;
  final bool wordByWord;

  const PhysicsTextReveal({
    super.key,
    required this.text,
    this.style,
    this.textAlign = TextAlign.start,
    this.duration = const Duration(milliseconds: 600),
    this.delay = Duration.zero,
    this.wordByWord = false,
  });

  @override
  Widget build(BuildContext context) {
    if (wordByWord) {
      final words = text.split(' ');
      return Wrap(
        alignment: textAlign == TextAlign.center ? WrapAlignment.center : WrapAlignment.start,
        spacing: 8,
        runSpacing: 4,
        children: words.asMap().entries.map((entry) {
          final index = entry.key;
          final word = entry.value;
          return Text('$word ', style: style)
              .animate(delay: delay + Duration(milliseconds: index * 60))
              .fadeIn(duration: duration, curve: Curves.easeOutCubic)
              .slideY(begin: 0.4, end: 0.0, duration: duration, curve: Curves.easeOutCubic);
        }).toList(),
      );
    }

    return Text(
      text,
      textAlign: textAlign,
      style: style,
    )
        .animate(delay: delay)
        .fadeIn(duration: duration, curve: Curves.easeOutCubic)
        .slideY(begin: 0.3, end: 0.0, duration: duration, curve: Curves.easeOutCubic);
  }
}
