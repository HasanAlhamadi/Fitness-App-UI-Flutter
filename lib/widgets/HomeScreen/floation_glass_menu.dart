import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fitness_app_ui/app_page_route.dart';
import 'package:fitness_app_ui/pages/placeholder_screen.dart';

class FloatingGlassMenu extends StatefulWidget {
  const FloatingGlassMenu({super.key});

  @override
  State<FloatingGlassMenu> createState() => _FloatingGlassMenuState();
}

class _FloatingGlassMenuState extends State<FloatingGlassMenu>
    with SingleTickerProviderStateMixin {
  bool _isOpen = false;
  late AnimationController _controller;

  double _currentRotation = 0.0;
  double _lastAngle = 0.0;
  int _activeIconIndex = 0;

  final List<IconData> _menuIcons = [
    Icons.home_rounded,
    Icons.message_rounded,
    Icons.search_rounded,
    Icons.favorite_rounded,
    Icons.settings_rounded,
    Icons.camera_alt_rounded,
    Icons.person_rounded,
    Icons.notifications_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  void _onMenuTap(int index) {
    if (index == 0) {
      _toggleMenu();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Home')));
      return;
    }

    final icon = _menuIcons[index];
    final title = switch (icon) {
      Icons.message_rounded => 'Messages',
      Icons.search_rounded => 'Search',
      Icons.favorite_rounded => 'Favorites',
      Icons.settings_rounded => 'Settings',
      Icons.camera_alt_rounded => 'Camera',
      Icons.person_rounded => 'Profile',
      Icons.notifications_rounded => 'Notifications',
      _ => 'Menu',
    };

    _toggleMenu();
    Navigator.of(context).push(
      AppPageRoute(
        builder: (_) => PlaceholderScreen(title: title, icon: icon),
      ),
    );
  }

  void _toggleMenu() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
        _currentRotation = 0.0;
        _activeIconIndex = 0;
      }
    });
  }

  double _getAngle(Offset position, Offset center) {
    return atan2(position.dy - center.dy, position.dx - center.dx);
  }

  void _updateActiveIndex() {
    double sectionAngle = 2 * pi / _menuIcons.length;
    double normalizedRotation = _currentRotation % (2 * pi);
    if (normalizedRotation < 0) normalizedRotation += 2 * pi;

    _activeIconIndex =
        ((normalizedRotation / sectionAngle).round() * -1) % _menuIcons.length;
    if (_activeIconIndex < 0) _activeIconIndex += _menuIcons.length;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double glassSize = 230;
    final double screenWidth = MediaQuery.of(context).size.width;
    const double buttonBottom = 14;
    const double buttonSize = 60;

    // Center is aligned with the toggle button
    final Offset center = Offset(
      screenWidth / 2,
      MediaQuery.of(context).size.height - buttonBottom - buttonSize / 2,
    );

    // Visibility logic: Find top 5 icons relative to the -pi/2 position
    List<int> sortedIndices = List.generate(_menuIcons.length, (i) => i);
    sortedIndices.sort((a, b) {
      double angleA =
          (a * 2 * pi / _menuIcons.length) - (pi / 2) + _currentRotation;
      double angleB =
          (b * 2 * pi / _menuIcons.length) - (pi / 2) + _currentRotation;

      double normA = atan2(sin(angleA), cos(angleA));
      double normB = atan2(sin(angleB), cos(angleB));

      double distA = (normA - (-pi / 2)).abs();
      if (distA > pi) distA = (2 * pi - distA).abs();

      double distB = (normB - (-pi / 2)).abs();
      if (distB > pi) distB = (2 * pi - distB).abs();

      return distA.compareTo(distB);
    });
    Set<int> topFive = sortedIndices.take(5).toSet();

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Glass Backdrop (Submerged)
        Positioned(
          bottom: buttonBottom + buttonSize / 2 - glassSize / 2,
          left: screenWidth / 2 - glassSize / 2,
          child: GestureDetector(
            onPanStart: _isOpen
                ? (details) {
                    _lastAngle = _getAngle(details.globalPosition, center);
                  }
                : null,
            onPanUpdate: _isOpen
                ? (details) {
                    double currentAngle = _getAngle(
                      details.globalPosition,
                      center,
                    );
                    setState(() {
                      double delta = currentAngle - _lastAngle;
                      if (delta > pi) delta -= 2 * pi;
                      if (delta < -pi) delta += 2 * pi;

                      _currentRotation += delta;
                      _lastAngle = currentAngle;
                      _updateActiveIndex();
                    });
                  }
                : null,
            onPanEnd: _isOpen
                ? (details) {
                    double sectionAngle = 2 * pi / _menuIcons.length;
                    setState(() {
                      _currentRotation =
                          (_currentRotation / sectionAngle).round() *
                          sectionAngle;
                      _updateActiveIndex();
                    });
                  }
                : null,
            child: AnimatedScale(
              duration: const Duration(milliseconds: 400),
              scale: _isOpen ? 1.0 : 0.0,
              curve: Curves.easeOutBack,
              child: Opacity(
                opacity: _isOpen ? 1.0 : 0.0,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(115),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: glassSize,
                      height: glassSize,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(115),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // Animated Icons (Rotary Arc)
        if (_isOpen)
          ...List.generate(_menuIcons.length, (index) {
            double baseAngle = (index * 2 * pi / _menuIcons.length) - (pi / 2);
            double currentAngle = baseAngle + _currentRotation;
            double radius = 85.0;

            bool isVisible = topFive.contains(index);

            // Submerged check: only show if above the bottom edge of the device
            // and within the top 5 set for cleanliness.
            double x = center.dx + radius * cos(currentAngle);
            double y = center.dy + radius * sin(currentAngle);

            // Normalize angle for smooth opacity falloff
            double norm = atan2(sin(currentAngle), cos(currentAngle));
            double distFromTop = (norm - (-pi / 2)).abs();
            if (distFromTop > pi) distFromTop = (2 * pi - distFromTop).abs();

            // Sharp visibility for top icons
            double opacity = isVisible ? 1.0 : 0.0;

            bool isActive = _activeIconIndex == index && isVisible;

            return Positioned(
              left: x - (isActive ? 30 : 22),
              top: y - (isActive ? 30 : 22),
              child: Opacity(
                opacity: _isOpen ? opacity : 0.0,
                child: IgnorePointer(
                  ignoring: !isVisible,
                  child: _buildRotaryTab(
                    icon: _menuIcons[index],
                    isActive: isActive,
                    onTap: () => _onMenuTap(index),
                  ),
                ),
              ),
            );
          }),

        // Main Button Area (Bottom Center) - Stays stationary
        Positioned(
          bottom: buttonBottom,
          left: screenWidth / 2 - buttonSize / 2,
          child: GestureDetector(
            onTap: _toggleMenu,
            child: Container(
              width: buttonSize,
              height: buttonSize,
              decoration: BoxDecoration(
                color: const Color(0xFF21D3D5),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.power_settings_new_rounded,
                size: 29,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRotaryTab({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    double size = isActive ? 60 : 44;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: isActive
                  ? Colors.cyan.withOpacity(0.3)
                  : Colors.black.withOpacity(0.1),
              blurRadius: isActive ? 15 : 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          size: size * 0.5,
          color: isActive ? Colors.black : Colors.black.withOpacity(0.7),
        ),
      ),
    );
  }
}
