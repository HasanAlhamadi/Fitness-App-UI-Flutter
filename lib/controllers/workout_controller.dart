import 'dart:async';
import 'package:flutter/material.dart';
import '../models/models.dart';

class WorkoutController extends ChangeNotifier {
  Workout? _currentWorkout;
  int _currentExerciseIndex = 0;
  int _remainingSeconds = 0;
  Timer? _timer;
  WorkoutStatus _status = WorkoutStatus.initial;

  Workout? get currentWorkout => _currentWorkout;
  int get currentExerciseIndex => _currentExerciseIndex;
  int get remainingSeconds => _remainingSeconds;
  WorkoutStatus get status => _status;

  Exercise? get currentExercise {
    if (_currentWorkout == null ||
        _currentExerciseIndex >= _currentWorkout!.exercises.length) {
      return null;
    }
    return _currentWorkout!.exercises[_currentExerciseIndex];
  }

  List<Exercise> get nextExercises {
    if (_currentWorkout == null) return [];
    return _currentWorkout!.exercises.skip(_currentExerciseIndex + 1).toList();
  }

  void loadWorkout(Workout workout) {
    _status = WorkoutStatus.loading;
    notifyListeners();

    // Simulate loading for showcase
    Future.delayed(const Duration(seconds: 1), () {
      _currentWorkout = workout;
      _currentExerciseIndex = 0;
      if (workout.exercises.isNotEmpty) {
        _remainingSeconds = workout.exercises[0].durationSeconds;
      }
      _status = WorkoutStatus.active;
      _startTimer();
      notifyListeners();
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_status == WorkoutStatus.active) {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
          notifyListeners();
        } else {
          _nextExercise();
        }
      }
    });
  }

  void _nextExercise() {
    if (_currentWorkout == null) return;

    if (_currentExerciseIndex < _currentWorkout!.exercises.length - 1) {
      _currentExerciseIndex++;
      _remainingSeconds = currentExercise!.durationSeconds;
      notifyListeners();
    } else {
      _status = WorkoutStatus.completed;
      _timer?.cancel();
      notifyListeners();
    }
  }

  void pauseResume() {
    if (_status == WorkoutStatus.active) {
      _status = WorkoutStatus.paused;
    } else if (_status == WorkoutStatus.paused) {
      _status = WorkoutStatus.active;
    }
    notifyListeners();
  }

  void skipForward() {
    _nextExercise();
  }

  void skipBackward() {
    if (_currentExerciseIndex > 0) {
      _currentExerciseIndex--;
      _remainingSeconds = currentExercise!.durationSeconds;
      notifyListeners();
    }
  }

  double get progress {
    if (currentExercise == null || currentExercise!.durationSeconds == 0) {
      return 0.0;
    }
    return 1.0 - (_remainingSeconds / currentExercise!.durationSeconds);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final demoWorkout = Workout(
  title: 'Morning Flow',
  exercises: [
    Exercise(
      title: 'Dumbbell Squats',
      imageAsset: 'assets/hero-section.png',
      durationSeconds: 30,
    ),
    Exercise(
      title: 'Rest',
      imageAsset: 'assets/rest.png',
      durationSeconds: 15,
      isRest: true,
    ),
    Exercise(
      title: 'Side Plank',
      imageAsset: 'assets/hero-section.png',
      durationSeconds: 45,
    ),
    Exercise(
      title: 'Rest',
      imageAsset: 'assets/rest.png',
      durationSeconds: 15,
      isRest: true,
    ),
    Exercise(
      title: 'Burpees',
      imageAsset: 'assets/hero-section.png',
      durationSeconds: 30,
    ),
  ],
);
