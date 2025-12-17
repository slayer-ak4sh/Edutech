import 'package:flutter/material.dart';
import 'dart:math' as math;

class EducationParticles extends StatefulWidget {
  const EducationParticles({super.key});

  @override
  State<EducationParticles> createState() => _EducationParticlesState();
}

class _EducationParticlesState extends State<EducationParticles>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<Particle> _particles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    _particles = List.generate(15, (index) => Particle());
    _controller.addListener(() {
      setState(() {
        for (var particle in _particles) {
          particle.update();
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: ParticlePainter(_particles),
      size: Size.infinite,
    );
  }
}

class Particle {
  late double x;
  late double y;
  late double vx;
  late double vy;
  late double size;
  late Color color;
  late IconData icon;
  late double rotation;
  late double rotationSpeed;

  static final List<IconData> _educationIcons = [
    Icons.school,
    Icons.menu_book,
    Icons.lightbulb_outline,
    Icons.calculate,
    Icons.science,
    Icons.palette,
    Icons.edit,
    Icons.library_books,
    Icons.quiz,
    Icons.assignment,
    Icons.create,
    Icons.bookmark,
  ];

  static final List<Color> _colors = [
    Colors.white.withOpacity(0.1),
    Colors.white.withOpacity(0.15),
    Colors.white.withOpacity(0.08),
    Colors.white.withOpacity(0.12),
  ];

  Particle() {
    reset();
  }

  void reset() {
    x = math.Random().nextDouble() * 400;
    y = math.Random().nextDouble() * 800;
    vx = (math.Random().nextDouble() - 0.5) * 0.5;
    vy = (math.Random().nextDouble() - 0.5) * 0.5;
    size = 15 + math.Random().nextDouble() * 25;
    color = _colors[math.Random().nextInt(_colors.length)];
    icon = _educationIcons[math.Random().nextInt(_educationIcons.length)];
    rotation = math.Random().nextDouble() * 2 * math.pi;
    rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.02;
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;

    // Wrap around screen
    if (x < -50) x = 450;
    if (x > 450) x = -50;
    if (y < -50) y = 850;
    if (y > 850) y = -50;
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;

  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      canvas.save();
      canvas.translate(particle.x, particle.y);
      canvas.rotate(particle.rotation);

      final paint = Paint()
        ..color = particle.color
        ..style = PaintingStyle.fill;

      // Draw a simple circle as background
      canvas.drawCircle(
        Offset.zero,
        particle.size / 2,
        paint,
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class FloatingEducationElement extends StatefulWidget {
  final IconData icon;
  final double size;
  final Color color;
  final Duration duration;

  const FloatingEducationElement({
    super.key,
    required this.icon,
    this.size = 30,
    this.color = Colors.white24,
    this.duration = const Duration(seconds: 4),
  });

  @override
  State<FloatingEducationElement> createState() =>
      _FloatingEducationElementState();
}

class _FloatingEducationElementState extends State<FloatingEducationElement>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _floatAnimation;
  late Animation<double> _rotateAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(
      begin: -20,
      end: 20,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _rotateAnimation = Tween<double>(
      begin: -0.1,
      end: 0.1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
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
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Transform.rotate(
            angle: _rotateAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: Icon(
                widget.icon,
                size: widget.size,
                color: widget.color,
              ),
            ),
          ),
        );
      },
    );
  }
}