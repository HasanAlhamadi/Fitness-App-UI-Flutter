import 'package:flutter/material.dart';

class NextExercisesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: const [
        Text(
          'Next Exercise',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16),
        _PreviewExercise(
          image: 'assets/hero-section.png',
          title: 'Build Your Strength',
          subtitle: 'New Biceps and Abs Training',
        ),
        SizedBox(height: 16),
        _PreviewExercise(
          image: 'assets/hero-section.png',
          title: 'Cardio Blast',
          subtitle: 'Fat Burn Session',
        ),
      ],
    );
  }
}

class _PreviewExercise extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const _PreviewExercise({
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              child: Image.asset(
                image,
                height: 238,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFEFF1F9),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(subtitle, style: const TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          right: 16,
          top: 210,
          child: CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white,
            child: const Icon(Icons.play_arrow),
          ),
        ),
      ],
    );
  }
}
