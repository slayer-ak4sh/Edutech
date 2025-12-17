import 'package:flutter/material.dart';
import 'dart:math' as math;

class EducationLoadingAnimation extends StatefulWidget {
  final double size;
  final Color color;

  const EducationLoadingAnimation({
    super.key,
    this.size = 24,
    this.color = Colors.white,
  });

  @override
  State<EducationLoadingAnimation> createState() => _EducationLoadingAnimationState();
}

class _EducationLoadingAnimationState extends State<EducationLoadingAnimation>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  final List<IconData> _educationIcons = [
    Icons.school,
    Icons.menu_book,
    Icons.edit,
    Icons.quiz,
    Icons.assignment,
    Icons.library_books,
  ];

  int _currentIconIndex = 0;

  @override
  void initState() {
    super.initState();
    _initAnimations();
  }

  void _initAnimations() {
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );

    _scaleController.repeat(reverse: true);

    // Change icon every 500ms
    _rotationController.addListener(() {
      if (_rotationController.value == 0) {
        setState(() {
          _currentIconIndex = (_currentIconIndex + 1) % _educationIcons.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: Listenable.merge([_rotationController, _scaleAnimation]),
        builder: (context, child) {
          return Transform.rotate(
            angle: _rotationController.value * 2 * math.pi,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: Icon(
                _educationIcons[_currentIconIndex],
                size: widget.size,
                color: widget.color,
              ),
            ),
          );
        },
      ),
    );
  }
}

class EducationProgressIndicator extends StatefulWidget {
  final double progress;
  final String message;

  const EducationProgressIndicator({
    super.key,
    required this.progress,
    this.message = 'Loading...',
  });

  @override
  State<EducationProgressIndicator> createState() => _EducationProgressIndicatorState();
}

class _EducationProgressIndicatorState extends State<EducationProgressIndicator>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _pulseAnimation.value,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFE66D), Color(0xFFFF6B6B)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.school,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        Container(
          width: 200,
          height: 6,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(3),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: widget.progress,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFE66D), Color(0xFFFF6B6B)],
                ),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          widget.message,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class FloatingEducationIcons extends StatefulWidget {
  const FloatingEducationIcons({super.key});

  @override
  State<FloatingEducationIcons> createState() => _FloatingEducationIconsState();
}

class _FloatingEducationIconsState extends State<FloatingEducationIcons>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<Offset>> _animations;

  final List<IconData> _icons = [
    Icons.school,
    Icons.menu_book,
    Icons.edit,
    Icons.quiz,
    Icons.assignment,
    Icons.library_books,
    Icons.bookmark,
    Icons.create,
  ];

  @override
  void initState() {
    super.initState();
    _initAnimations();
  }

  void _initAnimations() {
    _controllers = List.generate(
      _icons.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 2000 + (index * 200)),
        vsync: this,
      )..repeat(reverse: true),
    );

    _animations = _controllers.map((controller) {
      return Tween<Offset>(
        begin: const Offset(0, -10),
        end: const Offset(0, 10),
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ));
    }).toList();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 100,
      child: Stack(
        children: List.generate(_icons.length, (index) {
          return Positioned(
            left: (index * 60.0) + 20,
            top: 20,
            child: AnimatedBuilder(
              animation: _animations[index],
              builder: (context, child) {
                return Transform.translate(
                  offset: _animations[index].value,
                  child: Icon(
                    _icons[index],
                    size: 30,
                    color: Colors.white.withOpacity(0.6),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}