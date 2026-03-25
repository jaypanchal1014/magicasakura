import 'package:flutter/material.dart';
import 'dart:math';

class SakuraAnimation extends StatefulWidget {
  const SakuraAnimation({super.key});

  @override
  State<SakuraAnimation> createState() => _SakuraAnimationState();
}

class _SakuraAnimationState extends State<SakuraAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  final Random random = Random();

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
    super.initState();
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
          painter: SakuraPainter(controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class SakuraPainter extends CustomPainter {
  final double progress;
  final Random random = Random();

  SakuraPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.pinkAccent;

    for (int i = 0; i < 20; i++) {
      double x = random.nextDouble() * size.width;
      double y = ((progress * 0.1) * size.height + i * 40) % size.height;

      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, y), width: 6, height: 10),
        paint..color = Colors.pinkAccent,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
