import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimatedEducationIcons extends StatefulWidget {
  const AnimatedEducationIcons({super.key});

  @override
  State<AnimatedEducationIcons> createState() => _AnimatedEducationIconsState();
}

class _AnimatedEducationIconsState extends State<AnimatedEducationIcons>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<AnimationController> _iconControllers;
  late List<Animation<double>> _iconAnimations;

  final List<IconData> _educationIcons = [
    Icons.school,
    Icons.menu_book,
    Icons.lightbulb_outline,
    Icons.calculate,
    Icons.science,
    Icons.edit,
    Icons.library_books,
    Icons.quiz,
    Icons.assignment,
    Icons.create,
    Icons.bookmark,
    Icons.history_edu,
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _iconControllers = List.generate(
      _educationIcons.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 1000 + (index * 200)),
        vsync: this,
      ),
    );

    _iconAnimations = _iconControllers.map((controller) {
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: controller, curve: Curves.elasticOut),
      );
    }).toList();

    // Start animations with delays
    for (int i = 0; i < _iconControllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 300), () {
        if (mounted) {
          _iconControllers[i].forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    for (var controller in _iconControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 150,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: List.generate(_educationIcons.length, (index) {
              final angle = (_controller.value * 2 * math.pi) + (index * math.pi / 4);
              final radius = 80.0;
              final x = math.cos(angle) * radius;
              final y = math.sin(angle) * radius;

              return AnimatedBuilder(
                animation: _iconAnimations[index],
                builder: (context, child) {
                  return Positioned(
                    left: MediaQuery.of(context).size.width / 2 + x - 20,
                    top: 75 + y - 20,
                    child: Transform.scale(
                      scale: _iconAnimations[index].value,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.2),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          _educationIcons[index],
                          color: Colors.white.withOpacity(0.8),
                          size: 20,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          );
        },
      ),
    );
  }
}

class PulsingDot extends StatefulWidget {
  final Color color;
  final double size;
  final Duration duration;

  const PulsingDot({
    super.key,
    required this.color,
    this.size = 10,
    this.duration = const Duration(seconds: 2),
  });

  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.size * _animation.value,
          height: widget.size * _animation.value,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color.withOpacity(_animation.value * 0.7),
          ),
        );
      },
    );
  }
}