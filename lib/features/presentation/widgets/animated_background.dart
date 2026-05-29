import 'package:flicktv_assignment/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: DotPainter(), child: const SizedBox.expand());
  }
}

class DotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double spacing = 12;
    const double radius = 1.2;

    for (double y = 0; y < size.height; y += spacing) {
      for (double x = 0; x < size.width; x += spacing) {
        // Alternate row offset for grid style
        final offsetX = ((y ~/ spacing) % 2 == 0) ? x : x + (spacing / 2);

        // Stronger at top, fade downward
        double opacity = 1 - (y / (size.height * 0.9));

        opacity = opacity.clamp(0.0, 1.0);

        final paint = Paint()
          ..color = AppColors.colorFFB000.withValues(alpha: opacity * 0.22)
          ..style = PaintingStyle.fill;

        canvas.drawCircle(Offset(offsetX, y), radius, paint);
      }
    }

    // Bottom fade overlay
    final fadePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.transparent, Colors.transparent],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), fadePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
