import 'package:fitness_app_ui/pages/training_screen.dart';
import 'package:flutter/material.dart';

class ExerciseCard extends StatelessWidget {
  const ExerciseCard({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Max card width (tablet friendly)
        final maxWidth = constraints.maxWidth.clamp(320.0, 420.0);

        // Original design ratio
        final cardHeight = maxWidth * (236 / 353);

        return Center(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TrainingScreen()),
              );
            },
            child: SizedBox(
              width: maxWidth,
              height: cardHeight,
              child: _ExerciseCardBody(height: cardHeight),
            ),
          ),
        );
      },
    );
  }
}

class _ExerciseCardBody extends StatelessWidget {
  final double height;

  const _ExerciseCardBody({required this.height});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        /// CARD SHAPE
        ClipPath(
          clipper: ExerciseCardClipper(),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF1F9),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(top: 10, left: 10, child: _DifficultyChip()),

                Positioned(
                  top: height * 0.27, // responsive vertical spacing
                  left: 16,
                  right: 16,
                  child: const _TextContent(),
                ),

                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: _BottomStatsRow(),
                ),
              ],
            ),
          ),
        ),

        /// FLOATING ACTION BUTTON
        Positioned(top: 5, right: 16, child: _ActionButton()),
      ],
    );
  }
}

class _TextContent extends StatelessWidget {
  const _TextContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Strength Training',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8),
        Text(
          'Moderate sessions designed to build muscle and increase strength. '
          'Includes weightlifting, bodyweight exercises, and circuit training.',
          style: TextStyle(fontSize: 15, height: 1.5),
        ),
      ],
    );
  }
}

class ExerciseCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    return Path()
      // Start
      ..moveTo(0, h * 0.127)
      // Top-left rounded corner
      ..cubicTo(0, h * 0.057, w * 0.038, 0, w * 0.085, 0)
      // Top flat until notch
      ..lineTo(w * 0.424, 0)
      // Rounded top middle
      ..cubicTo(w * 0.47, 0, w * 0.508, h * 0.057, w * 0.508, h * 0.127)
      // Drop down (step)
      ..lineTo(w * 0.508, h * 0.144)
      // Notch curve
      ..cubicTo(
        w * 0.508,
        h * 0.214,
        w * 0.547,
        h * 0.271,
        w * 0.594,
        h * 0.271,
      )
      // Continue top-right
      ..lineTo(w * 0.915, h * 0.271)
      // Top-right rounded
      ..cubicTo(w * 0.962, h * 0.271, w, h * 0.328, w, h * 0.398)
      // Right side down
      ..lineTo(w, h * 0.873)
      // Bottom-right rounded
      ..cubicTo(w, h * 0.943, w * 0.962, h, w * 0.915, h)
      // Bottom line
      ..lineTo(w * 0.085, h)
      // Bottom-left rounded
      ..cubicTo(w * 0.038, h, 0, h * 0.943, 0, h * 0.873)
      // Close
      ..lineTo(0, h * 0.127)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _DifficultyChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      child: const Text('Moderate', style: TextStyle(fontSize: 17)),
    );
  }
}

class _BottomStatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _IconText(icon: Icons.star, text: '4.9'),
          _Divider(),
          const Text(
            '1,648 reviews',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          _Divider(),
          _IconText(icon: Icons.local_fire_department, text: '500 kcal'),
        ],
      ),
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;

  const _IconText({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: 1,
      color: Colors.black.withOpacity(0.1),
    );
  }
}

class _ActionButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 153,
      height: 44,
      child: Stack(
        children: [
          /// Left circle (Share)
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0xFF21D3D5),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.share, size: 18, color: Colors.black),
            ),
          ),

          /// Connector (small liquid bridge)
          Positioned(
            left: 39,
            top: 19,
            child: Container(
              width: 20,
              height: 10,
              decoration: BoxDecoration(
                color: const Color(0xFF21D3D5),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          /// Right pill (More)
          Positioned(
            left: 52,
            top: 0,
            child: Container(
              width: 100,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF21D3D5),
                borderRadius: BorderRadius.circular(50),
              ),
              alignment: Alignment.center,
              child: const Text(
                'More',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
