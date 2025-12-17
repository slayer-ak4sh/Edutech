import 'package:flutter/material.dart';
import 'dart:math' as math;

class BackgroundIcons extends StatefulWidget {
  const BackgroundIcons({super.key});

  @override
  State<BackgroundIcons> createState() => _BackgroundIconsState();
}

class _BackgroundIconsState extends State<BackgroundIcons>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: EducationIconsPainter(_controller.value),
          );
        },
      ),
    );
  }
}

class EducationIconsPainter extends CustomPainter {
  final double animationValue;
  
  EducationIconsPainter(this.animationValue);

  final List<IconData> _icons = [
    Icons.school,
    Icons.menu_book,
    Icons.lightbulb_outline,
    Icons.star,
    Icons.emoji_events,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < 15; i++) {
      final seed = i * 123;
      final random = math.Random(seed);
      
      final baseX = random.nextDouble() * size.width;
      final baseY = random.nextDouble() * size.height;
      final iconSize = 20.0 + (random.nextDouble() * 15.0);
      final speed = 0.3 + (random.nextDouble() * 0.4);
      
      final floatX = baseX + math.sin(animationValue * 2 * math.pi * speed + i) * 15;
      final floatY = baseY + math.cos(animationValue * 2 * math.pi * speed + i) * 10;
      
      final icon = _icons[i % _icons.length];
      
      Color iconColor;
      if (floatX < size.width / 3) {
        iconColor = Colors.yellow.withOpacity(0.08);
      } else if (floatX < size.width * 2 / 3) {
        iconColor = Colors.blue.withOpacity(0.08);
      } else {
        iconColor = Colors.green.withOpacity(0.08);
      }
      
      final textPainter = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(icon.codePoint),
          style: TextStyle(
            fontFamily: icon.fontFamily,
            fontSize: iconSize,
            color: iconColor,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      
      textPainter.layout();
      textPainter.paint(canvas, Offset(floatX, floatY));
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}