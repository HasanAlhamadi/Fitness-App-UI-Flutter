import 'package:fitness_app_ui/pages/daily_plan_screen.dart';
import 'package:fitness_app_ui/app_page_route.dart';
import 'package:fitness_app_ui/widgets/HomeScreen/arrow_navigation.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class DailyChallengeCard extends StatelessWidget {
  const DailyChallengeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).push(AppPageRoute(builder: (_) => const DailyPlanScreen()));
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFEFF1F9),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const _HeaderText(),
                ArrowNavigation(onPrevious: () {}, onNext: () {}),
              ],
            ),

            const SizedBox(height: 20),

            /// CONTENT
            LayoutBuilder(
              builder: (context, constraints) {
                const leftStatsWidth = 120.0;

                final maxRingWidth = constraints.maxWidth - leftStatsWidth;
                final ringWidth = max(1.0, min(200.0, maxRingWidth));

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// LEFT STATS
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StatItem(title: 'Move', value: '24/300 CAL'),
                        SizedBox(height: 16),
                        StatItem(title: 'Steps', value: '991'),
                        SizedBox(height: 16),
                        StatItem(title: 'Distance', value: '0.69 KM'),
                      ],
                    ),

                    const Spacer(),

                    /// RING CHART
                    SizedBox(
                      width: ringWidth,
                      child: const RingChart(
                        progress: 0.25, // 25%
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Daily Walking',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Calories consumption in a day',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: -0.4,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}

class StatItem extends StatelessWidget {
  final String title;
  final String value;

  const StatItem({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class RingChart extends StatelessWidget {
  final double progress; // 0 → 1

  const RingChart({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(painter: RingChartPainter(progress)),
    );
  }
}

class RingChartPainter extends CustomPainter {
  final double progress;

  RingChartPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final strokeWidth = radius * 0.28;

    /// Background Ring (Blue)
    final bgPaint = Paint()
      ..color = const Color(0xFF1F3BB2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius - strokeWidth / 2, bgPaint);

    /// Progress Arc (Cyan)
    final progressPaint = Paint()
      ..color = const Color(0xFF24D8DA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final startAngle = -pi / 2; // Top
    final sweepAngle = 2 * pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
