import 'dart:math';

import 'package:flutter/material.dart';

class WorkoutTimer extends StatelessWidget {
  final int minutes;
  final int seconds;

  const WorkoutTimer({super.key, required this.minutes, required this.seconds});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160, // ✅ section height
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          /// Half Arc
          CustomPaint(painter: TimerHalfArcPainter(), size: Size.infinite),

          /// Time (manually positioned)
          Positioned(
            bottom: 1, // 🔥 KEY VALUE (adjust 28–36 if needed)
            left: 0,
            right: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  minutes.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 6,
                  ),
                ),
                const Text(
                  ':',
                  style: TextStyle(fontSize: 60, fontWeight: FontWeight.w300),
                ),
                Text(
                  seconds.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TimerHalfArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1732A4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    final center = Offset(
      size.width / 2,
      size.height, // bottom-aligned half arc
    );

    final radius = size.height - 20;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi,
      pi,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class TimerRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1732A4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14.08
      ..strokeCap = StrokeCap.butt;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - paint.strokeWidth / 2;

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
