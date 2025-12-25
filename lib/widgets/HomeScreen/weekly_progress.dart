import 'package:flutter/material.dart';
import 'package:fitness_app_ui/widgets/HomeScreen/arrow_navigation.dart';

class WeeklyChallengeCard extends StatelessWidget {
  const WeeklyChallengeCard({super.key});

  @override
  Widget build(BuildContext context) {
    // Progress for each value (0.0 - 1.0)
    final progress1 = 0.48;
    final progress2 = 0.65;

    return Container(
      width: double.infinity,
      height: 255,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF1F9),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: _WeeklyHeaderText()),
              ArrowNavigation(),
            ],
          ),

          const SizedBox(height: 20),

          /// Values (above arrows)
          LayoutBuilder(
            builder: (context, constraints) {
              final barWidth = constraints.maxWidth;

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: _ValueBubble(
                      value: '134 cal',
                      arrowPosition: barWidth * progress1,
                    ),
                  ),
                  const SizedBox(width: 8), // optional spacing
                  Flexible(
                    child: _ValueBubble(
                      value: '200 cal',
                      arrowPosition: barWidth * progress2,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),

          /// Progress bar + arrows
          LayoutBuilder(
            builder: (context, constraints) {
              final barWidth = constraints.maxWidth;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  // Segmented progress bar
                  ProgressBar(
                    width: barWidth,
                    height: 20,
                    progressPercent: progress2,
                  ),

                  // Arrow 1
                  Positioned(
                    left: barWidth * progress1 - 4,
                    top: -40,
                    child: SizedBox(
                      width: 8,
                      height: 40,
                      child: CustomPaint(painter: _ArrowPainter()),
                    ),
                  ),

                  // Arrow 2
                  Positioned(
                    left: barWidth * progress2 - 4,
                    top: -40,
                    child: SizedBox(
                      width: 8,
                      height: 40,
                      child: CustomPaint(painter: _ArrowPainter()),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),

          /// Labels under progress bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Running',
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              Text(
                'Cycling',
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Value bubble above the arrow
class _ValueBubble extends StatelessWidget {
  final String value;
  final double arrowPosition;
  const _ValueBubble({required this.value, required this.arrowPosition});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      height: 24,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.9),
            Colors.white.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        value,
        style: const TextStyle(fontSize: 12, color: Colors.black, height: 1.33),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// Header
class _WeeklyHeaderText extends StatelessWidget {
  const _WeeklyHeaderText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Weekly Challenge',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 4),
        Text(
          'Run for 30 minutes, then do a leg workout',
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }
}

/// Progress Bar
class ProgressBar extends StatelessWidget {
  final double width;
  final double height;
  final double progressPercent;

  const ProgressBar({
    required this.width,
    required this.height,
    required this.progressPercent,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ProgressBarPainter(progressPercent),
      size: Size(width, height),
    );
  }
}

class _ProgressBarPainter extends CustomPainter {
  final double progress;

  _ProgressBarPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.height / 2;

    // Background
    final bgPaint = Paint()
      ..color = const Color(0xFFD9D9D9)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(radius),
      ),
      bgPaint,
    );

    // Left (cyan)
    final leftWidth = size.width * progress;
    final leftPaint = Paint()..color = const Color(0xFF24D8DA);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, leftWidth, size.height),
        Radius.circular(radius),
      ),
      leftPaint,
    );

    // Right (dark blue)
    final rightPaint = Paint()..color = const Color(0xFF1732A4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(leftWidth, 0, size.width - leftWidth, size.height),
        Radius.circular(radius),
      ),
      rightPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Arrow pointing down
class _ArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.black, Colors.black.withOpacity(0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.cubicTo(size.width, 0, size.width, 4, size.width / 2, 7);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(size.width / 2 - 0.95, 7);
    path.cubicTo(0, 4, 0, 0, size.width / 2, 0);
    path.close();

    canvas.drawPath(path, Paint()..shader = paint.shader);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
