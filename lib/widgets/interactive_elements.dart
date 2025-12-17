import 'package:flutter/material.dart';
import 'dart:math' as math;

class InteractiveElements extends StatefulWidget {
  const InteractiveElements({super.key});

  @override
  State<InteractiveElements> createState() => _InteractiveElementsState();
}

class _InteractiveElementsState extends State<InteractiveElements>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<FloatingElement> _elements;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();

    _elements = [
      FloatingElement(Icons.rocket_launch, const Color(0xFFFF6B35), 0.0),
      FloatingElement(Icons.psychology, const Color(0xFF7B68EE), 0.2),
      FloatingElement(Icons.auto_stories, const Color(0xFF4ECDC4), 0.4),
      FloatingElement(Icons.emoji_objects, const Color(0xFFFFD700), 0.6),
      FloatingElement(Icons.code, const Color(0xFFE91E63), 0.8),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          children: _elements.map((element) {
            final progress = (_controller.value + element.offset) % 1.0;
            final angle = progress * 2 * math.pi;
            final radius = 120.0;
            final x = MediaQuery.of(context).size.width / 2 + 
                     math.cos(angle) * radius - 25;
            final y = 200 + math.sin(angle) * 60;

            return Positioned(
              left: x,
              top: y,
              child: GestureDetector(
                onTap: () {
                  _showElementInfo(element.icon);
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        element.color,
                        element.color.withOpacity(0.6),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: element.color.withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: Icon(
                    element.icon,
                    color: Colors.white,
                    size: 25,
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  void _showElementInfo(IconData icon) {
    String message = '';
    switch (icon) {
      case Icons.rocket_launch:
        message = 'Launch your career! 🚀';
        break;
      case Icons.psychology:
        message = 'Think smart! 🧠';
        break;
      case Icons.auto_stories:
        message = 'Read & Learn! 📚';
        break;
      case Icons.emoji_objects:
        message = 'Get ideas! 💡';
        break;
      case Icons.code:
        message = 'Code the future! 💻';
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF533483),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class FloatingElement {
  final IconData icon;
  final Color color;
  final double offset;

  FloatingElement(this.icon, this.color, this.offset);
}