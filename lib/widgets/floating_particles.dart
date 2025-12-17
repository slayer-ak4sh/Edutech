import 'package:flutter/material.dart';
import 'dart:math' as math;

class FloatingParticles extends StatefulWidget {
  const FloatingParticles({super.key});

  @override
  State<FloatingParticles> createState() => _FloatingParticlesState();
}

class _FloatingParticlesState extends State<FloatingParticles>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<ParticleData> _particles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 30),
      vsync: this,
    )..repeat();

    _particles = List.generate(20, (index) => ParticleData());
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
        return CustomPaint(
          painter: ParticlePainter(_particles, _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class ParticleData {
  late double x;
  late double y;
  late double vx;
  late double vy;
  late double size;
  late Color color;
  late IconData icon;
  late double rotation;
  late double rotationSpeed;
  late double opacity;

  static final List<IconData> _icons = [
    Icons.auto_stories,
    Icons.psychology,
    Icons.emoji_objects,
    Icons.functions,
    Icons.biotech,
    Icons.palette,
    Icons.music_note,
    Icons.sports_esports,
    Icons.code,
    Icons.rocket_launch,
  ];

  static final List<Color> _colors = [
    const Color(0xFFFFD700),
    const Color(0xFFFF6B35),
    const Color(0xFFE91E63),
    const Color(0xFF00D4FF),
    const Color(0xFF7B68EE),
    const Color(0xFF4ECDC4),
    const Color(0xFF44A08D),
    const Color(0xFFFF9A8B),
  ];

  ParticleData() {
    reset();
  }

  void reset() {
    x = math.Random().nextDouble() * 400;
    y = math.Random().nextDouble() * 800;
    vx = (math.Random().nextDouble() - 0.5) * 0.3;
    vy = (math.Random().nextDouble() - 0.5) * 0.3;
    size = 20 + math.Random().nextDouble() * 30;
    color = _colors[math.Random().nextInt(_colors.length)];
    icon = _icons[math.Random().nextInt(_icons.length)];
    rotation = math.Random().nextDouble() * 2 * math.pi;
    rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.01;
    opacity = 0.3 + math.Random().nextDouble() * 0.4;
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;

    if (x < -50) x = 450;
    if (x > 450) x = -50;
    if (y < -50) y = 850;
    if (y > 850) y = -50;
  }
}

class ParticlePainter extends CustomPainter {
  final List<ParticleData> particles;
  final double animationValue;

  ParticlePainter(this.particles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      particle.update();

      canvas.save();
      canvas.translate(particle.x, particle.y);
      canvas.rotate(particle.rotation);

      final paint = Paint()
        ..color = particle.color.withOpacity(particle.opacity)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset.zero,
        particle.size / 2,
        paint,
      );

      final glowPaint = Paint()
        ..color = particle.color.withOpacity(particle.opacity * 0.3)
        ..style = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

      canvas.drawCircle(
        Offset.zero,
        particle.size,
        glowPaint,
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}