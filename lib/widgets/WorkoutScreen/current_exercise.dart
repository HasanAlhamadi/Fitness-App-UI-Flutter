import 'package:flutter/material.dart';

class CurrentExercise extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1732A4),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        children: [
          Image.asset('assets/burpees.png', width: 60),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Intensity: Moderate',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                Text(
                  'Dumbbell Squats',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(Icons.pause, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
