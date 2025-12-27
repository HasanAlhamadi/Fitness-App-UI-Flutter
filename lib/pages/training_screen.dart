import 'package:fitness_app_ui/pages/workout_screen.dart';
import 'package:fitness_app_ui/widgets/TrainingScreen/exercise_item.dart';
import 'package:fitness_app_ui/widgets/TrainingScreen/hero_section.dart';
import 'package:fitness_app_ui/widgets/TrainingScreen/training_info.dart';
import 'package:flutter/material.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            /// HERO IMAGE
            SliverToBoxAdapter(child: HeroSection()),

            /// CONTENT
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  TrainingInfo(),
                  const SizedBox(height: 20),
                  const Text(
                    'Exercises',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),

                  ExerciseItem(
                    index: 1,
                    title: 'Dumbbell Squats',
                    imageAsset: 'assets/dumbbell.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WorkoutScreen(),
                        ),
                      );
                    },
                  ),
                  ExerciseItem(
                    index: 2,
                    title: 'Side Plank',
                    imageAsset: 'assets/side-plank.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WorkoutScreen(),
                        ),
                      );
                    },
                  ),
                  ExerciseItem(
                    index: 3,
                    title: 'Burpees',
                    imageAsset: 'assets/burpees.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WorkoutScreen(),
                        ),
                      );
                    },
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
