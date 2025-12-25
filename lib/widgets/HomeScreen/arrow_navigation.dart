import 'package:flutter/material.dart';

class ArrowNavigation extends StatelessWidget {
  const ArrowNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      height: 44,
      child: Stack(
        children: [
          /// LEFT CIRCLE
          Positioned(
            left: 0,
            top: 0,
            child: _NavCircle(icon: Icons.chevron_left, onTap: () {}),
          ),

          /// RIGHT CIRCLE
          Positioned(
            right: 0,
            top: 0,
            child: _NavCircle(icon: Icons.chevron_right, onTap: () {}),
          ),

          /// CENTER RECTANGLE (Connector)
          Positioned(
            left: 39,
            top: 19,
            child: Container(
              width: 20,
              height: 10,
              decoration: BoxDecoration(
                color: const Color.fromRGBO(36, 216, 218, 1),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _NavCircle({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Color.fromRGBO(36, 216, 218, 1),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 20, color: Colors.black),
      ),
    );
  }
}
