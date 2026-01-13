import 'package:flutter/material.dart';
import 'package:fitness_app_ui/app_page_route.dart';
import 'package:fitness_app_ui/pages/placeholder_screen.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// LEFT SIDE (Avatar + Text)
          Row(
            children: [
              /// Avatar
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/avatar.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              /// Name & Subtitle
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Good Morning 👋',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600, // ≈ 590
                      letterSpacing: -0.4,
                      height: 22 / 17,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Hasan Al-Hamadi',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.4,
                      height: 18 / 13,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),

          /// RIGHT SIDE (Circle Button)
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromRGBO(255, 255, 255, 0.9),
                  Color.fromRGBO(255, 255, 255, 0.8),
                ],
              ),
              border: Border.all(color: Colors.white.withOpacity(0.4)),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.notifications_none,
                size: 20,
                color: Colors.black,
              ),
              onPressed: () {
                Navigator.of(context).push(
                  AppPageRoute(
                    builder: (_) => const PlaceholderScreen(
                      title: 'Notifications',
                      icon: Icons.notifications_rounded,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
