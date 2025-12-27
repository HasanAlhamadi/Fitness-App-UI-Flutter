import 'package:flutter/material.dart';

class ExerciseItem extends StatelessWidget {
  final int index;
  final String title;
  final String imageAsset;
  final VoidCallback onTap; // 👈 NEW

  const ExerciseItem({
    super.key,
    required this.index,
    required this.title,
    required this.imageAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF1732A4),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          children: [
            // image
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Image.asset(imageAsset, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),

            // text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$index/6',
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // play
            const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(Icons.play_arrow, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
