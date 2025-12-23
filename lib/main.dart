import 'package:fitness_app_ui/widgets/daily_challenge_card.dart';
import 'package:fitness_app_ui/widgets/floation_glass_menu.dart';
import 'package:fitness_app_ui/widgets/profile_header.dart';
import 'package:fitness_app_ui/widgets/daily_progress.dart';
import 'package:fitness_app_ui/widgets/weekly_progress.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fitness App',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ProfileHeader(),
                    SizedBox(height: 20),
                    WeeklyProgressWidget(),
                    SizedBox(height: 20),
                    DailyChallengeCard(),
                    SizedBox(height: 20),
                    WeeklyChallengeCard(),
                    SizedBox(height: 100), // Space for the floating menu
                    // 🔽 next sections of home page here
                  ],
                ),
              ),
            ),
          ),
          const FloatingGlassMenu(),
        ],
      ),
    );
  }
}
