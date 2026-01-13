import 'package:fitness_app_ui/widgets/HomeScreen/arrow_navigation.dart';
import 'package:flutter/material.dart';

class WeeklyProgressWidget extends StatelessWidget {
  const WeeklyProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// DATE + NAVIGATION
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'April 2024',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w300,
                  letterSpacing: -0.05,
                  height: 56 / 40,
                  color: Colors.black,
                ),
              ),
              ArrowNavigation(
                onPrevious: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Previous week (static)')),
                  );
                },
                onNext: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Next week (static)')),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// WEEK DAYS
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                DayProgressItem(day: 'Sun', value: '7', progress: 0.7),
                SizedBox(width: 12),
                DayProgressItem(day: 'Mon', value: '8', progress: 0.8),
                SizedBox(width: 12),
                DayProgressItem(day: 'Tue', value: '6', progress: 0.6),
                SizedBox(width: 12),
                DayProgressItem(day: 'Wed', value: '9', progress: 0.9),
                SizedBox(width: 12),
                DayProgressItem(day: 'Thu', value: '5', progress: 0.5),
                SizedBox(width: 12),
                DayProgressItem(day: 'Fri', value: '8', progress: 0.8),
                SizedBox(width: 12),
                DayProgressItem(day: 'Sat', value: '10', progress: 1.0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DayProgressItem extends StatelessWidget {
  final String day;
  final String value;
  final double progress; // 0.0 → 1.0

  const DayProgressItem({
    super.key,
    required this.day,
    required this.value,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Day label
        Text(
          day,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            letterSpacing: -0.4,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 10),

        /// Progress circle
        SizedBox(
          width: 44,
          height: 44,
          child: Stack(
            alignment: Alignment.center,
            children: [
              /// Background circle
              CircularProgressIndicator(
                value: 1,
                strokeWidth: 4,
                valueColor: const AlwaysStoppedAnimation(Color(0xFFEEEEEE)),
              ),

              /// Progress
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 4,
                valueColor: const AlwaysStoppedAnimation(Color(0xFF1732A4)),
                backgroundColor: Colors.transparent,
              ),

              /// Value text
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
