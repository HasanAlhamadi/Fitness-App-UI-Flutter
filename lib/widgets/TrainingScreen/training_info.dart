import 'package:flutter/material.dart';

class TrainingInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Strength Training with Jen',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8),
        Text(
          'Moderate sessions of 6 exercises designed to build muscle and increase strength. '
          'Includes weightlifting, bodyweight exercises, and circuit training.',
          style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
        ),
      ],
    );
  }
}
