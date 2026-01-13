import 'package:flutter/material.dart';
import '../../controllers/workout_controller.dart';
import '../../models/models.dart';

class TopBar extends StatelessWidget {
  final WorkoutController controller;

  const TopBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Back Button
          _AnimatedSquareButton(
            icon: Icons.arrow_back_ios_new,
            onTap: () => Navigator.pop(context),
          ),

          /// Title
          const Text(
            'Active Workout',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),

          /// Right Action (pause / resume)
          _AnimatedSquareButton(
            icon: controller.status == WorkoutStatus.paused
                ? Icons.play_arrow
                : Icons.pause,
            onTap: () => controller.pauseResume(),
          ),
        ],
      ),
    );
  }
}

class _AnimatedSquareButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _AnimatedSquareButton({required this.icon, required this.onTap});

  @override
  State<_AnimatedSquareButton> createState() => _AnimatedSquareButtonState();
}

class _AnimatedSquareButtonState extends State<_AnimatedSquareButton> {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() => _scale = 0.9);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _scale = 1.0);
    widget.onTap();
  }

  void _onTapCancel() {
    setState(() => _scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.grey.shade100,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(widget.icon, size: 18, color: Colors.black),
        ),
      ),
    );
  }
}
