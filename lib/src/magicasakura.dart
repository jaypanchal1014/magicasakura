library magicasakura;

import 'dart:math';
import 'package:flutter/material.dart';

enum SakuraRotationType {
  none,
  spin,
  swing,
  circular,
}

class SakuraAnimation extends StatefulWidget {
  final double speed;
  final int petalCount;
  final double petalSize;
  final double windStrength;
  final SakuraRotationType rotationType;
  final List<Color>? petalColors;

  const SakuraAnimation({
    super.key,
    this.speed = 0.05,
    this.petalCount = 30,
    this.petalSize = 10,
    this.windStrength = 0.3,
    this.rotationType = SakuraRotationType.spin,
    this.petalColors,
  });

  @override
  State<SakuraAnimation> createState() => _SakuraAnimationState();
}

class _SakuraAnimationState extends State<SakuraAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return CustomPaint(
          painter: SakuraPainter(
            progress: controller.value,
            speed: widget.speed,
            petalCount: widget.petalCount,
            petalSize: widget.petalSize,
            windStrength: widget.windStrength,
            rotationType: widget.rotationType,
            petalColors: widget.petalColors,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class SakuraPainter extends CustomPainter {
  final double progress;
  final double speed;
  final int petalCount;
  final double petalSize;
  final double windStrength;
  final SakuraRotationType rotationType;
  final List<Color>? petalColors;

  final Random random = Random();

  SakuraPainter({
    required this.progress,
    required this.speed,
    required this.petalCount,
    required this.petalSize,
    required this.windStrength,
    required this.rotationType,
    required this.petalColors,
  });

  Color getRandomColor() {
    if (petalColors == null || petalColors!.isEmpty) {
      return Colors.pinkAccent;
    }
    return petalColors![random.nextInt(petalColors!.length)];
  }

  @override
  void paint(Canvas canvas, Size size) {

    for (int i = 0; i < petalCount; i++) {

      final paint = Paint()..color = getRandomColor();

      double baseX = random.nextDouble() * size.width;

      double wind = sin(progress * 2 * pi + i) * 30 * windStrength;

      double x = baseX + wind;

      double y = (progress * size.height * speed + i * 60) % size.height;

      canvas.save();

      switch (rotationType) {

        case SakuraRotationType.spin:
          canvas.translate(x, y);
          canvas.rotate(progress * 2 * pi);
          drawPetal(canvas, paint);
          break;

        case SakuraRotationType.swing:
          double swing = sin(progress * 2 * pi + i) * 0.5;
          canvas.translate(x, y);
          canvas.rotate(swing);
          drawPetal(canvas, paint);
          break;

        case SakuraRotationType.circular:
          double radius = 20;
          x = x + cos(progress * 2 * pi + i) * radius;
          y = y + sin(progress * 2 * pi + i) * radius;
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(x, y),
              width: petalSize,
              height: petalSize * 1.6,
            ),
            paint,
          );
          break;

        case SakuraRotationType.none:
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(x, y),
              width: petalSize,
              height: petalSize * 1.6,
            ),
            paint,
          );
          break;
      }

      canvas.restore();
    }
  }

  void drawPetal(Canvas canvas, Paint paint) {
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: petalSize,
        height: petalSize * 1.6,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}