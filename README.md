# Fitness App (Flutter)

A Flutter fitness app based on a Figma design, focusing on clean UI and reusable widgets.

---

## Figma Design

Fitness app design:
https://www.figma.com/design/XwmtChQtOUxnVQwSZacETs/Flat-UI?node-id=1-3&t=DAePFgzagOZLt07Z-1

---

## Preview

<p align="center">
  <img src="screenshots/home.png" width="300" />
  <img src="screenshots/plan.png" width="300" />
</p>

<p align="center">
  <img src="screenshots/training.png" width="300" />
  <img src="screenshots/workout.png" width="300" />
</p>


---

## Features

- Home screen
- Daily plan screen
- Training screen with hero section
- Workout screen with timer flow (exercise progression)
- Custom page transition
- App icon generated via `flutter_launcher_icons`

---

## Tech Stack

- **Flutter** (Material 3)
- **Navigation:** Navigator 1.0 (`Navigator.push` / `Navigator.pop`)
- **State management:** lightweight controller using `ChangeNotifier` + `ListenableBuilder`
- **Assets:** local images from `/assets`

---

## Project Structure

```text
lib/
  main.dart
  app_page_route.dart

  pages/
    home_screen.dart
    daily_plan_screen.dart
    training_screen.dart
    workout_screen.dart
    placeholder_screen.dart

  widgets/
    HomeScreen/
    DailyPlan/
    TrainingScreen/
    WorkoutScreen/

  controllers/
    workout_controller.dart

  models/
    models.dart

assets/
  ...