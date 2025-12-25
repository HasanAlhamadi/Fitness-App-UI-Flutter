import 'package:flutter/material.dart';
import 'package:fitness_app_ui/widgets/DailyPlan/appbar.dart';
import 'package:fitness_app_ui/widgets/DailyPlan/exercise_card.dart';

class DailyPlanScreen extends StatelessWidget {
  const DailyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        body: Stack(
          children: [
            /// SCROLLABLE CONTENT (goes behind app bar)
            ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                16,
                DailyPlanAppBar.height + 12, // 👈 important
                16,
                16,
              ),
              itemCount: 10,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (_, index) => const ExerciseCard(),
            ),

            /// GLASS APP BAR
            const DailyPlanAppBar(),
          ],
        ),
      ),
    );
  }
}
