import 'package:fitness_app_ui/widgets/HomeScreen/daily_challenge_card.dart';
import 'package:fitness_app_ui/widgets/HomeScreen/floation_glass_menu.dart';
import 'package:fitness_app_ui/widgets/HomeScreen/profile_header.dart';
import 'package:fitness_app_ui/widgets/HomeScreen/daily_progress.dart';
import 'package:fitness_app_ui/widgets/HomeScreen/weekly_progress.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      children: const [
                        ProfileHeader(),
                        SizedBox(height: 20),
                        WeeklyProgressWidget(),
                        SizedBox(height: 20),
                        DailyChallengeCard(),
                        SizedBox(height: 20),
                        WeeklyChallengeCard(),
                        SizedBox(height: 100), // Space for the floating menu
                        // next sections of home page here
                      ],
                    ),
                  ),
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
