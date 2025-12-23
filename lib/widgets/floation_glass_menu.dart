import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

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
    final double leftOffset = (screenWidth - glassSize) / 2;
    const double bottomOffset = 60;
    final Offset center = Offset(
      leftOffset + glassSize / 2,
      MediaQuery.of(context).size.height - bottomOffset - glassSize / 2,
    );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Glass circle background & Gesture Detector for spinning
        Positioned(
          bottom: bottomOffset,
          left: leftOffset,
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
                      _currentRotation += (currentAngle - _lastAngle);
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
                  borderRadius: BorderRadius.circular(120),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: glassSize,
                      height: glassSize,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(120),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // Animated Icons (Rotary Dial)
        if (_isOpen)
          ...List.generate(_menuIcons.length, (index) {
            double baseAngle = (index * 2 * pi / _menuIcons.length) - (pi / 2);
            double currentAngle = baseAngle + _currentRotation;
            double radius = 85.0;

            double x = leftOffset + glassSize / 2 + radius * cos(currentAngle);
            double y =
                MediaQuery.of(context).size.height -
                bottomOffset -
                glassSize / 2 +
                radius * sin(currentAngle);

            bool isActive = _activeIconIndex == index;

            return Positioned(
              left: x - (isActive ? 30 : 22),
              top: y - (isActive ? 30 : 22),
              child: IgnorePointer(
                child: _buildRotaryTab(
                  icon: _menuIcons[index],
                  isActive: isActive,
                ),
              ),
            );
          }),

        // Power Button (Center) - Only handles Tap
        Positioned(
          bottom: bottomOffset + (glassSize - 60) / 2,
          left: leftOffset + (glassSize - 60) / 2,
          child: GestureDetector(
            onTap: _toggleMenu,
            child: Container(
              width: 60,
              height: 60,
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

  Widget _buildRotaryTab({required IconData icon, required bool isActive}) {
    double size = isActive ? 60 : 44;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.white.withOpacity(0.6),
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
        color: isActive ? Colors.black : Colors.black.withOpacity(0.6),
      ),
    );
  }
}
