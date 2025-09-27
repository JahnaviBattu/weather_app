import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedLoader extends StatefulWidget {
  const AnimatedLoader({super.key});

  @override
  State<AnimatedLoader> createState() => _AnimatedLoaderState();
}

class _AnimatedLoaderState extends State<AnimatedLoader> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: _controller.value * 6.2831, // 2 * pi
                child: child,
              );
            },
            child: CustomPaint(painter: _SunSpinnerPainter()),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Fetching the latest weather...', style: TextStyle(fontSize: 16)),
      ],
    );
  }
}

class _SunSpinnerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width * 0.18;

    Paint paint = Paint()..style = PaintingStyle.fill;

    paint.color = Colors.amber;
    canvas.drawCircle(center, radius, paint);

    Paint rayPaint = Paint()
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..color = Colors.amber.shade700;
    for (int i = 0; i < 8; i++) {
      double angle = i * (3.14159 / 4);
      Offset p1 = Offset(center.dx + radius * 1.6 * cos(angle), center.dy + radius * 1.6 * sin(angle));
      Offset p2 = Offset(center.dx + radius * 3.0 * cos(angle), center.dy + radius * 3.0 * sin(angle));
      canvas.drawLine(p1, p2, rayPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
