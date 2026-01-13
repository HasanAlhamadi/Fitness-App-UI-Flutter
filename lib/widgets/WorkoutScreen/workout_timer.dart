import 'dart:math';
import 'package:flutter/material.dart';
import '../../controllers/workout_controller.dart';

class WorkoutTimer extends StatelessWidget {
  final WorkoutController controller;

  const WorkoutTimer({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final minutes = controller.remainingSeconds ~/ 60;
    final seconds = controller.remainingSeconds % 60;
    final progress = controller.progress;

    // Color logic: blue -> orange -> red for last 10 seconds
    Color arcColor = const Color(0xFF1732A4);
    if (controller.remainingSeconds <= 10 && controller.remainingSeconds > 5) {
      arcColor = Colors.orange;
    } else if (controller.remainingSeconds <= 5) {
      arcColor = Colors.red;
    }

    return SizedBox(
      height: 160,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          /// Background Arc (Grey)
          CustomPaint(
            painter: TimerHalfArcPainter(
              progress: 1.0,
              color: Colors.grey.withOpacity(0.2),
            ),
            size: Size.infinite,
          ),

          /// Progress Arc (Dynamic)
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress),
            duration: const Duration(milliseconds: 500),
            builder: (context, value, child) {
              return CustomPaint(
                painter: TimerHalfArcPainter(progress: value, color: arcColor),
                size: Size.infinite,
              );
            },
          ),

          /// Time
          Positioned(
            bottom: 1,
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
  final double progress;
  final Color color;

  TimerHalfArcPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height);

    final radius = size.height - 20;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi,
      pi * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(TimerHalfArcPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
