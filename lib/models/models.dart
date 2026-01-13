enum WorkoutStatus { initial, loading, active, paused, completed }

class Exercise {
  final String title;
  final String imageAsset;
  final int durationSeconds;
  final bool isRest;

  Exercise({
    required this.title,
    required this.imageAsset,
    required this.durationSeconds,
    this.isRest = false,
  });
}

class Workout {
  final String title;
  final List<Exercise> exercises;

  Workout({required this.title, required this.exercises});

  int get totalExercises => exercises.length;
  int get totalDurationSeconds =>
      exercises.fold(0, (sum, e) => sum + e.durationSeconds);
}
