import 'package:fitness_app_ui/controllers/workout_controller.dart';
import 'package:fitness_app_ui/widgets/WorkoutScreen/current_exercise.dart';
import 'package:fitness_app_ui/widgets/WorkoutScreen/next_exercises_list.dart';
import 'package:fitness_app_ui/widgets/WorkoutScreen/topbar.dart';
import 'package:fitness_app_ui/widgets/WorkoutScreen/workout_timer.dart';
import 'package:flutter/material.dart';
import '../models/models.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  final WorkoutController _controller = WorkoutController();

  @override
  void initState() {
    super.initState();
    _controller.loadWorkout(demoWorkout);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        if (_controller.status == WorkoutStatus.loading) {
          return const Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFF1732A4)),
                  SizedBox(height: 16),
                  Text(
                    'Loading workout...',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          );
        }

        if (_controller.status == WorkoutStatus.completed) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🎉', style: TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  const Text(
                    'Workout Completed!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Great job keeping up!',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1732A4),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Back to Home'),
                  ),
                ],
              ),
            ),
          );
        }

        final currentExercise = _controller.currentExercise;

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                TopBar(controller: _controller),

                /// Timer circle
                WorkoutTimer(controller: _controller),

                const SizedBox(height: 10),

                // Workout Title and Summary
                Text(
                  _controller.currentWorkout?.title ?? 'No Workout',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Round ${_controller.currentExerciseIndex + 1} of ${_controller.currentWorkout?.totalExercises ?? 0}',
                      style: const TextStyle(
                        color: Color(0xFF1732A4),
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Total: ${(_controller.currentWorkout?.totalDurationSeconds ?? 0) ~/ 60} min • ${_controller.currentWorkout?.totalExercises ?? 0} exercises',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                if (currentExercise != null)
                  CurrentExercise(exercise: currentExercise),

                const SizedBox(height: 24),

                Expanded(
                  child: NextExercisesList(
                    exercises: _controller.nextExercises,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
