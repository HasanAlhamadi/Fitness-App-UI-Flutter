import 'package:fitness_app_ui/widgets/WorkoutScreen/current_exercise.dart';
import 'package:fitness_app_ui/widgets/WorkoutScreen/next_exercises_list.dart';
import 'package:fitness_app_ui/widgets/WorkoutScreen/topbar.dart';
import 'package:fitness_app_ui/widgets/WorkoutScreen/workout_timer.dart';
import 'package:flutter/material.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            TopBar(),

            /// Timer circle
            WorkoutTimer(minutes: 9, seconds: 59),

            SizedBox(height: 30),

            CurrentExercise(),

            const SizedBox(height: 24),

            Expanded(child: NextExercisesList()),
          ],
        ),
      ),
    );
  }
}
